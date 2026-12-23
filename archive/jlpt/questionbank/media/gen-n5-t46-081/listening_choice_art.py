"""Reproducible illustrations for the question bank's 19 exact-choice briefs."""

from html import escape
from math import cos, pi, sin

icons = {
    "umbrella": '<path d="M6 48a44 38 0 0 1 88 0q-11-10-22 0-11-10-22 0-11-10-22 0-11-10-22 0z" fill="currentColor"/><path d="M50 48v35c0 14 18 14 18 0M50 7v5" fill="none"/>',
    "camera": '<path d="M8 29h23l7-11h24l7 11h23v51H8z"/><circle cx="51" cy="54" r="16" fill="#fff"/><circle cx="51" cy="54" r="8"/><path d="M76 38h8"/>',
    "dictionary": '<path d="M17 14h66v69H26q-9 0-9 9z" fill="#c8c8c8"/><path d="M27 14v69m-10 8q1-8 11-8h55v8zM42 35h26m-26 9h21m-21 9h16" fill="#fff"/>',
    "notebook": '<rect x="24" y="13" width="56" height="76" rx="4"/><path d="M19 23h13m-13 12h13m-13 12h13m-13 12h13m-13 12h13m-13 12h13m11-48h26m-26 11h26m-26 11h26"/>',
    "pencil": '<path d="M14 78 23 60 74 9l17 17-51 51-26 8z"/><path d="m23 60 17 17m27-61 17 17M14 78l8 5"/>',
    "bag": '<path d="M24 42h52l9 44H15z"/><path d="M35 42v-9a15 15 0 0 1 30 0v9" fill="none"/><rect x="36" y="57" width="28" height="16" rx="3" fill="#fff"/>',
    "lunchbox": '<rect x="8" y="21" width="84" height="61" rx="13"/><rect x="14" y="26" width="72" height="45" rx="10" fill="#fff"/><path d="M50 27v43M17 77h66"/><circle cx="33" cy="48" r="7"/>',
    "hat": '<path d="M26 55v-11a24 24 0 0 1 48 0v11z"/><path d="M27 55h46l21 12q-44 19-88 0z"/><path d="M30 49h40"/>',
    "towel": '<path d="M25 16h45l9 15v52H25z"/><path d="M70 16v15h9M33 67h37m-37 7h37M33 31h23"/>',
    "drink": '<path d="M42 17h16v13l12 16v35q-20 14-40 0V46l12-16z"/><rect x="40" y="10" width="20" height="10" rx="2"/><path d="M31 56h38m-38 15h38"/>',
    "tv": '<rect x="6" y="13" width="88" height="59" rx="5"/><rect x="13" y="20" width="74" height="44" fill="#fff"/><path d="M50 73v12m-23 0h46"/>',
    "shelf": '<rect x="17" y="7" width="66" height="85" fill="#fff"/><path d="M18 31h64M18 57h64M18 79h64M26 15v16m9-18v18m8-14v14m14-19 4 19m10-17v17M26 37v20m9-19v19m12-16v16m13-20v20m10-17v17M28 63v16m11-14v14m13-16v16m9-15v15"/>',
    "table": '<path d="M8 25h84v12H8zM17 37h6v44h-6zM77 37h6v44h-6z"/>',
    "chair": '<path d="M27 13h10v42h39v10H27zM29 65h6v21h-6zm38 0h6v21h-6z"/><path d="M33 18h34v21H33z"/>',
    "flower": '<path d="M31 55h38l-12 34H43z"/><path d="M50 55V29m0 15-14-8m14 3 14-8" fill="none"/><path d="M50 30q-19-8-8-14 8-9 9 1 8-9 14-2 6 10-15 15z" fill="#ddd"/>',
    "cup": '<path d="M20 32h48l-5 41H25z"/><path d="M68 39h12q14 6 0 17H66" fill="none"/>',
    "cat": '<path d="M28 42 24 19 43 31h16l17-13-4 25q20 26-21 27-35 0-23-28z"/><path d="M40 48h1m21 0h1m-13 8h3m-28 2-13-3m62 3 15-3"/><path d="M43 70q24 24 38 8 4-4 1-10" fill="none"/>',
    "fork": '<path d="M49 49v43M33 8v29q0 10 16 12 16-2 16-12V8M44 8v26m11-26v26" fill="none"/>',
    "spoon": '<ellipse cx="50" cy="30" rx="17" ry="22"/><path d="M50 52v40"/>',
    "sticks": '<path d="M9 42h82M9 57h82" stroke-width="6"/>',
    "bowl": '<path d="M8 42h84q-6 33-42 34-37-1-42-34z"/><ellipse cx="50" cy="42" rx="42" ry="10" fill="#fff"/>',
    "sun": '<circle cx="50" cy="50" r="18" fill="#fff"/><path d="M50 15v10m0 50v10M15 50h10m50 0h10M26 26l8 8m32 32 8 8m0-48-8 8M34 66l-8 8"/>',
    "cloud": '<path d="M24 65q-25-12-3-25 1-22 23-18 14-13 27 7 28 1 18 26-5 10-19 10z"/>',
    "rain": '<path d="M24 62q-25-12-3-25 1-22 23-18 14-13 27 7 28 1 18 26-5 10-19 10z"/><path d="m31 70-5 12m25-12-5 12m25-12-5 12"/>',
    "snow": '<path d="M50 16v68M21 33l58 34M21 67l58-34m-38-8 9 9 9-9m-9 41-9 9m9-9 9 9M30 29l4 12-12 4m56 10-12 4 4 12m-40 0 4-12-12-4m56-10-12-4 4-12"/>',
    "cake-fruit": '<path d="M15 73V52l52-19 20 18v26z" fill="#fff"/><path d="M16 64l71 1M16 52l71-1"/><path d="M42 35q13-22 25-7-2 14-25 7z" fill="#aaa"/><path d="M45 24l8 3 9-8"/>',
    "cake-dark": '<path d="M15 73V52l52-19 20 18v26z" fill="#555"/><path d="M16 64l71 1M16 52l71-1" stroke="#fff"/><path d="m48 33 20-10 7 10-21 9z" fill="#777"/>',
    "rice": '<path d="M9 65Q7 48 22 43q0-24 22-18 13-14 26 1 20 2 20 38-40 25-81 1z" fill="#fff"/><path d="m26 53 2-4m12 14 2-4m15-17 2-4m14 21 2-4"/>',
    "fish": '<path d="M15 50q38-36 65-8l11-14v44l-11-14q-36 25-65-8z"/><circle cx="27" cy="49" r="3" fill="#444"/><path d="M39 40q8 10 0 20"/>',
    "meat": '<path d="M16 48q15-19 32-15 22-10 42 7-8 24-27 25-22 17-45 4z"/><path d="M34 46l6 12m12-17 7 12m9-15 6 11"/>',
    "salad": '<path d="M14 68q-7-19 12-22-2-20 18-16 6-18 22-6 21-8 19 13 20 5 9 23-21 22-80 8z"/><path d="M24 62q20-10 55-21"/>',
}

