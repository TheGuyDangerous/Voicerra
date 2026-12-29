import io
import json
import re
import subprocess
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
MARKS = ROOT / "tool" / "icons"
CATALOG = ROOT / "ios" / "Runner" / "Assets.xcassets"
RES = ROOT / "android" / "app" / "src" / "main" / "res"
DRAWN = ("#191c1d", "#d1ffeb", "#5b7a74")
GREY = ("#000000", "#ffffff", "#8c8c8c")
TONES = {
    "dark": DRAWN,
    "green": ("#006a53", "#d1ffeb", "#58a893"),
    "mint": ("#d1ffeb", "#006a53", "#7fc4b0"),
    "light": ("#f5f8fd", "#006a53", "#a9bcbf"),
}
ICONS = {
    "voice": "dark", "line": "dark", "mic": "mint", "ring": "dark", "talk": "green",
    "text": "dark", "whale": "mint", "leaves": "light", "quote": "mint", "dawn": "dark",
}
MAIN = "ring"


def draw(name, tones, pixels):
    colours = dict(zip(DRAWN, tones))
    svg = re.sub("|".join(DRAWN), lambda old: colours[old[0]], (MARKS / f"{name}.svg").read_text())
    png = subprocess.run(
        ["rsvg-convert", "-w", str(pixels)], input=svg.encode(), capture_output=True, check=True
    ).stdout
    return Image.open(io.BytesIO(png)).convert("RGB")


def save(image, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path, optimize=True)


def shape(name, colour, size, canvas):
    mark = Image.new("RGBA", (size, size), colour)
    mark.putalpha(draw(name, GREY, size).convert("L"))
    page = Image.new("RGBA", (canvas, canvas), (*mark.getpixel((0, 0))[:3], 0))
    page.paste(mark, ((canvas - size) // 2, (canvas - size) // 2))
    return page


def generate_ios(name, tones):
    folder = CATALOG / f"{'AppIcon' if name == MAIN else name}.appiconset"
    images = []
    for kind, colours in (("any", tones), ("dark", DRAWN), ("tinted", GREY)):
        save(draw(name, colours, 1024), folder / f"{kind}.png")
        image = {"filename": f"{kind}.png", "idiom": "universal", "platform": "ios", "size": "1024x1024"}
        if kind != "any":
            image["appearances"] = [{"appearance": "luminosity", "value": kind}]
        images.append(image)
    contents = {"images": images, "info": {"author": "xcode", "version": 1}}
    (folder / "Contents.json").write_text(json.dumps(contents, indent=2) + "\n")


def generate_android(name, tones):
    icon = f"ic_launcher_{name}"
    inner = draw(name, tones, 288)
    front = Image.new("RGB", (432, 432), tones[0])
    front.paste(inner, (72, 72))
    save(front, RES / "mipmap-xxxhdpi" / f"{icon}_front.png")
    save(shape(name, "white", 288, 432), RES / "mipmap-xxxhdpi" / f"{icon}_shape.png")
    save(draw(name, tones, 192), RES / "mipmap-xxxhdpi" / f"{icon}.png")
    (RES / "mipmap-anydpi-v26" / f"{icon}.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        f'    <background android:drawable="@mipmap/{icon}_front" />\n'
        '    <foreground android:drawable="@android:color/transparent" />\n'
        f'    <monochrome android:drawable="@mipmap/{icon}_shape" />\n'
        "</adaptive-icon>\n"
    )


def generate_launch():
    save(shape(MAIN, "white", 760, 1152), RES / "drawable-xxxhdpi" / "launch_mark_shape.png")
    folder = CATALOG / "LaunchImage.imageset"
    for suffix, colour in (("", "#191c1d"), ("Dark", "#e1e3e3")):
        for scale in (1, 2, 3):
            end = "" if scale == 1 else f"@{scale}x"
            save(shape(MAIN, colour, 190 * scale, 190 * scale), folder / f"LaunchImage{suffix}{end}.png")


for icon, tone in ICONS.items():
    generate_ios(icon, TONES[tone])
    generate_android(icon, TONES[tone])
    save(draw(icon, TONES[tone], 240), ROOT / "assets" / "icons" / f"{icon}.png")
generate_launch()
