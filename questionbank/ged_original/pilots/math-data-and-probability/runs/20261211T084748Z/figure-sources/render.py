from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

image = Image.new("RGB", (640, 520), "#ffffff")
draw = ImageDraw.Draw(image)
font = ImageFont.truetype("DejaVuSans-Bold.ttf", 32)
ink = "#162b42"
left, bottom = 98, 410
for books in range(0, 31, 5):
    y = bottom - books * 10
    draw.line((left, y, 588, y), fill="#c9d7e4", width=3)
    draw.text((77, y), str(books), font=font, fill=ink, anchor="rm")
for x, name, books in ((192, "North", 15), (345, "East", 25), (498, "West", 20)):
    draw.rectangle((x - 42, bottom - books * 10, x + 42, bottom), fill="#245d90")
    draw.text((x, 454), name, font=font, fill=ink, anchor="mm")
draw.line((left, 97, left, bottom, 588, bottom), fill=ink, width=6)
draw.text((98, 44), "Books donated", font=font, fill=ink)
image.save(Path(__file__).resolve().parents[1] / "bank/media/book-drop-bar-chart.png")