object_sets = {
    "gen-n5-074": ("umbrella", "dictionary", "camera"),
    "gen-n5-t2-074": ("notebook", "pencil", "bag"),
    "gen-n5-t3-074": ("umbrella", "camera", "lunchbox"),
    "gen-n5-t4-074": ("hat", "towel", "drink"),
}
cards = {
    "gen-n5-t6-080": (
        ("月・水", "18:00–19:00"), ("火・木", "18:00–19:00"),
        ("火・木", "19:00–20:00"), ("月・水", "19:00–20:00"),
    ),
    "gen-n5-t8-080": (
        ("1 ばんせん", "10:15"), ("2 ばんせん", "10:15"),
        ("1 ばんせん", "10:30"), ("2 ばんせん", "10:30"),
    ),
    "gen-n5-t9-080": (
        ("9:00–18:00", "やすみ　月"), ("10:00–19:00", "やすみ　水"),
        ("10:00–19:00", "やすみ　月"), ("9:00–18:00", "やすみ　水"),
    ),
    "gen-n5-t10-080": (
        ("2 ばんのりば", "14:20"), ("2 ばんのりば", "14:40"),
        ("4 ばんのりば", "14:20"), ("4 ばんのりば", "14:40"),
    ),
}

def icon(name, x, y, size, color="#d6d6d6", angle=0):
    return (
        f'<g transform="translate({x} {y}) scale({size / 100})">'
        f'<g transform="rotate({angle} 50 50)" color="{color}">{icons[name]}</g></g>'
    )


