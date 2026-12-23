"""Draw the two original monochrome figures for this authoring batch."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


MEDIA = Path(__file__).resolve().parent / "bank" / "media"
FONTS = Path("/usr/share/fonts/truetype/dejavu")
INK = (24, 24, 24)
GRID = (204, 204, 204)


def draw_graph(file, title, x_label, y_label, x_ticks, y_ticks, points):
    title_font = ImageFont.truetype(str(FONTS / "DejaVuSans-Bold.ttf"), 31)
    axis_font = ImageFont.truetype(str(FONTS / "DejaVuSans.ttf"), 26)
    tick_font = ImageFont.truetype(str(FONTS / "DejaVuSans.ttf"), 25)
    image = Image.new("RGB", (760, 530), "white")
    draw = ImageDraw.Draw(image)
    left, top, right, bottom = 133, 74, 712, 421

    def point(x, y):
        pixel_x = left + (right - left) * x / x_ticks[-1]
        pixel_y = bottom - (bottom - top) * y / y_ticks[-1]
        return round(pixel_x), round(pixel_y)

    draw.text((380, 31), title, fill=INK, font=title_font, anchor="mm")
    for value in x_ticks:
        x, _ = point(value, 0)
        draw.line((x, top, x, bottom), fill=GRID, width=2)
        draw.line((x, bottom, x, bottom + 7), fill=INK, width=3)
        draw.text((x, bottom + 16), str(value), fill=INK, font=tick_font, anchor="mt")
    for value in y_ticks:
        _, y = point(0, value)
        draw.line((left, y, right, y), fill=GRID, width=2)
        draw.line((left - 7, y, left, y), fill=INK, width=3)
        draw.text((left - 16, y), str(value), fill=INK, font=tick_font, anchor="rm")

    draw.line((left, top, left, bottom, right, bottom), fill=INK, width=4)
    draw.text(((left + right) / 2, 497), x_label, fill=INK, font=axis_font, anchor="mm")
    y_label_image = Image.new("RGBA", (350, 40))
    ImageDraw.Draw(y_label_image).text(
        (175, 20), y_label, fill=INK, font=axis_font, anchor="mm"
    )
    y_label_image = y_label_image.rotate(90, expand=True)
    image.paste(y_label_image, (18, (top + bottom - y_label_image.height) // 2), y_label_image)

    draw.line([point(*pair) for pair in points], fill=INK, width=5)
    for x_value, y_value in points:
        if (x_value, y_value) != (0, 0):
            x, y = point(x_value, y_value)
            draw.ellipse((x - 8, y - 8, x + 8, y + 8), fill=INK)
    image.save(MEDIA / file, optimize=True)


draw_graph(
    "ur02-timber-sanding.png",
    "Reclaimed Timber Sanding",
    "Sanding time (hours)",
    "Area sanded (square feet)",
    (0, 2, 4, 6, 8),
    (0, 5, 10, 15, 20),
    ((0, 0), (2, 5), (6, 15)),
)
draw_graph(
    "ur02-freight-locker.png",
    "Freight Locker Charges",
    "Storage time (days)",
    "Total charge (dollars)",
    (0, 2, 4, 6, 8, 10, 12),
    (0, 10, 20, 30, 40, 50, 60, 70),
    ((2, 20), (4, 30), (10, 60)),
)
