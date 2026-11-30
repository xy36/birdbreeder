"""Constructs the feather app icon from a curved shaft and a width profile.

Run it in any folder: it writes icon_full, icon_fg, icon_bg, icon_mono and
splash as 1024 px SVGs. Render those to PNG (e.g. in a browser canvas),
copy them to assets/branding/ and run `dart run flutter_launcher_icons`
and `dart run flutter_native_splash:create`.

The shaft (rachis) is a quadratic curve. Each vane is offset from it along
the normal by a smooth width profile; the left vane is broader, as on a
real flight feather. Notches in the profile split the vane, barbs run at
an angle toward the tip, and a few downy strands sit at the base.
"""
import math

def q(p0, p1, p2, t):
    a = (1 - t) ** 2
    b = 2 * (1 - t) * t
    c = t * t
    return (a * p0[0] + b * p1[0] + c * p2[0], a * p0[1] + b * p1[1] + c * p2[1])

def dq(p0, p1, p2, t):
    return (2 * (1 - t) * (p1[0] - p0[0]) + 2 * t * (p2[0] - p1[0]),
            2 * (1 - t) * (p1[1] - p0[1]) + 2 * t * (p2[1] - p1[1]))

# Shaft from the quill end (bottom) to the tip (top), bending to the right.
P0, P1, P2 = (512, 910), (474, 500), (604, 104)
VANE_START = 0.2

def normal(t):
    dx, dy = dq(P0, P1, P2, t)
    n = math.hypot(dx, dy)
    return (-dy / n, dx / n)  # points to the left of the upward direction

def profile(t, maxw, notches):
    if t <= VANE_START:
        return 0.0
    u = (t - VANE_START) / (1 - VANE_START)
    # Full quickly, longest around 40 %, then a long elegant taper.
    w = maxw * (math.sin(math.pi * min(u, 1) ** 0.62) ** 0.9)
    for tn, depth in notches:
        w *= 1 - depth * math.exp(-((t - tn) / 0.010) ** 2)
    return w

LEFT = dict(maxw=138, notches=[], lag=0.085)
RIGHT = dict(maxw=82, notches=[], lag=0.07)
# Splits: where the vane parts along a barb (t on the shaft, depth 0..1).
SPLITS = [(LEFT, 1, 0.46, 0.5), (LEFT, 1, 0.66, 0.36), (RIGHT, -1, 0.55, 0.42)]

def edge(side, sign, steps=220):
    pts = []
    for i in range(steps + 1):
        t = VANE_START + (1 - VANE_START) * i / steps
        # Barbs lean toward the tip, so the edge sits a little further up
        # the shaft than the barb's root.
        root = max(VANE_START, t - side['lag'] * math.sin(math.pi * (t - VANE_START) / (1 - VANE_START)))
        sx, sy = q(P0, P1, P2, t)
        nx, ny = normal(root)
        w = profile(root, side['maxw'], side['notches'])
        pts.append((sx + sign * nx * w, sy + sign * ny * w))
    return pts

def split_wedges():
    shapes = []
    for side, sign, t, depth in SPLITS:
        # A thin wedge along the barb that starts at t: open at the edge,
        # closing toward the shaft, like barbs that have come apart.
        tip_t = min(1.0, t + side['lag'] * 1.15)
        sx, sy = shaft_point(t)
        nx, ny = normal(t)
        w = profile(t, side['maxw'], side['notches'])
        ex, ey = shaft_point(tip_t)
        ex += sign * nx * w * 1.2
        ey += sign * ny * w * 1.2
        ix = ex + (sx - ex) * depth
        iy = ey + (sy - ey) * depth
        dx, dy = ex - ix, ey - iy
        n = math.hypot(dx, dy)
        px, py = -dy / n * 6, dx / n * 6
        mx, my = (ix + ex) / 2, (iy + ey) / 2
        shapes.append(f'M{ix:.1f} {iy:.1f} Q{mx + px * 0.9:.1f} {my + py * 0.9:.1f} {ex + px:.1f} {ey + py:.1f} L{ex - px:.1f} {ey - py:.1f} Q{mx - px * 0.3:.1f} {my - py * 0.3:.1f} {ix:.1f} {iy:.1f} Z')
    return ' '.join(shapes)

def shaft_point(t):
    return q(P0, P1, P2, t)

def path(points, close=True):
    d = 'M' + ' L'.join(f'{x:.1f} {y:.1f}' for x, y in points)
    return d + (' Z' if close else '')

def vane(side, sign):
    outer = edge(side, sign)
    spine = [shaft_point(VANE_START + (1 - VANE_START) * i / 220) for i in range(221)]
    return path(outer + spine[::-1])