def layout(*objects):
    return "".join(icon(*obj) for obj in objects)


def signs(lines):
    return (
        '<rect x="58" y="102" width="364" height="198" rx="10" fill="#f5f5f5"/>'
        + text(lines[0], 240, 170, 39) + text(lines[1], 240, 248, 45)
    )


def text(value, x, y, size):
    return (
        f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="middle" '
        f'font-family="Noto Sans CJK JP, sans-serif" font-weight="600" '
        f'fill="#222" stroke="none">{escape(value)}</text>'
    )


def clock(hour, minute):
    def endpoint(turn, radius):
        radians = 2 * pi * turn
        return 240 + radius * sin(radians), 217 - radius * cos(radians)

    parts = ['<circle cx="240" cy="217" r="125" fill="#fff" stroke-width="5"/>']
    for number in range(1, 13):
        x, y = endpoint(number / 12, 101)
        parts.append(text(str(number), round(x), round(y) + 8, 25))
    for turn, radius, width in (((hour + minute / 60) / 12, 63, 8), (minute / 60, 91, 5)):
        x, y = endpoint(turn, radius)
        parts.append(f'<path d="M240 217 L{x:.1f} {y:.1f}" stroke-width="{width}"/>')
    parts.append('<circle cx="240" cy="217" r="6" fill="#222"/>')
    return "".join(parts)


def room(shelf_x, television_x, table_x, desktop):
    ornament_y = 112 if desktop == "flower" else 123
    return layout(("table", table_x, 132, 168), ("shelf", shelf_x, 123, 157),
                  ("tv", television_x, 192, 112), (desktop, table_x + 36, ornament_y, 70))


def desk(above, below):
    return layout(("table", 80, 114, 280), ("chair", 356, 162, 103),
                  *above, *below)


def food_box(foods, cake=False):
    positions = (154, 240, 326) if cake else (151, 329, 240)
    return (
        '<rect x="76" y="119" width="328" height="187" rx="24" fill="#f4f4f4"/>'
        + "".join(icon(food, position - 43, 165, 86) for food, position in zip(foods, positions))
    )


