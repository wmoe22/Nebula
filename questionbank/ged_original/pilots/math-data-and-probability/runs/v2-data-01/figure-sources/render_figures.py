"""Render the pilot figures with Pillow and the DejaVu Sans font family."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


MEDIA = Path(__file__).resolve().parents[1] / "bank" / "media"
STATION_COUNTS = (
    ("Alder", 28, 16),
    ("Birch", 8, 32),
    ("Cedar", 24, 28),
    ("Maple", 20, 28),
)
VISITOR_COUNTS = ((1, 1), (2, 2), (3, 4), (4, 5), (5, 6))
INK = "#19252c"
SATURDAY = "#204d63"
SUNDAY = "#e7a74b"


def render_chart():
    image = Image.new("RGB", (720, 542), "white")
    draw = ImageDraw.Draw(image)
    title_font = ImageFont.truetype("DejaVuSans-Bold.ttf", 31)
    label_font = ImageFont.truetype("DejaVuSans.ttf", 25)
    tick_font = ImageFont.truetype("DejaVuSans.ttf", 23)

    draw.text((360, 37), "Garden seed exchange", font=title_font, fill=INK, anchor="mm")
    draw.rectangle((184, 74, 214, 96), fill=SATURDAY)
    draw.text((226, 85), "Saturday", font=label_font, fill=INK, anchor="lm")
    draw.rectangle((401, 74, 431, 96), fill=SUNDAY)
    draw.text((443, 85), "Sunday", font=label_font, fill=INK, anchor="lm")

    left = 131
    top = 119
    bottom = 450
    pixels_per_packet = 17
    for value in range(0, 33, 4):
        x = left + value * pixels_per_packet
        draw.line((x, top, x, bottom), fill="#d2dade", width=2)
        draw.text((x, bottom + 24), str(value), font=tick_font, fill=INK, anchor="mm")

    for index, (station, saturday_count, sunday_count) in enumerate(STATION_COUNTS):
        y = 135 + index * 79
        draw.text((114, y + 31), station, font=label_font, fill=INK, anchor="rm")
        draw.rectangle((left, y, left + saturday_count * pixels_per_packet, y + 27), fill=SATURDAY)
        draw.rectangle((left, y + 34, left + sunday_count * pixels_per_packet, y + 61), fill=SUNDAY)

    draw.line((left, top, left, bottom), fill=INK, width=2)
    right = left + 32 * pixels_per_packet
    draw.line((left, bottom, right, bottom), fill=INK, width=2)
    draw.text(((left + right) // 2, 515), "Seed packets collected", font=label_font, fill=INK, anchor="mm")
    image.save(MEDIA / "dp-v2-data-01-seed-exchange.png")


def render_table():
    image = Image.new("RGB", (620, 357), "white")
    draw = ImageDraw.Draw(image)
    header_font = ImageFont.truetype("DejaVuSans-Bold.ttf", 26)
    cell_font = ImageFont.truetype("DejaVuSans.ttf", 27)
    left, middle, right = 20, 310, 600
    top, header_bottom, row_height = 20, 76, 52
    item_center = (left + middle) // 2
    visitor_center = (middle + right) // 2
    draw.rectangle((left, top, right, header_bottom), fill="#e9eff1")
    draw.text((item_center, 48), "Items brought", font=header_font, fill=INK, anchor="mm")
    draw.text((visitor_center, 48), "Number of visitors", font=header_font, fill=INK, anchor="mm")

    for index, (items, visitors) in enumerate(VISITOR_COUNTS):
        row_top = header_bottom + index * row_height
        row_center = row_top + row_height // 2
        draw.line((left, row_top, right, row_top), fill="#a3afb5", width=2)
        draw.text((item_center, row_center), str(items), font=cell_font, fill=INK, anchor="mm")
        draw.text((visitor_center, row_center), str(visitors), font=cell_font, fill=INK, anchor="mm")

    bottom = header_bottom + len(VISITOR_COUNTS) * row_height
    draw.rectangle((left, top, right, bottom), outline=INK, width=2)
    draw.line((middle, top, middle, bottom), fill="#a3afb5", width=2)
    image.save(MEDIA / "dp-v2-data-01-repair-cafe.png")


if __name__ == "__main__":
    MEDIA.mkdir(parents=True, exist_ok=True)
    render_chart()
    render_table()
