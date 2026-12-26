import json
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "assets" / "images" / "icon.png"
ICONSET = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
RES = ROOT / "android" / "app" / "src" / "main" / "res"
DENSITIES = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
WHITE = (255, 255, 255, 255)
CLEAR = (255, 255, 255, 0)


def microphone_on(background: tuple[int, ...], fill: float) -> Image.Image:
    size = 1024
    mic = Image.open(SOURCE).convert("RGBA")
    mic = mic.crop(mic.getbbox())
    scale = fill * size / mic.height
    mic = mic.resize((round(mic.width * scale), round(mic.height * scale)), Image.LANCZOS)
    canvas = Image.new("RGBA", (size, size), background)
    offset = ((size - mic.width) // 2, (size - mic.height) // 2)
    canvas.alpha_composite(mic, offset)
    return canvas


def save(icon: Image.Image, pixels: int, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    icon.resize((pixels, pixels), Image.LANCZOS).save(path, optimize=True)


def generate_ios() -> None:
    master = microphone_on(WHITE, 0.74).convert("RGB")
    contents = json.loads((ICONSET / "Contents.json").read_text())
    for image in contents["images"]:
        points = float(image["size"].split("x")[0])
        scale = int(image["scale"].rstrip("x"))
        save(master, round(points * scale), ICONSET / image["filename"])


def generate_android() -> None:
    legacy = microphone_on(WHITE, 0.7)
    mask = Image.new("L", legacy.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((40, 40, 983, 983), radius=200, fill=255)
    legacy.putalpha(mask)
    foreground = microphone_on(CLEAR, 0.46)
    for density, scale in DENSITIES.items():
        folder = RES / f"mipmap-{density}"
        save(legacy, round(48 * scale), folder / "ic_launcher.png")
        save(foreground, round(108 * scale), folder / "ic_launcher_foreground.png")


if __name__ == "__main__":
    generate_ios()
    generate_android()
