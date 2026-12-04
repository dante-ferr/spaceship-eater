"""Generate README preview images from the GameMaker sprite PNGs.

Usage (from the repository root):
    uv run --with pillow tools/make_previews.py

Reads sprites/<name>/<name>.yy to get the frame order ("frames" list) and
playback speed, then writes:
    docs/contact_sheet.png  - first frame of every sprite, labelled
    docs/title.png          - title art (spr_title) over the first background, upscaled
    docs/backgrounds.png    - the four level backgrounds side by side
    docs/sprites.gif        - animated ships / effects, as played in game
All scaling uses nearest-neighbour to keep the pixel art crisp.
"""

from __future__ import annotations

import re
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
SPRITES = ROOT / "sprites"
DOCS = ROOT / "docs"
BG = (24, 20, 37, 255)
FG = (230, 230, 240, 255)

FRAME_RE = re.compile(r'"GMSpriteFrame"[^}]*?"name":"([0-9a-f-]+)"')
SPEED_RE = re.compile(r'"playbackSpeed":\s*([0-9.]+)')
SPEED_TYPE_RE = re.compile(r'"playbackSpeedType":\s*(\d)')
GAME_FPS = 60


def load_sprite(name: str) -> tuple[list[Image.Image], float]:
    """Return (frames in .yy order, frames-per-second)."""
    d = SPRITES / name
    yy = (d / f"{name}.yy").read_text(encoding="utf-8")
    frames = [Image.open(d / f"{fid}.png").convert("RGBA") for fid in FRAME_RE.findall(yy)]
    speed = float(SPEED_RE.search(yy).group(1)) if SPEED_RE.search(yy) else 15.0
    speed_type = int(SPEED_TYPE_RE.search(yy).group(1)) if SPEED_TYPE_RE.search(yy) else 0
    fps = speed if speed_type == 0 else speed * GAME_FPS  # 0 = frames/second, 1 = frames/game frame
    return frames, fps


def upscale(img: Image.Image, factor: int) -> Image.Image:
    return img.resize((img.width * factor, img.height * factor), Image.NEAREST)


def contact_sheet(names: list[str], path: Path) -> None:
    font = ImageFont.load_default()
    cell, scale, label_h, cols = 112, 3, 14, 8
    rows = (len(names) + cols - 1) // cols
    sheet = Image.new("RGBA", (cols * cell, rows * (cell + label_h)), BG)
    draw = ImageDraw.Draw(sheet)
    for i, name in enumerate(names):
        frames, _ = load_sprite(name)
        if not frames:
            continue
        img = frames[0]
        s = scale
        while s > 1 and max(img.width, img.height) * s > cell - 8:
            s -= 1
        img = upscale(img, s)
        if max(img.size) > cell - 8:  # very large art (backgrounds): shrink to fit
            img.thumbnail((cell - 8, cell - 8), Image.NEAREST)
        x0, y0 = (i % cols) * cell, (i // cols) * (cell + label_h)
        sheet.alpha_composite(img, (x0 + (cell - img.width) // 2, y0 + (cell - img.height) // 2))
        label = name.removeprefix("spr_")[:18]
        draw.text((x0 + 4, y0 + cell), label, fill=FG, font=font)
    sheet.save(path)


def animated_strip(names: list[str], path: Path, scale: int = 4, fps: int = 20) -> None:
    sprites = [load_sprite(n) for n in names]
    pad = 8
    w = sum(max(f.width for f in fr) * scale + pad for fr, _ in sprites) + pad
    h = max(max(f.height for f in fr) * scale for fr, _ in sprites) + pad * 2
    duration = 2.0  # seconds of loop
    total = int(duration * fps)
    out = []
    for t in range(total):
        canvas = Image.new("RGBA", (w, h), BG)
        x = pad
        for frames, sfps in sprites:
            idx = int(t / fps * sfps) % len(frames)
            fw = max(f.width for f in frames) * scale
            fh = max(f.height for f in frames) * scale
            img = upscale(frames[idx], scale)
            canvas.alpha_composite(img, (x + (fw - img.width) // 2, (h - fh) // 2 + (fh - img.height) // 2))
            x += fw + pad
        out.append(canvas.convert("RGB").convert("P", palette=Image.ADAPTIVE))
    out[0].save(path, save_all=True, append_images=out[1:], duration=int(1000 / fps), loop=0, disposal=2)


def main() -> None:
    DOCS.mkdir(exist_ok=True)
    names = sorted(p.name for p in SPRITES.iterdir() if (p / f"{p.name}.yy").exists())
    skip = {"spr_transition", "spr_title", "spr_background_1", "spr_background_2",
            "spr_background_3", "spr_background_4", "spr_parasite_rope", "spr_laser"}
    contact_sheet([n for n in names if n not in skip], DOCS / "contact_sheet.png")

    title, _ = load_sprite("spr_title")
    screen = load_sprite("spr_background_1")[0][0].copy()  # title art is a transparent overlay
    screen.alpha_composite(title[0])
    upscale(screen, 3).save(DOCS / "title.png")

    bgs = [load_sprite(f"spr_background_{i}")[0][0] for i in range(1, 5)]
    strip = Image.new("RGBA", (sum(b.width for b in bgs) + 3 * 4, bgs[0].height), BG)
    x = 0
    for b in bgs:
        strip.alpha_composite(b, (x, 0))
        x += b.width + 4
    upscale(strip, 2).save(DOCS / "backgrounds.png")

    animated_strip(
        ["spr_dna_box", "spr_small_spaceship", "spr_fast_spaceship", "spr_resistant_spaceship",
         "spr_bomb_spaceship", "spr_shot_steam", "spr_death_explosion"],
        DOCS / "sprites.gif",
    )
    print("wrote", ", ".join(sorted(p.name for p in DOCS.iterdir())))


if __name__ == "__main__":
    main()
