from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

MEDIA = Path(__file__).resolve().parents[1] / "bank/media"
FONT = ImageFont.truetype("DejaVuSans-Bold.ttf", 35)
INK = "#152a42"
FILL = "#deebf7"


def draw_panel():
    image = Image.new("RGB", (600, 390), "#ffffff")
    draw = ImageDraw.Draw(image)
    corners = ((125, 295), (125, 65), (510, 295))
    draw.polygon(corners, fill=FILL)
    draw.line((*corners, corners[0]), fill=INK, width=7)
    draw.line(((125, 260), (160, 260), (160, 295)), fill=INK, width=5)
    draw.text((70, 175), "8 ft", font=FONT, fill=INK, anchor="mm")
    draw.text((325, 105), "17 ft", font=FONT, fill=INK, anchor="mm")
    draw.text((310, 341), "15 ft", font=FONT, fill=INK, anchor="mm")
    image.save(MEDIA / "triangle-panel.png")


def draw_floor():
    image = Image.new("RGB", (600, 440), "#ffffff")
    draw = ImageDraw.Draw(image)
    corners = ((115, 68), (346, 68), (346, 192), (510, 192), (510, 345), (115, 345))
    draw.polygon(corners, fill=FILL)
    draw.line((*corners, corners[0]), fill=INK, width=7)
    draw.text((64, 205), "9 ft", font=FONT, fill=INK, anchor="mm")
    draw.text((315, 396), "13 ft", font=FONT, fill=INK, anchor="mm")
    draw.text((430, 156), "5 ft", font=FONT, fill=INK, anchor="mm")
    draw.text((407, 112), "4 ft", font=FONT, fill=INK, anchor="mm")
    draw.line(((387, 111), (350, 111)), fill=INK, width=3)
    image.save(MEDIA / "l-shaped-floor.png")


if __name__ == "__main__":
    draw_panel()
    draw_floor()
