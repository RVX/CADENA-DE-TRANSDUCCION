"""Calcula la forma de onda de un audio para el shortcode mediateca-audio.

Uso:
    python tools/mediateca_peaks.py CODIGO URL_O_ARCHIVO [--barras 160]

Decodifica el audio con ffmpeg (mono, 8 kHz), divide la duración en barras
iguales y guarda el pico absoluto de cada una, normalizado al máximo del
archivo, en assets/mediateca/peaks/CODIGO.json. El audio no se guarda: solo
la envolvente y la duración.
"""

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

import numpy as np

RATE = 8000
OUT_DIR = Path(__file__).resolve().parent.parent / "assets" / "mediateca" / "peaks"


def decode(source: str) -> np.ndarray:
    cmd = [
        "ffmpeg", "-nostdin", "-v", "error", "-i", source,
        "-ac", "1", "-ar", str(RATE), "-f", "s16le", "-",
    ]
    raw = subprocess.run(cmd, check=True, capture_output=True).stdout
    return np.frombuffer(raw, dtype="<i2").astype(np.float32) / 32768.0


def peaks(samples: np.ndarray, bars: int) -> list[float]:
    chunks = np.array_split(np.abs(samples), bars)
    values = np.array([c.max() if c.size else 0.0 for c in chunks])
    top = values.max()
    if top > 0:
        values = values / top
    return [round(float(v), 3) for v in values]


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("codigo", help="Código de la ficha, p. ej. EC-AUD-02")
    parser.add_argument("source", help="URL https o archivo local")
    parser.add_argument("--barras", type=int, default=160)
    args = parser.parse_args()

    if not re.fullmatch(r"[A-Za-z0-9_-]+", args.codigo):
        parser.error("código no válido")
    if not (args.source.startswith("https://") or Path(args.source).is_file()):
        parser.error("la fuente debe ser una URL https o un archivo existente")

    samples = decode(args.source)
    if samples.size == 0:
        print("ffmpeg no devolvió muestras", file=sys.stderr)
        return 1

    data = {
        "codigo": args.codigo,
        "fuente": args.source,
        "duracion": round(samples.size / RATE, 2),
        "peaks": peaks(samples, args.barras),
    }
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    out = OUT_DIR / f"{args.codigo}.json"
    out.write_text(json.dumps(data, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"{out} · {data['duracion']} s · {len(data['peaks'])} barras")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
