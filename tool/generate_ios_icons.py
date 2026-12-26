import json
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "assets" / "images" / "icon.png"
ICONSET = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
BACKGROUND = (255, 255, 255)
FILL = 0.74


def master_icon(size: int = 1024) -> Image.Image:
    mic = Image.open(SOURCE).convert("RGBA")
    mic = mic.crop(mic.getbbox())
    scale = FILL * size / mic.height
    mic = mic.resize(
        (round(mic.width * scale), round(mic.height * scale)), Image.LANCZOS
    )
    canvas = Image.new("RGB", (size, size), BACKGROUND)
    offset = ((size - mic.width) // 2, (size - mic.height) // 2)
    canvas.paste(mic, offset, mask=mic)
    return canvas


def main() -> None:
    master = master_icon()
    contents = json.loads((ICONSET / "Contents.json").read_text())
    for image in contents["images"]:
        points = float(image["size"].split("x")[0])
        scale = int(image["scale"].rstrip("x"))
        pixels = round(points * scale)
        icon = master.resize((pixels, pixels), Image.LANCZOS)
        icon.save(ICONSET / image["filename"], optimize=True)
        print(f"{image['filename']}: {pixels}x{pixels}")


if __name__ == "__main__":
    main()