def barbs(side, sign, count):
    lines = []
    for i in range(1, count):
        t = VANE_START + (1 - VANE_START) * i / count
        if t > 0.96:
            continue
        sx, sy = shaft_point(t)
        tip_t = min(1.0, t + side['lag'] * 1.15)
        nx, ny = normal(t)
        w = profile(t, side['maxw'], side['notches']) * 0.96
        ex, ey = shaft_point(tip_t)
        ex += sign * nx * w
        ey += sign * ny * w
        cx = (sx + ex) / 2 + sign * nx * 6
        cy = (sy + ey) / 2 + sign * ny * 6 + 6
        lines.append(f'M{sx:.1f} {sy:.1f} Q{cx:.1f} {cy:.1f} {ex:.1f} {ey:.1f}')
    return ' '.join(lines)

def shaft_line(t0=0.2, t1=0.97):
    pts = [shaft_point(t0 + (t1 - t0) * i / 80) for i in range(81)]
    return path(pts, close=False)

def fluff():
    # Loose barbs at the base of each vane: the soft, unhooked part of a
    # real feather, reaching a little beyond the outline.
    lines = []
    for side, sign, ts in ((LEFT, 1, [0.205, 0.215, 0.226, 0.238, 0.25]), (RIGHT, -1, [0.21, 0.222, 0.235])):
        for k, t in enumerate(ts):
            sx, sy = shaft_point(t)
            nx, ny = normal(t)
            w = max(profile(t + 0.03, side['maxw'], []), 30) * (1.25 + 0.05 * k)
            dx, dy = dq(P0, P1, P2, t)
            dn = math.hypot(dx, dy)
            ux, uy = dx / dn, dy / dn
            ex = sx + sign * nx * w + ux * (10 + 6 * k)
            ey = sy + sign * ny * w + uy * (10 + 6 * k)
            cx = sx + sign * nx * w * 0.6 - ux * 14
            cy = sy + sign * ny * w * 0.6 - uy * 14
            lines.append(f'M{sx:.1f} {sy:.1f} Q{cx:.1f} {cy:.1f} {ex:.1f} {ey:.1f}')
    return ' '.join(lines)

def shaft_shape():
    # Tapered rachis: 16 px at the quill, 3 px at the tip.
    left, right = [], []
    for i in range(121):
        t = 0.02 + 0.97 * i / 120
        x, y = shaft_point(t)
        nx, ny = normal(t)
        w = 9.5 - 8 * t ** 0.8
        left.append((x + nx * w, y + ny * w))
        right.append((x - nx * w, y - ny * w))
    return path(left + right[::-1])

def down():
    # Soft afterfeather: a loose fan of fine strands with uneven length and
    # direction, each with a slight wave, so it reads as fluff.
    import random
    rng = random.Random(7)
    strands = []
    for sign in (1, -1):
        for k in range(7 if sign == 1 else 5):
            t = 0.150 + 0.045 * rng.random()
            sx, sy = shaft_point(t)
            nx, ny = normal(t)
            dx, dy = dq(P0, P1, P2, t)
            dn = math.hypot(dx, dy)
            ux, uy = dx / dn, dy / dn
            ang = math.radians(rng.uniform(-55, 25))  # minus leans to the base
            vx = sign * nx * math.cos(ang) + ux * math.sin(ang)
            vy = sign * ny * math.cos(ang) + uy * math.sin(ang)
            length = rng.uniform(24, 58) * (1.1 if sign == 1 else 0.85)
            ex, ey = sx + vx * length, sy + vy * length
            wave = rng.uniform(-9, 9)
            mx = sx + vx * length * 0.5 + (-vy) * wave
            my = sy + vy * length * 0.5 + vx * wave
            strands.append(f'M{sx:.1f} {sy:.1f} Q{mx:.1f} {my:.1f} {ex:.1f} {ey:.1f}')
    return ' '.join(strands)

DEFS = '''<defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#4F8261"/>
      <stop offset="1" stop-color="#26463A"/>
    </linearGradient>
    <radialGradient id="glow" cx="0.26" cy="0.14" r="0.95">
      <stop offset="0" stop-color="#FFFFFF" stop-opacity="0.16"/>
      <stop offset="0.6" stop-color="#FFFFFF" stop-opacity="0.02"/>
      <stop offset="1" stop-color="#FFFFFF" stop-opacity="0"/>
    </radialGradient>
    <linearGradient id="vaneL" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#FFFDF8"/>
      <stop offset="0.55" stop-color="#F6EEDF"/>
      <stop offset="1" stop-color="#E2D3B6"/>
    </linearGradient>
    <linearGradient id="vaneR" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#EEE3CE"/>
      <stop offset="1" stop-color="#D3BF9B"/>
    </linearGradient>
    <linearGradient id="rachis" x1="0" y1="1" x2="0" y2="0">
      <stop offset="0" stop-color="#C46F36"/>
      <stop offset="0.35" stop-color="#E9A06A"/>
      <stop offset="1" stop-color="#F6D3AE"/>
    </linearGradient>
    <filter id="shadow" x="-40%" y="-40%" width="180%" height="180%">
      <feGaussianBlur in="SourceAlpha" stdDeviation="30"/>
      <feOffset dy="28" result="b"/>
      <feFlood flood-color="#0C1B12" flood-opacity="0.46"/>
      <feComposite in2="b" operator="in"/>
    </filter>
    <filter id="fuzz" x="-20%" y="-20%" width="140%" height="140%">
      <feGaussianBlur stdDeviation="0.7"/>
    </filter>
    <filter id="groove" x="-20%" y="-20%" width="140%" height="140%">
      <feGaussianBlur stdDeviation="9"/>
    </filter>
  </defs>'''

