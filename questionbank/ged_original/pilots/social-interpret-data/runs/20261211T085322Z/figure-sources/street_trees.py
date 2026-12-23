"""Render the fictional street-tree counts used in ID1."""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


# Annual counts for new street trees planted by the city in each ward.
WARD_COUNTS = (("North", 18), ("East", 30), ("South", 24), ("West", 12))
WIDTH, HEIGHT = 640, 470
LEFT, RIGHT = 82, 605
TOP, BOTTOM = 103, 376
MAX_COUNT = 36


def render(destination):
    image = Image.new("RGB", (WIDTH, HEIGHT), "white")
    draw = ImageDraw.Draw(image)
    title = ImageFont.truetype("DejaVuSans-Bold.ttf", 34)
    label = ImageFont.truetype("DejaVuSans-Bold.ttf", 28)
    axis = ImageFont.truetype("DejaVuSans.ttf", 28)
    dark = "#172c40"
    grid = "#c6d3de"
    bar = "#21634f"

    draw.text((LEFT, 19), "Street trees planted, 2024", font=title, fill=dark)
    draw.text((LEFT, 62), "Trees planted", font=axis, fill=dark)

    for count in range(0, MAX_COUNT + 1, 6):
        y = BOTTOM - (BOTTOM - TOP) * count / MAX_COUNT
        draw.line((LEFT, y, RIGHT, y), fill=grid, width=2)
        draw.text((LEFT - 14, y), str(count), font=axis, fill=dark, anchor="rm")

    width_per_ward = (RIGHT - LEFT) / len(WARD_COUNTS)
    for index, (ward, count) in enumerate(WARD_COUNTS):
        x = LEFT + (index + 0.5) * width_per_ward
        y = BOTTOM - (BOTTOM - TOP) * count / MAX_COUNT
        draw.rectangle((x - 31, y, x + 31, BOTTOM), fill=bar)
        draw.text((x, 399), ward, font=label, fill=dark, anchor="mm")

    draw.line((LEFT, TOP, LEFT, BOTTOM, RIGHT, BOTTOM), fill=dark, width=4)
    draw.text(((LEFT + RIGHT) / 2, 440), "Ward", font=axis, fill=dark, anchor="mm")
    image.save(destination)


if __name__ == "__main__":
    render(Path(__file__).resolve().parents[1] / "bank/media/street-trees-2024.png")
