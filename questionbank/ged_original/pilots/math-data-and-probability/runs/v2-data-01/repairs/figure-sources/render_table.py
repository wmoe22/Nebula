"""Render the revised repair café table with Pillow and DejaVu Sans."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


MEDIA = Path(__file__).resolve().parents[1] / "bank" / "media"
VISITOR_COUNTS = ((1, 1), (2, 3), (3, 2), (4, 5), (5, 7))
INK = "#19252c"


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
    render_table()
