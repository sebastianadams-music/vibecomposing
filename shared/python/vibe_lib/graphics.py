"""Reusable full-colour pop-art graphic notation primitives for LilyPond 2.24+."""

from __future__ import annotations

import math
from typing import Iterable, Sequence

RGB = tuple[float, float, float]
Point = tuple[float, float]

# 1966 Adam West Batman Pop-Art Color Palette
BAT_PALETTE: dict[str, RGB] = {
    "yellow": (1.00, 0.84, 0.04),
    "crimson": (0.90, 0.22, 0.27),
    "cobalt": (0.04, 0.28, 0.58),
    "navy": (0.09, 0.14, 0.28),
    "green": (0.15, 0.72, 0.44),
    "magenta": (0.86, 0.08, 0.46),
    "purple": (0.48, 0.18, 0.74),
    "orange": (1.00, 0.42, 0.00),
    "cream": (0.99, 0.96, 0.86),
    "sky": (0.84, 0.93, 0.99),
    "ink": (0.07, 0.07, 0.09),
    "white": (1.00, 1.00, 1.00),
}


def ly_rgb(color: RGB) -> str:
    """Format an RGB tuple (0.0..1.0) as a LilyPond Scheme rgb-color expression."""
    r, g, b = (max(0.0, min(1.0, float(c))) for c in color)
    return f"#(rgb-color {r:.3f} {g:.3f} {b:.3f})"


def _fmt_pt(pt: Point) -> str:
    return f"({pt[0]:.3f} . {pt[1]:.3f})"


def combine_layers(layers: Sequence[str]) -> str:
    """Nest a non-empty sequence of LilyPond markup strings using \\combine."""
    items = [layer.strip() for layer in layers if layer and layer.strip()]
    if not items:
        return "\\null"
    expr = items[-1]
    for layer in reversed(items[:-1]):
        expr = f"\\combine\n  {layer}\n  {expr}"
    return expr


def ly_polygon(
    points: Sequence[Point],
    fill_color: RGB,
    stroke_color: RGB | None = BAT_PALETTE["ink"],
    stroke_width: float = 0.18,
    shadow_offset: Point | None = None,
    shadow_color: RGB = BAT_PALETTE["ink"],
) -> str:
    """Draw a filled polygon with optional drop shadow and crisp ink outline."""
    pts_scheme = " ".join(_fmt_pt(p) for p in points)
    layers: list[str] = []

    if shadow_offset is not None:
        dx, dy = shadow_offset
        sh_pts = " ".join(_fmt_pt((x + dx, y + dy)) for x, y in points)
        layers.append(f"\\with-color {ly_rgb(shadow_color)} \\polygon #'({sh_pts})")

    layers.append(f"\\with-color {ly_rgb(fill_color)} \\polygon #'({pts_scheme})")

    if stroke_color is not None and stroke_width > 0 and len(points) >= 2:
        cmds = [f"(moveto {points[0][0]:.3f} {points[0][1]:.3f})"]
        for x, y in points[1:]:
            cmds.append(f"(lineto {x:.3f} {y:.3f})")
        cmds.append("(closepath)")
        layers.append(f"\\with-color {ly_rgb(stroke_color)} \\path #{stroke_width:.2f} #'({' '.join(cmds)})")

    return combine_layers(layers)


def ly_path(
    commands: Iterable[str],
    color: RGB,
    stroke_width: float = 0.25,
) -> str:
    """Draw a stroked LilyPond \\path from raw path command strings."""
    joined = " ".join(commands)
    return f"\\with-color {ly_rgb(color)} \\path #{stroke_width:.2f} #'({joined})"


def ly_circle(
    cx: float,
    cy: float,
    radius: float,
    color: RGB,
    filled: bool = True,
    thickness: float = 0.18,
) -> str:
    """Draw a filled or stroked circle centered at `(cx, cy)`."""
    flag = "##t" if filled else "##f"
    return (
        f"\\translate #'({cx:.3f} . {cy:.3f}) "
        f"\\with-color {ly_rgb(color)} "
        f"\\draw-circle #{radius:.3f} #{thickness:.2f} {flag}"
    )


def ly_comic_text(
    text: str,
    cx: float,
    cy: float,
    color: RGB,
    fontsize: float = 3.0,
    angle: float = 0.0,
    shadow_color: RGB | None = BAT_PALETTE["ink"],
    shadow_shift: Point = (0.24, -0.24),
) -> str:
    """Render bold comic-book sans-serif lettering with optional angled drop shadow."""
    escaped = text.replace("\\", "\\\\").replace('"', '\\"')
    base_txt = f'\\sans \\bold \\fontsize #{fontsize:.1f} "{escaped}"'
    if abs(angle) > 1e-3:
        base_txt = f"\\rotate #{angle:.1f} {base_txt}"

    layers: list[str] = []
    if shadow_color is not None:
        sx, sy = cx + shadow_shift[0], cy + shadow_shift[1]
        layers.append(f"\\translate #'({sx:.3f} . {sy:.3f}) \\with-color {ly_rgb(shadow_color)} {base_txt}")
    layers.append(f"\\translate #'({cx:.3f} . {cy:.3f}) \\with-color {ly_rgb(color)} {base_txt}")
    return combine_layers(layers)