BG = '<rect width="1024" height="1024" fill="url(#bg)"/><rect width="1024" height="1024" fill="url(#glow)"/>'
BODY_START = '<g>'
BODY_END = '</g>'
# Monochrome silhouette for themed icons: vanes with their splits and the
# shaft in plain white; everything else in the body group is hidden.
MONO = '<g mask="url(#splits)" fill="#FFFFFF"><path d="{rv}"/><path d="{lv}"/></g><path d="{sh}" fill="#FFFFFF"/><g display="none">'

def svg(detail=True, rotate=34, background=True, scale=1.14, mono=False, shadow=True):
    barb_l = barbs(LEFT, 1, 64) if detail else ''
    barb_r = barbs(RIGHT, -1, 58) if detail else ''
    downy = down() if detail else ''
    return f'''<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">
  {DEFS}
  {BG if background else ''}
  <g transform="rotate({rotate} 512 512) translate(512 512) scale({scale}) translate(-532 -500)">
    <defs>
      <clipPath id="vanes"><path d="{vane(RIGHT, -1)}"/><path d="{vane(LEFT, 1)}"/></clipPath>
      <mask id="splits" maskUnits="userSpaceOnUse" x="0" y="0" width="1024" height="1024">
        <rect width="1024" height="1024" fill="white"/>
        <path d="{split_wedges()}" fill="black"/>
      </mask>
      <linearGradient id="sheen" x1="0" y1="0" x2="1" y2="0">
        <stop offset="0" stop-color="#FFFFFF" stop-opacity="0"/>
        <stop offset="1" stop-color="#FFFFFF" stop-opacity="0.55"/>
      </linearGradient>
    </defs>
    {MONO.format(rv=vane(RIGHT, -1), lv=vane(LEFT, 1), sh=shaft_shape()) if mono else ''}
    <path d="{downy}" stroke="#F1E9DA" stroke-opacity="0.6" stroke-width="1.9" filter="url(#fuzz)" fill="none" stroke-linecap="round"/>
    <g filter="url(#shadow)" opacity="{1 if shadow else 0}">
      <path d="{vane(RIGHT, -1)}" fill="#000"/>
      <path d="{vane(LEFT, 1)}" fill="#000"/>
      <path d="{shaft_shape()}" fill="#000"/>
    </g>
    <g mask="url(#splits)">
      <path d="{vane(RIGHT, -1)}" fill="url(#vaneR)"/>
      <path d="{vane(LEFT, 1)}" fill="url(#vaneL)"/>
      <g clip-path="url(#vanes)">
        <path d="{barb_l}" stroke="#C7B08A" stroke-opacity="0.5" stroke-width="2.2" fill="none" stroke-linecap="round"/>
        <path d="{barb_r}" stroke="#A88F66" stroke-opacity="0.55" stroke-width="2.2" fill="none" stroke-linecap="round"/>
      </g>
    </g>
    <g clip-path="url(#vanes)">
      <path d="{shaft_line()}" stroke="#6E5A3A" stroke-opacity="0.16" stroke-width="34" fill="none" filter="url(#groove)"/>
    </g>
    <path d="{shaft_shape()}" fill="url(#rachis)"/>
    <path d="{shaft_line(0.06, 0.9)}" stroke="#FFF4E6" stroke-opacity="0.55" stroke-width="2" fill="none" stroke-linecap="round" transform="translate(-2.5 0)"/>
    {'</g>' if mono else ''}
  </g>
</svg>
'''

VARIANTS = {
    'f1': dict(),
    'icon_full': dict(),
    # flutter_launcher_icons insets the foreground by 16 % per side, so the
    # layer is drawn at about full size and lands inside the safe zone.
    'icon_fg': dict(background=False, scale=1.0),
    'icon_mono': dict(background=False, scale=1.0, mono=True, shadow=False),
    'splash': dict(background=False, scale=0.8, shadow=False),
}
for name, opts in VARIANTS.items():
    with open(f'{name}.svg', 'w', encoding='utf-8') as f:
        f.write(svg(**opts))
with open('icon_bg.svg', 'w', encoding='utf-8') as f:
    f.write(f'<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">{DEFS}{BG}</svg>')
print('ok')
