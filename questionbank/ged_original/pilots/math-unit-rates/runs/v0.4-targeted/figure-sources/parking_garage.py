"""Render the original parking garage occupancy graph for item I2."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


WIDTH, HEIGHT = 360, 324
SCALE = 2
LEFT, TOP, RIGHT, BOTTOM = 63, 16, 338, 271
MAX_MINUTES, MAX_CARS = 65, 140
MINUTE_TICK, CAR_TICK = 10, 10
OBSERVATIONS = ((10, 30), (30, 70), (60, 130))

AXIS = "#263549"
GRID = "#cdd5df"
SERIES = "#155a8a"


def scaled(values):
    return tuple(round(value * SCALE) for value in values)


def point(minutes, cars):
    return scaled((
        LEFT + (RIGHT - LEFT) * minutes / MAX_MINUTES,
        BOTTOM - (BOTTOM - TOP) * cars / MAX_CARS,
    ))


def render(output):
    image = Image.new("RGB", scaled((WIDTH, HEIGHT)), "white")
    draw = ImageDraw.Draw(image)
    tick_font = ImageFont.truetype("DejaVuSans.ttf", 13 * SCALE)
    axis_font = ImageFont.truetype("DejaVuSans-Bold.ttf", 14 * SCALE)

    for minutes in range(0, MAX_MINUTES + 1, MINUTE_TICK):
        x, bottom = point(minutes, 0)
        draw.line(((x, TOP * SCALE), (x, bottom)), fill=GRID, width=SCALE)
        draw.line(((x, bottom), (x, bottom + 4 * SCALE)), fill=AXIS, width=SCALE)
        draw.text((x, bottom + 7 * SCALE), str(minutes), AXIS, tick_font, anchor="mt")

    for cars in range(0, MAX_CARS + 1, CAR_TICK):
        left, y = point(0, cars)
        draw.line(((left, y), (RIGHT * SCALE, y)), fill=GRID, width=SCALE)
        draw.line(((left - 4 * SCALE, y), (left, y)), fill=AXIS, width=SCALE)
        draw.text((left - 8 * SCALE, y), str(cars), AXIS, tick_font, anchor="rm")

    draw.line(
        (point(0, MAX_CARS), point(0, 0), point(MAX_MINUTES, 0)),
        fill=AXIS,
        width=2 * SCALE,
    )

    points = [point(minutes, cars) for minutes, cars in OBSERVATIONS]
    draw.line(points, fill=SERIES, width=2 * SCALE)
    radius = 5 * SCALE
    for x, y in points:
        draw.ellipse((x - radius, y - radius, x + radius, y + radius), fill=SERIES)

    draw.text(
        scaled(((LEFT + RIGHT) / 2, 303)),
        "Minutes after opening",
        AXIS,
        axis_font,
        anchor="mm",
    )
    vertical_label = Image.new("RGBA", scaled((210, 21)))
    ImageDraw.Draw(vertical_label).text(
        scaled((105, 10.5)),
        "Number of parked cars",
        AXIS,
        axis_font,
        anchor="mm",
    )
    vertical_label = vertical_label.transpose(Image.Transpose.ROTATE_90)
    image.paste(vertical_label, scaled((3, (TOP + BOTTOM - 210) / 2)), vertical_label)
    image.save(output)


if __name__ == "__main__":
    run = Path(__file__).resolve().parents[1]
    render(run / "bank/media/parking-garage-occupancy.png")
