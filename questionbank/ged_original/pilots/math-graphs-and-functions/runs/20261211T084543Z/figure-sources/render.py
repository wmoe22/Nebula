from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

image = Image.new("RGB", (650, 560), "#ffffff")
draw = ImageDraw.Draw(image)
font = ImageFont.truetype("DejaVuSans-Bold.ttf", 30)
ink = "#162b42"
accent = "#1c64a6"
left, bottom = 105, 420
for notes in range(0, 11, 2):
    y = bottom - notes * 31
    draw.line((left, y, 585, y), fill="#c9d7e4", width=3)
    draw.text((81, y), str(notes), font=font, fill=ink, anchor="rm")
for day in range(5):
    x = left + day * 117
    draw.line((x, 100, x, bottom), fill="#c9d7e4", width=3)
    draw.text((x, 456), str(day), font=font, fill=ink, anchor="mm")
draw.line((left, 92, left, bottom, 591, bottom), fill=ink, width=6)
points = [(left + day * 117, bottom - notes * 31) for day, notes in enumerate((2, 4, 6, 8, 10))]
draw.line(points, fill=accent, width=6)
for x, y in points:
    draw.ellipse((x - 8, y - 8, x + 8, y + 8), fill=accent)
draw.text((105, 50), "Notes pinned", font=font, fill=ink)
draw.text((345, 511), "Days after opening", font=font, fill=ink, anchor="mm")
image.save(Path(__file__).resolve().parents[1] / "bank/media/noticeboard-notes.png")
