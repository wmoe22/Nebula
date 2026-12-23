"""Render the two original instructional charts with Pillow and DejaVu Sans."""

from math import hypot
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


MEDIA = Path(__file__).resolve().parents[1] / "bank" / "media"
BIN_MASS_GRAMS = {"A": 30, "B": 45, "C": 20}
LOAD_KILOGRAMS = (1, 2, 3, 4)
SLIDER_FORCE_NEWTONS = {"A": (10, 15, 20, 30), "B": (15, 20, 25, 25)}

INK = "#172638"
GRID = "#d5dee8"
BLUE = "#174775"
ORANGE = "#a44119"
WHITE = "#ffffff"
WIDTH = 760
LEFT, TOP, RIGHT, BOTTOM = 115, 114, 704, 460
TITLE = ImageFont.truetype("DejaVuSans-Bold.ttf", 39)
LABEL = ImageFont.truetype("DejaVuSans.ttf", 32)


def canvas(height, title, y_label, max_y, tick_step):
    image = Image.new("RGB", (WIDTH, height), WHITE)
    draw = ImageDraw.Draw(image)
    draw.text((WIDTH // 2, 34), title, font=TITLE, fill=INK, anchor="mm")
    draw.text((LEFT, 78), y_label, font=LABEL, fill=INK, anchor="lm")

    def y(value):
        return BOTTOM - (BOTTOM - TOP) * value / max_y

    for value in range(0, max_y + 1, tick_step):
        line_y = y(value)
        draw.line((LEFT - 6, line_y, RIGHT, line_y), fill=GRID, width=3)
        draw.text((LEFT - 16, line_y), str(value), font=LABEL, fill=INK, anchor="rm")
    draw.line((LEFT, TOP, LEFT, BOTTOM, RIGHT, BOTTOM), fill=INK, width=4)
    return image, draw, y


def draw_bin_mass():
    image, draw, y = canvas(570, "Dry sample mass", "Mass (g)", 50, 10)
    for center, (bin_label, mass) in zip((215, 410, 605), BIN_MASS_GRAMS.items()):
        draw.rectangle((center - 44, y(mass), center + 44, BOTTOM - 2), fill=BLUE)
        draw.text((center, 487), bin_label, font=LABEL, fill=INK, anchor="mm")
    draw.text((410, 536), "Sample bin", font=LABEL, fill=INK, anchor="mm")
    image.save(MEDIA / "sample-bin-mass.png")


def dashed_segment(draw, start, end):
    x1, y1 = start
    x2, y2 = end
    length = hypot(x2 - x1, y2 - y1)
    for offset in range(0, int(length), 28):
        first = offset / length
        last = min(offset + 17, length) / length
        draw.line(
            (x1 + first * (x2 - x1), y1 + first * (y2 - y1),
             x1 + last * (x2 - x1), y1 + last * (y2 - y1)),
            fill=ORANGE, width=6,
        )


def marker(draw, x, y, square=False):
    bounds = (x - 9, y - 9, x + 9, y + 9)
    if square:
        draw.rectangle(bounds, fill=ORANGE)
    else:
        draw.ellipse(bounds, fill=BLUE)


def draw_slider_force():
    image, draw, y = canvas(625, "Force needed to pull a tray", "Force (N)", 30, 5)
    columns = (157, 325, 493, 661)
    for x, load in zip(columns, LOAD_KILOGRAMS):
        draw.line((x, BOTTOM, x, BOTTOM + 7), fill=INK, width=3)
        draw.text((x, 489), str(load), font=LABEL, fill=INK, anchor="mm")
    draw.text((410, 535), "Load (kg)", font=LABEL, fill=INK, anchor="mm")

    a_points = [(x, y(force)) for x, force in zip(columns, SLIDER_FORCE_NEWTONS["A"])]
    b_points = [(x, y(force)) for x, force in zip(columns, SLIDER_FORCE_NEWTONS["B"])]
    draw.line(a_points, fill=BLUE, width=6)
    for start, end in zip(b_points, b_points[1:]):
        dashed_segment(draw, start, end)
    for x, point_y in a_points:
        marker(draw, x, point_y)
    for x, point_y in b_points:
        marker(draw, x, point_y, square=True)

    draw.line((116, 588, 185, 588), fill=BLUE, width=6)
    marker(draw, 150, 588)
    draw.text((201, 588), "Material A", font=LABEL, fill=INK, anchor="lm")
    dashed_segment(draw, (421, 588), (490, 588))
    marker(draw, 454, 588, square=True)
    draw.text((507, 588), "Material B", font=LABEL, fill=INK, anchor="lm")
    image.save(MEDIA / "slider-force.png")


if __name__ == "__main__":
    MEDIA.mkdir(parents=True, exist_ok=True)
    draw_bin_mass()
    draw_slider_force()