def panels_for(question_id):
    if question_id in cards:
        return [signs(lines) for lines in cards[question_id]]
    if question_id == "gen-n5-071":
        return [clock(hour, minute) for hour, minute in ((9, 0), (9, 30), (10, 0), (10, 30))]
    if question_id == "gen-n5-078":
        return [room(*details) for details in (
            (311, 34, 155, "cup"), (28, 179, 307, "cup"),
            (311, 34, 155, "flower"), (140, 47, 276, "flower"),
        )]
    if question_id == "gen-n5-t2-078":
        return [
            layout(("table", 180, 145, 190), ("shelf", shelf_x, 147, 145)) + ornament
            for shelf_x, ornament in (
                (24, '<g transform="translate(224 135) scale(0.16)">' + clock(9, 0) + '</g>'),
                (24, icon("flower", 227, 131, 70)),
                (343, '<g transform="translate(224 135) scale(0.16)">' + clock(9, 0) + '</g>'),
                (343, icon("flower", 227, 131, 70)),
            )
        ]
    if question_id == "gen-n5-t3-078":
        return [
            '<path d="M42 225h396v13H42zM55 238h8v92h-8zm362 0h8v92h-8z"/>'
            + layout(("flower", flower_x, 145, 98),
                   ("cup", cup_x, 158, 90))
            for flower_x, cup_x in ((190, 303), (190, 77), (68, 190), (303, 190))
        ]
    if question_id == "gen-n5-t4-078":
        return [
            layout(("table", 40, 118, 300), ("chair", 335, 150, 123), ("cat", x, y, 90))
            for x, y in ((150, 229), (362, 164), (150, 108), (356, 256))
        ]
    if question_id == "gen-n5-t6-074":
        return [
            '<path d="M122 170v148h236V170m-236 63h236" fill="none" stroke-width="7"/>'
            + icon("umbrella", x, 105 if size == 175 else 158, size, color)
            for x, size, color in ((110, 175, "#9bbdda"), (124, 95, "#9bbdda"),
                                   (216, 175, "#e2999b"), (248, 95, "#e2999b"))
        ]
    if question_id == "gen-n5-t7-074":
        return [
            '<ellipse cx="240" cy="211" rx="173" ry="116" fill="#f4f4f4"/>'
            + layout(*objects)
            for objects in (
                (("fork", 130, 157, 100), ("spoon", 256, 157, 100)),
                (("bowl", 128, 128, 105), ("cup", 262, 132, 100), ("sticks", 178, 213, 125)),
                (("sticks", 282, 149, 105, "#d6d6d6", 90), ("bowl", 212, 144, 91)),
                (("spoon", 215, 156, 91), ("fork", 269, 156, 90)),
            )
        ]
    if question_id == "gen-n5-t7-080":
        return [
            layout(*objects) + separator
            for objects, separator in (
                ((("cloud", 95, 132, 100), ("rain", 285, 132, 100)), text("→", 240, 201, 44)),
                ((("sun", 155, 115, 170),), ""),
                ((("rain", 95, 132, 100), ("sun", 285, 132, 100)), text("→", 240, 201, 44)),
                ((("snow", 155, 115, 170),), ""),
            )
        ]
    if question_id == "gen-n5-t8-074":
        return [
            desk(above, below)
            for above, below in (
                ((("notebook", 124, 113, 70),), (("bag", 368, 191, 59),)),
                ((("cup", 211, 125, 65),), (("bag", 196, 203, 86),)),
                ((("notebook", 116, 102, 91), ("pencil", 238, 116, 63)), (("bag", 195, 203, 86),)),
                ((("bag", 195, 92, 83),), (("notebook", 195, 212, 80),)),
            )
        ]
    if question_id == "gen-n5-t9-074":
        fruit, dark = "cake-fruit", "cake-dark"
        return [food_box(foods, cake=True) for foods in ((fruit, fruit, dark), (fruit, dark, dark),
                                                         (fruit, fruit, fruit), (dark, dark, dark))]
    if question_id == "gen-n5-t10-074":
        return [food_box(foods) for foods in (("fish", "rice"), ("rice", "meat"),
                                               ("meat", "rice"), ("rice", "fish", "salad"))]
    raise KeyError(f"No illustrated choices for {question_id}")


def render_choices(question_id):
    canvas = (
        '<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="800" '
        'viewBox="0 0 1024 800"><rect width="1024" height="800" fill="white"/>'
        '<g fill="#d6d6d6" stroke="#222" stroke-width="3" stroke-linejoin="round" '
        'stroke-linecap="round">'
    )
    if question_id in object_sets:
        for index, (label, item) in enumerate(zip("アイウ", object_sets[question_id])):
            x = 36 + index * 324
            canvas += (
                f'<g transform="translate({x} 170)">'
                '<rect width="304" height="460" rx="12" fill="white"/>'
                + text(label, 152, 96, 54) + icon(item, 52, 155, 200) + '</g>'
            )
    else:
        for index, drawing in enumerate(panels_for(question_id)):
            x, y = 24 + (index % 2) * 496, 24 + (index // 2) * 386
            canvas += (
                f'<g transform="translate({x} {y})">'
                '<rect width="480" height="366" rx="12" fill="white"/>'
                + text(str(index + 1), 45, 65, 42) + drawing + '</g>'
            )
    return canvas + '</g></svg>\n'