def ly_starburst(
    cx: float,
    cy: float,
    r_outer: float,
    r_inner: float,
    spikes: int = 12,
    fill_color: RGB = BAT_PALETTE["yellow"],
    stroke_color: RGB | None = BAT_PALETTE["ink"],
    seed: int = 0,
    aspect_x: float = 1.25,
) -> str:
    """Build an irregular comic-book action starburst polygon with black drop shadow."""
    pts: list[Point] = []
    total = max(6, spikes * 2)
    for i in range(total):
        ang = (2.0 * math.pi * i) / total + (seed * 0.17)
        is_tip = (i % 2) == 0
        jitter = 1.0 + 0.14 * math.sin((i + 1) * 1.9 + seed * 1.3)
        rad = (r_outer if is_tip else r_inner) * jitter
        pts.append((cx + math.cos(ang) * rad * aspect_x, cy + math.sin(ang) * rad))
    return ly_polygon(
        pts,
        fill_color=fill_color,
        stroke_color=stroke_color,
        stroke_width=0.20,
        shadow_offset=(0.35, -0.35),
    )


def ly_zigzag(
    points: Sequence[Point],
    color: RGB = BAT_PALETTE["crimson"],
    width: float = 0.28,
) -> str:
    """Draw a jagged polyline (electric bolt, sawtooth scream, or tire skid)."""
    if len(points) < 2:
        return "\\null"
    cmds = [f"(moveto {points[0][0]:.3f} {points[0][1]:.3f})"]
    for x, y in points[1:]:
        cmds.append(f"(lineto {x:.3f} {y:.3f})")
    return ly_path(cmds, color=color, stroke_width=width)


def ly_ribbon(
    start: Point,
    cubic_segments: Sequence[tuple[Point, Point, Point]],
    color: RGB = BAT_PALETTE["cobalt"],
    width: float = 0.42,
) -> str:
    """Draw a smooth cubic Bezier pitch-contour curve."""
    cmds = [f"(moveto {start[0]:.3f} {start[1]:.3f})"]
    for c1, c2, end in cubic_segments:
        cmds.append(
            f"(curveto {c1[0]:.3f} {c1[1]:.3f} {c2[0]:.3f} {c2[1]:.3f} {end[0]:.3f} {end[1]:.3f})"
        )
    return ly_path(cmds, color=color, stroke_width=width)


def ly_bat_emblem(
    cx: float,
    cy: float,
    scale: float = 1.0,
    oval_color: RGB = BAT_PALETTE["yellow"],
    bat_color: RGB = BAT_PALETTE["ink"],
) -> str:
    """Draw a stylized 1966 Batman yellow oval with bat silhouette."""
    oval_pts: list[Point] = []
    for i in range(28):
        ang = (2.0 * math.pi * i) / 28
        oval_pts.append((cx + math.cos(ang) * 3.1 * scale, cy + math.sin(ang) * 1.75 * scale))
    oval = ly_polygon(oval_pts, fill_color=oval_color, stroke_color=bat_color, stroke_width=0.22)

    # Symmetric stylized bat silhouette
    bat_rel: list[Point] = [
        (0.00, 0.85),
        (0.24, 1.15),
        (0.45, 0.52),
        (1.05, 0.55),
        (1.75, 1.05),
        (2.45, 0.45),
        (1.85, -0.35),
        (1.25, -0.15),
        (0.85, -0.65),
        (0.32, -0.42),
        (0.00, -1.05),
        (-0.32, -0.42),
        (-0.85, -0.65),
        (-1.25, -0.15),
        (-1.85, -0.35),
        (-2.45, 0.45),
        (-1.75, 1.05),
        (-1.05, 0.55),
        (-0.45, 0.52),
        (-0.24, 1.15),
    ]
    bat_pts = [(cx + x * scale, cy + y * scale) for x, y in bat_rel]
    bat = ly_polygon(bat_pts, fill_color=bat_color, stroke_color=None, stroke_width=0.0)
    return combine_layers([oval, bat])


def ly_panel_frame(
    width: float,
    half_h: float,
    bg_color: RGB,
    x0: float = 0.25,
    dot_color: RGB | None = None,
    guide_color: RGB | None = None,
    border_color: RGB = BAT_PALETTE["ink"],
) -> str:
    """Build a comic-strip panel box with optional Ben-Day dots and 3-line Stripsody guides."""
    x1 = x0 + width
    rect = [(x0, -half_h), (x1, -half_h), (x1, half_h), (x0, half_h)]
    layers: list[str] = [
        ly_polygon(rect, fill_color=bg_color, stroke_color=None, stroke_width=0.0),
    ]

    if dot_color is not None:
        # Subtle Ben-Day halftone dot corner accent
        cols = 6
        rows = 4
        for c in range(cols):
            for r in range(rows):
                if c + r <= 5:
                    dx = x0 + 0.8 + c * 1.05
                    dy = half_h - 0.75 - r * 0.85
                    layers.append(ly_circle(dx, dy, 0.14, dot_color, filled=True, thickness=0.0))

    if guide_color is not None:
        for gy in (-3.2, 0.0, 3.2):
            layers.append(
                ly_path(
                    [f"(moveto {x0 + 0.2:.3f} {gy:.2f})", f"(lineto {x1 - 0.2:.3f} {gy:.2f})"],
                    color=guide_color,
                    stroke_width=0.08,
                )
            )

    # Crisp comic-panel frame border
    border_cmds = [
        f"(moveto {x0:.3f} {-half_h:.3f})",
        f"(lineto {x1:.3f} {-half_h:.3f})",
        f"(lineto {x1:.3f} {half_h:.3f})",
        f"(lineto {x0:.3f} {half_h:.3f})",
        "(closepath)",
    ]
    layers.append(ly_path(border_cmds, color=border_color, stroke_width=0.28))
    return combine_layers(layers)


def ly_panel_markup(layers: Sequence[str], half_h: float = 6.8) -> str:
    """Wrap combined graphic layers in a zero-width LilyPond markup block."""
    combined = combine_layers(layers)
    return f"\\markup \\with-dimensions #'(0 . 0) #'({-half_h:.1f} . {half_h:.1f}) {{\n{combined}\n}}"
