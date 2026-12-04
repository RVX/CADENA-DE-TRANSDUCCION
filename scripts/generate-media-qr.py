"""Generate a printable QR for a material's stable public URL."""

import argparse
from pathlib import Path
from urllib.parse import urlsplit

import qrcode


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("url", help="Public HTTPS URL, including the material anchor")
    parser.add_argument("output", type=Path, help="Destination PNG")
    args = parser.parse_args()
    url = urlsplit(args.url)
    if url.scheme != "https" or not url.hostname or url.username or url.password:
        parser.error("Use a public HTTPS URL without credentials.")
    if args.output.suffix.lower() != ".png":
        parser.error("The output must be a PNG file.")
    qr = qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_M,
                       box_size=10, border=4)
    qr.add_data(args.url)
    qr.make(fit=True)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    qr.make_image(fill_color="black", back_color="white").save(args.output)
    print(f"QR saved: {args.output} -> {args.url}")


if __name__ == "__main__":
    main()
