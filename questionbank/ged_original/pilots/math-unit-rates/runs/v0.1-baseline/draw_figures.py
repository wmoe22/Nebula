"""Draw the two original monochrome graphs for the baseline submission."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


MEDIA = Path(__file__).resolve().parent / "bank" / "media"
TICK_FONT = ImageFont.truetype("DejaVuSans.ttf", 30)
AXIS_FONT = ImageFont.truetype("DejaVuSans.ttf", 34)


def draw_graph(filename, x_label, y_label, y_ticks, points):
    image = Image.new("L", (880, 540), 255)
    draw = ImageDraw.Draw(image)
    left, top, right, bottom = 153, 36, 832, 428
    x_ticks = (0, 2, 4, 6, 8)
    x_grid = {x: left + (right - left) * x / x_ticks[-1] for x in x_ticks}
    y_grid = {y: bottom - (bottom - top) * y / y_ticks[-1] for y in y_ticks}

    for x, column in x_grid.items():
        draw.line((column, top, column, bottom), fill=195, width=2)
        draw.line((column, bottom, column, bottom + 8), fill=0, width=3)
        draw.text((column, bottom + 17), str(x), fill=0, font=TICK_FONT, anchor="mt")
    for y, row in y_grid.items():
        draw.line((left, row, right, row), fill=195, width=2)
        draw.line((left - 8, row, left, row), fill=0, width=3)
        draw.text((left - 17, row), str(y), fill=0, font=TICK_FONT, anchor="rm")

    draw.line((left, top, left, bottom, right, bottom), fill=0, width=4)
    draw.text(((left + right) / 2, 495), x_label, fill=0, font=AXIS_FONT, anchor="mt")
    side_label = Image.new("L", (bottom + top, 44), 255)
    ImageDraw.Draw(side_label).text(
        (side_label.width / 2, side_label.height / 2),
        y_label,
        fill=0,
        font=AXIS_FONT,
        anchor="mm",
    )
    image.paste(side_label.transpose(Image.Transpose.ROTATE_90), (21, 0))

    plot = [(x_grid[x], bottom - (bottom - top) * y / y_ticks[-1]) for x, y in points]
    draw.line(plot, fill=0, width=5)
    for x, y in plot:
        draw.ellipse((x - 7, y - 7, x + 7, y + 7), fill=0)
    image.save(MEDIA / filename)


if __name__ == "__main__":
    draw_graph(
        "ur01-rain-barrel.png",
        "Time (hours)",
        "Water collected (gallons)",
        range(0, 31, 6),
        [(0, 0), (2, 6), (4, 12), (6, 18), (8, 24)],
    )
    draw_graph(
        "ur01-transit-card.png",
        "Rides taken",
        "Card balance (dollars)",
        range(0, 33, 4),
        [(0, 28), (2, 23), (4, 18), (6, 13), (8, 8)],
    )
