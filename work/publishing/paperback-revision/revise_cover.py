# /// script
# requires-python = ">=3.12"
# dependencies = ["numpy==2.5.5", "pillow==13.0.0", "pypdf==7.3.1"]
# ///
"""Rebuild both November covers from the archived October PDF and RGB artwork."""
import argparse
import os
import ctypes
from ctypes.util import find_library
from hashlib import sha256
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

import numpy as np
from PIL import Image
from pypdf import PdfWriter
from pypdf.generic import ContentStream, DecodedStreamObject, FloatObject

DARK = "e777d522e39ebbed691a1213e672315c6ac8a617ae6844e7ec2ac013801c7c32"
REFINED = "dba78d4f9ce2aaa355cf19d58b0af19a8ed3f5e60c6c6e7f092d2aba12dc6713"

def check_file(path: Path, expected: str) -> None:
    if sha256(path.read_bytes()).hexdigest() != expected:
        raise ValueError(f"{path} differs from its recorded SHA-256")

def convert_art(writer: PdfWriter, art: Path, profile: Path) -> np.ndarray:
    library = os.environ.get("LCMS2_LIBRARY") or find_library("lcms2")
    if not library:
        raise RuntimeError("Set LCMS2_LIBRARY to the path of the LittleCMS 2 shared library")
    lcms = ctypes.CDLL(library)
    lcms.cmsOpenProfileFromFile.argtypes = [ctypes.c_char_p, ctypes.c_char_p]
    lcms.cmsOpenProfileFromFile.restype = ctypes.c_void_p
    lcms.cmsCreateTransform.argtypes = [ctypes.c_void_p, ctypes.c_uint32, ctypes.c_void_p,
                                         ctypes.c_uint32, ctypes.c_uint32, ctypes.c_uint32]
    lcms.cmsCreateTransform.restype = ctypes.c_void_p
    lcms.cmsDoTransform.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_uint32]
    lcms.cmsDeleteTransform.argtypes = [ctypes.c_void_p]
    lcms.cmsCloseProfile.argtypes = [ctypes.c_void_p]
    handle = lcms.cmsOpenProfileFromFile(bytes(profile), b"r")
    if not handle:
        raise ValueError(f"LittleCMS could not read {profile}")
    # LittleCMS TYPE_RGB_8 and TYPE_CMYK_8 use native chunky eight-bit channels.
    transform = lcms.cmsCreateTransform(handle, 0x40019, None, 0x60021, 0, 0)
    if not transform:
        lcms.cmsCloseProfile(handle)
        raise ValueError("LittleCMS could not open the RGB-to-CMYK transform")

    def separate(rgb: np.ndarray) -> np.ndarray:
        rgb = np.ascontiguousarray(rgb, dtype=np.uint8)
        cmyk = np.empty((*rgb.shape[:-1], 4), dtype=np.uint8)
        lcms.cmsDoTransform(transform, rgb.ctypes.data, cmyk.ctypes.data, rgb.size // 3)
        return cmyk

    try:
        # Keep each image's original object reference, paint order and placement.
        for image in writer.pages[0].images:
            reference = image.indirect_reference
            obj = reference.get_object()
            side = {3053: "front", 3072: "back"}[int(obj["/Height"])]
            with Image.open(art / f"{side}-print.png") as source:
                cmyk = separate(np.asarray(source.convert("RGB")))
            if cmyk.sum(axis=-1).max() * 100 / 255 > 240:
                raise ValueError(f"{side} exceeds 240% ink coverage")
            raw = DecodedStreamObject()
            raw.update({k: v for k, v in obj.items() if k not in ("/Length", "/Filter", "/DecodeParms")})
            raw.set_data(cmyk.tobytes())
            writer._objects[reference.idnum - 1] = raw.flate_encode()
        return separate(np.array([28, 37, 64], dtype=np.uint8)) / 255
    finally:
        lcms.cmsDeleteTransform(transform)
        lcms.cmsCloseProfile(handle)

def build_covers(archive: Path, output: Path, collink: str) -> None:
    art = archive / "work/publishing/artwork-v1.0.0"
    production = archive / "work/publishing/production-v1.0.0"
    source = production / "sacred-struggle-cover.pdf"
    check_file(source, "e8f3dc83999a1fe1d2b60df130572d30a5698aff85d138b99d10cf50f6ac4c25")
    writer = PdfWriter(clone_from=source)
    with TemporaryDirectory() as scratch:
        profile = Path(scratch) / "print.icc"
        subprocess.run([collink, "-qm", "-G", "-irl", "-l238", "-L100", "-kp", "0", ".15",
                        ".85", "1", "1", Path(__file__).with_name("sRGB.icm"),
                        production / "default_cmyk.icc", profile], check=True)
        navy = convert_art(writer, art, profile)
    content = writer.pages[0]["/Contents"]
    stream = ContentStream(content, writer)
    operations = stream.operations
    for operands, operator in operations:
        if operator == b"k" and list(map(float, operands)) == [0.77055276, 0.7039196, 0.39552764, 0.51]:
            operands[:] = [FloatObject(float(channel)) for channel in navy]
    stream.operations = operations
    content.set_data(stream.get_data())
    output.mkdir(parents=True, exist_ok=True)
    dark = output / "sacred-struggle-cover-dark-navy.pdf"
    writer.write(dark)
    check_file(dark, DARK)

    # Move the two title lines down 8 mm and the two subtitle lines down 5 mm.
    # These are the exact rounded PDF points recorded in the submitted file.
    data = content.get_data()
    for before, after in (
        (b"788.334 743.544 Tm", b"788.334 720.866835 Tm"),
        (b"772.077 702.544 Tm", b"772.077 679.866835 Tm"),
        (b"797.351 662.464 Tm", b"797.351 648.290772 Tm"),
        (b"793.634 646.652 Tm", b"793.634 632.478772 Tm"),
    ):
        if data.count(before) != 1:
            raise ValueError(f"Expected one title or subtitle line at {before!r}")
        data = data.replace(before, after)
    content.set_data(data)
    refined = output / "sacred-struggle-cover-title-refined.pdf"
    writer.write(refined)
    check_file(refined, REFINED)
    print(f"Verified both submitted covers in {output}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path, help="directory containing the extracted work/publishing archive")
    parser.add_argument("output", type=Path, help="directory for the two reconstructed PDFs")
    parser.add_argument("--collink", default="collink", help="ArgyllCMS 3.5.0 collink executable")
    args = parser.parse_args()
    build_covers(args.archive, args.output, args.collink)
