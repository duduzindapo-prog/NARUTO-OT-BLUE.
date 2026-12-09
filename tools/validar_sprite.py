#!/usr/bin/env python3
"""Valida uma spritesheet PNG de personagem antes da conversao para assets OTClient.

Layout de entrada: uma linha por direcao (sul, oeste, leste, norte),
com frames de tamanho fixo organizados em colunas.
Este arquivo-fonte nao e um appearance pronto para OTClient.
"""
from __future__ import annotations

import argparse
import struct
import sys
from pathlib import Path

PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"


def read_png_info(path: Path) -> tuple[int, int, int, bool]:
    data = path.read_bytes()
    if not data.startswith(PNG_SIGNATURE):
        raise ValueError("arquivo nao possui assinatura PNG valida")

    offset = len(PNG_SIGNATURE)
    width = height = color_type = None
    has_transparency_chunk = False

    while offset + 12 <= len(data):
        length = struct.unpack(">I", data[offset:offset + 4])[0]
        chunk_type = data[offset + 4:offset + 8]
        end = offset + 12 + length
        if end > len(data):
            raise ValueError("arquivo PNG truncado")
        chunk_data = data[offset + 8:offset + 8 + length]

        if chunk_type == b"IHDR":
            if length != 13:
                raise ValueError("cabecalho IHDR invalido")
            width, height = struct.unpack(">II", chunk_data[:8])
            color_type = chunk_data[9]
        elif chunk_type == b"tRNS":
            has_transparency_chunk = True
        elif chunk_type == b"IEND":
            break

        offset = end

    if width is None or height is None or color_type is None:
        raise ValueError("PNG sem cabecalho IHDR")
    has_alpha = color_type in (4, 6) or has_transparency_chunk
    return width, height, color_type, has_alpha


def validate(path: Path, frame_width: int, frame_height: int,
             directions: int, frames_per_direction: int | None) -> list[str]:
    errors: list[str] = []
    try:
        width, height, color_type, has_alpha = read_png_info(path)
    except (OSError, ValueError) as exc:
        return [str(exc)]

    if frame_width <= 0 or frame_height <= 0:
        errors.append("largura e altura do frame precisam ser positivas")
    else:
        if width % frame_width:
            errors.append(f"largura {width}px nao e multipla de {frame_width}px")
        if height != frame_height * directions:
            errors.append(
                f"altura {height}px; esperado {directions} linhas de "
                f"{frame_height}px ({directions * frame_height}px)"
            )
        if frames_per_direction is not None and width != frame_width * frames_per_direction:
            errors.append(
                f"largura {width}px; esperado {frames_per_direction} frames "
                f"de {frame_width}px ({frame_width * frames_per_direction}px)"
            )

    if not has_alpha:
        errors.append(
            f"PNG sem transparencia (color type {color_type}); exporte com fundo transparente"
        )
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("png", type=Path)
    parser.add_argument("--frame-width", type=int, required=True)
    parser.add_argument("--frame-height", type=int, required=True)
    parser.add_argument("--directions", type=int, default=4)
    parser.add_argument("--frames-per-direction", type=int)
    args = parser.parse_args()

    errors = validate(args.png, args.frame_width, args.frame_height,
                      args.directions, args.frames_per_direction)
    if errors:
        for error in errors:
            print(f"ERRO: {error}", file=sys.stderr)
        return 1

    width, height, color_type, _ = read_png_info(args.png)
    print(
        f"OK: {args.png} — {width}x{height}px, "
        f"{args.directions} direcoes, transparencia detectada."
    )
    print("Aviso: isso valida apenas a PNG-fonte; nao confirma compatibilidade OTClient.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
