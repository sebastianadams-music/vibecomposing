"""Generator for Piece 008: BATSODY!

Full-colour pop-art graphic score inspired by Cathy Berberian's Stripsody
and the 1966 Adam West Batman television series, for an unspecified solo performer.

Generates 40 proportional 4/4 comic-strip panels (4 seconds each at 4 = 60 BPM -> 160.0s),
with transparent traditional notation on a 3-line HIGH / MID / LOW graphic staff
and a synchronized expressive solo acoustic MIDI/MP3 realization.
"""

from __future__ import annotations

import json
import math
from dataclasses import dataclass
from pathlib import Path

from vibe_lib.graphics import (
    BAT_PALETTE as P,
    ly_bat_emblem,
    ly_circle,
    ly_comic_text,
    ly_panel_frame,
    ly_panel_markup,
    ly_path,
    ly_polygon,
    ly_ribbon,
    ly_starburst,
    ly_zigzag,
)
from vibe_lib.lily import UNLICENSE_COPYRIGHT, render_header, render_score, write_lilypond

TOTAL_PANELS = 40
TEMPO_BPM = 60
PANEL_X0 = 0.25
PANEL_WIDTH = 17.6
PANEL_HALF_H = 5.4
MARKUP_HALF_H = 8.4  # Generous vertical comic gutter; spans 2 spacious PDF pages


@dataclass(frozen=True)
class PanelSpec:
    """One 4-second comic-strip graphic panel and its synchronized solo realization."""

    bar_num: int
    scene: str
    title_text: str
    bg_name: str
    dot_name: str | None
    layers: list[str]
    music_bar: str


def _ts_label(bar_num: int) -> str:
    sec = (bar_num - 1) * 4
    mins, rem = divmod(sec, 60)
    return f"{mins}:{rem:02d}"


def _base_panel(
    bar_num: int,
    bg_name: str,
    dot_name: str | None = None,
    guide_name: str = "navy",
    border_name: str = "ink",
) -> list[str]:
    """Create the framed comic background, 3-line Stripsody guides, and timestamp tag."""
    frame = ly_panel_frame(
        width=PANEL_WIDTH,
        half_h=PANEL_HALF_H,
        bg_color=P[bg_name],
        x0=PANEL_X0,
        dot_color=P[dot_name] if dot_name else None,
        guide_color=P[guide_name],
        border_color=P[border_name],
    )
    ts_color = P["yellow"] if bg_name in ("navy", "cobalt", "purple") else P["ink"]
    ts = ly_comic_text(_ts_label(bar_num), 14.2, 4.15, ts_color, fontsize=-2.6, angle=0.0, shadow_color=None)
    return [frame, ts]


def _speed_lines(y_center: float, color_name: str = "ink", count: int = 5) -> list[str]:
    out: list[str] = []
    for i in range(count):
        yy = y_center + (i - count / 2.0 + 0.5) * 1.05
        x_a = 1.1 + (i % 2) * 1.1
        x_b = 5.2 + (i % 3) * 0.9
        out.append(ly_path([f"(moveto {x_a:.2f} {yy:.2f})", f"(lineto {x_b:.2f} {yy:.2f})"], P[color_name], 0.16))
    return out


def _sine_points(x_start: float, x_end: float, y_base: float, amp: float, cycles: float, steps: int = 20) -> list[tuple[float, float]]:
    pts: list[tuple[float, float]] = []
    for i in range(steps + 1):
        t = i / steps
        x = x_start + t * (x_end - x_start)
        y = y_base + amp * math.sin(t * cycles * 2.0 * math.pi)
        pts.append((x, y))
    return pts


def build_panels() -> list[PanelSpec]:
    """Construct all 40 full-colour pop-art graphic panels across 6 Batman scenes."""
    panels: list[PanelSpec] = []

    def add(bar_num: int, scene: str, title_text: str, bg: str, dot: str | None, extra: list[str], music: str, guide: str = "navy") -> None:
        layers = _base_panel(bar_num, bg, dot, guide_name=guide) + extra
        panels.append(PanelSpec(bar_num, scene, title_text, bg, dot, layers, music))

    # =========================================================================
    # SCENE 1 (Panels 1-5): OPENING FANFARE & BAT-PHONE
    # =========================================================================
    # Panel 1: Title emblem + compact Color-Timbre Key legend
    add(
        1, "Opening Fanfare", "BATSODY!", "cobalt", "yellow",
        [
            ly_bat_emblem(9.0, 2.2, scale=1.10),
            ly_comic_text("BATSODY!", 3.5, -1.1, P["yellow"], fontsize=1.4, angle=2.0),
            ly_comic_text("RED=Attack  YEL=Brass", 1.5, -3.2, P["white"], fontsize=-3.8, shadow_color=None),
            ly_comic_text("GRN=Air     MAG=Wild", 1.5, -4.4, P["white"], fontsize=-3.8, shadow_color=None),
        ],
        "d'2\\mf r4 a'4\\f",
        guide="sky",
    )

    # Panel 2: NA-NA-NA-NA! Surf-spy stepped motif
    step_pts = [(1.3, -2.4), (4.2, -2.4), (4.2, -0.5), (7.5, -0.5), (7.5, 1.3), (11.0, 1.3), (11.0, 2.9), (16.2, 2.9)]
    add(
        2, "Opening Fanfare", "NA-NA-NA-NA!", "yellow", "crimson",
        [
            ly_zigzag(step_pts, P["ink"], 0.44),
            ly_zigzag([(x, y + 0.32) for x, y in step_pts], P["crimson"], 0.22),
            ly_comic_text("NA-NA-NA-NA!", 1.5, 3.0, P["cobalt"], fontsize=-1.5, angle=3.0),
        ],
        "d'8\\mf f'8 e'8 d'8 g'8 f'8 a'4\\f",
    )

    # Panel 3: BAT-MAN! Big starburst leap
    add(
        3, "Opening Fanfare", "BAT-MAN!", "cream", "cobalt",
        [
            ly_starburst(9.0, 0.2, 3.9, 2.1, spikes=12, fill_color=P["yellow"], seed=3, aspect_x=1.4),
            ly_starburst(9.0, 0.2, 2.7, 1.4, spikes=10, fill_color=P["crimson"], seed=7, aspect_x=1.4),
            ly_comic_text("BAT-MAN!", 4.2, -0.4, P["yellow"], fontsize=1.2, angle=-4.0),
        ],
        "r4 a'8\\f d''8\\ff~ d''2",
    )

    # Panel 4: SPIN-WHOOSH! Bat-vortex swirl
    swirl = _sine_points(1.4, 16.3, 0.1, 2.7, 2.25, steps=26)
    add(
        4, "Opening Fanfare", "SPIN-WHOOSH!", "cobalt", "sky",
        [
            ly_circle(9.0, 0.1, 3.5, P["yellow"], filled=False, thickness=0.24),
            ly_circle(9.0, 0.1, 2.2, P["orange"], filled=False, thickness=0.20),
            ly_zigzag(swirl, P["white"], 0.30),
            ly_comic_text("SPIN-WHOOSH!", 1.7, 3.1, P["yellow"], fontsize=-1.6, angle=3.0),
        ],
        "d''16\\f e''16 f''16 g''16 a''16 g''16 f''16 e''16 d''16 c''16 b'16 a'16 g'4",
        guide="sky",
    )

    # Panel 5: RING-A-LING! Bat-phone red sonar rings
    add(
        5, "Opening Fanfare", "RING-A-LING!", "cream", "crimson",
        [
            ly_circle(4.6, 0.7, 3.0, P["crimson"], filled=False, thickness=0.22),
            ly_circle(4.6, 0.7, 2.0, P["crimson"], filled=False, thickness=0.26),
            ly_circle(4.6, 0.7, 1.0, P["yellow"], filled=True),
            ly_circle(13.2, -0.9, 2.4, P["cobalt"], filled=False, thickness=0.22),
            ly_comic_text("RING-A-LING!", 2.4, 2.5, P["crimson"], fontsize=-1.3, angle=4.0),
        ],
        "b''8.\\f r16 b''8.\\ff r16 b''8. r16 b''4",
    )

    # =========================================================================
    # SCENE 2 (Panels 6-10): BATPOLES & BATMOBILE
    # =========================================================================
    # Panel 6: WHOOSH-SLIDE! Steep Batpole glissando down
    add(
        6, "Batpoles & Batmobile", "WHOOSH-SLIDE!", "sky", "cobalt",
        [
            ly_ribbon((1.5, 4.2), [((5.0, 3.8), (7.5, -1.0), (16.0, -4.2))], P["cobalt"], 0.60),
            ly_ribbon((1.8, 4.5), [((5.3, 4.1), (7.8, -0.7), (16.3, -3.9))], P["yellow"], 0.24),
            ly_comic_text("WHOOSH-SLIDE!", 1.8, 1.2, P["crimson"], fontsize=-1.5, angle=-11.0),
        ],
        "c'''16\\ff b''16 a''16 g''16 f''16 e''16 d''16 c''16 b'16 a'16 g'16 f'16 e'16 d'16 c'8\\mp",
    )

    # Panel 7: KLICK-KLAK-BUZZ! Bat-computer blinking dots
    dots = [
        ly_circle(2.3 + i * 2.2, (i % 3 - 1) * 1.9, 0.52 + (i % 2) * 0.22, P["green" if i % 2 == 0 else "yellow"], filled=True)
        for i in range(7)
    ]
    add(
        7, "Batpoles & Batmobile", "KLICK-KLAK-BUZZ!", "navy", "green",
        dots + [
            ly_comic_text("KLICK-KLAK-BUZZ!", 1.3, 3.0, P["green"], fontsize=-2.5, angle=2.0),
        ],
        "c'16\\mp r16 g'16 r16 e''16 r16 b'16 r16 d''8-. r8 f'8-. r8",
        guide="cobalt",
    )

    # Panel 8: IGNITION... Climbing orange wedge
    add(
        8, "Batpoles & Batmobile", "IGNITION...", "cream", "orange",
        [
            ly_polygon([(1.5, -3.8), (16.3, -3.8), (16.3, 2.8), (1.5, -2.6)], P["orange"], shadow_offset=(0.28, -0.28)),
            ly_comic_text("IGNITION...", 2.4, 1.5, P["ink"], fontsize=-0.3, angle=8.0, shadow_color=P["yellow"]),
        ],
        "c'4\\pp\\< d'8 e'8 f'8 g'8 a'8 b'8\\f",
    )

    # Panel 9: VRRROOOM! Roaring turbine exhaust
    add(
        9, "Batpoles & Batmobile", "VRRROOOM!", "yellow", "orange",
        _speed_lines(0.0, "crimson", 6)
        + [
            ly_polygon([(1.6, -2.2), (16.2, -4.0), (16.2, 4.0), (1.6, 2.2)], P["orange"], shadow_offset=(0.28, -0.28)),
            ly_comic_text("VRRROOOM!", 3.2, -0.4, P["white"], fontsize=0.2, angle=2.0),
        ],
        "c''2\\ff~ c''8 d''8 e''8 f''8\\fff",
    )

    # Panel 10: SCREEECH! Sharp zigzag skid halt
    skid = [(1.5, 3.2), (3.9, -2.6), (6.0, 2.6), (8.4, -3.2), (10.8, 2.0), (13.0, -3.6), (15.8, -3.6)]
    add(
        10, "Batpoles & Batmobile", "SCREEECH!", "cream", "crimson",
        [
            ly_zigzag(skid, P["crimson"], 0.42),
            ly_zigzag([(x + 0.28, y + 0.28) for x, y in skid], P["ink"], 0.20),
            ly_comic_text("SCREEECH!", 3.0, 2.9, P["crimson"], fontsize=0.0, angle=-6.0),
        ],
        "g''8\\fff f''8 e''8 d''8 c''8 b'8 a'8\\sfz r8",
    )

    # =========================================================================
    # SCENE 3 (Panels 11-18): GOTHAM NOIR & ROGUES' GALLERY
    # =========================================================================
    # Panel 11: SHHH... TIP-TOE
    tiptoes = [ly_circle(2.2 + i * 2.5, -2.9 + (i % 2) * 0.85, 0.34, P["sky"], filled=True) for i in range(6)]
    add(
        11, "Rogues' Gallery", "SHHH... TIP-TOE", "navy", "cobalt",
        tiptoes + [
            ly_comic_text("SHHH... TIP-TOE", 1.8, 2.1, P["sky"], fontsize=-1.3, angle=0.0),
        ],
        "r8 c'8\\pp r8 d'8 r8 e'8 r8 c'8",
        guide="cobalt",
    )

    # Panel 12: ? ? ? HEH-HEH! (Riddler)
    add(
        12, "Rogues' Gallery", "? ? ? HEH-HEH!", "green", "yellow",
        [
            ly_comic_text("?", 2.6, 0.7, P["yellow"], fontsize=3.8, angle=-10.0),
            ly_comic_text("?", 6.8, -0.9, P["ink"], fontsize=3.8, angle=9.0, shadow_color=P["yellow"]),
            ly_comic_text("?", 11.0, 1.1, P["yellow"], fontsize=3.8, angle=-7.0),
            ly_comic_text("HEH-HEH!", 7.2, -3.2, P["white"], fontsize=-0.8, angle=4.0),
        ],
        "fis'8\\p r8 gis'8 ais'8 r8 cis''8 dis''4\\mf",
    )

    # Panel 13: QUACK-HONK! (Penguin)
    add(
        13, "Rogues' Gallery", "QUACK-HONK!", "sky", "magenta",
        [
            ly_polygon([(2.0, -0.5), (7.2, 2.1), (6.8, -2.2)], P["orange"], shadow_offset=(0.24, -0.24)),
            ly_polygon([(9.2, 0.2), (15.2, 2.6), (14.7, -2.4)], P["magenta"], shadow_offset=(0.24, -0.24)),
            ly_comic_text("QUACK!", 2.0, 2.6, P["ink"], fontsize=0.2, angle=5.0, shadow_color=P["yellow"]),
            ly_comic_text("HONK!", 8.8, -3.2, P["yellow"], fontsize=0.4, angle=-4.0),
        ],
        "bes'8->\\f r8 aes'8-> r8 g'4->\\ff r4",
    )

    # Panel 14: PRRRR-MEOW~ (Catwoman)
    add(
        14, "Rogues' Gallery", "PRRRR-MEOW~", "purple", "magenta",
        [
            ly_ribbon((1.5, -2.1), [((5.0, -3.2), (8.8, 3.4), (16.2, 2.0))], P["yellow"], 0.46),
            ly_ribbon((1.5, -1.4), [((5.0, -2.5), (8.8, 4.1), (16.2, 2.7))], P["magenta"], 0.24),
            ly_comic_text("PRRRR-MEOW~", 2.0, 2.7, P["yellow"], fontsize=-1.2, angle=4.0),
        ],
        "d'4\\mp\\< e'8 f'8 g'8 a'8 b'8 c''8\\f",
        guide="magenta",
    )

    # Panel 15: HA-HA-HAAA! (Joker)
    joker_saw = _sine_points(1.5, 16.2, 0.8, 2.7, 4.5, steps=24)
    add(
        15, "Rogues' Gallery", "HA-HA-HAAA!", "magenta", "green",
        [
            ly_zigzag(joker_saw, P["green"], 0.38),
            ly_zigzag([(x, y - 0.45) for x, y in joker_saw], P["yellow"], 0.20),
            ly_comic_text("HA-HA-HAAA!", 2.2, -3.2, P["yellow"], fontsize=-0.5, angle=-4.0),
        ],
        "cis''16\\f d''16 dis''16 e''16 f''16 fis''16 g''16 gis''16 a''8\\ff r8 a''4\\sfz",
    )

    # Panel 16: PSST... SNAP!
    add(
        16, "Rogues' Gallery", "PSST... SNAP!", "cream", "cobalt",
        [
            ly_circle(4.6, -0.5, 2.0, P["sky"], filled=True),
            ly_circle(4.6, -0.5, 2.0, P["ink"], filled=False, thickness=0.18),
            ly_starburst(12.4, 1.1, 2.4, 1.2, spikes=9, fill_color=P["crimson"], seed=2, aspect_x=1.3),
            ly_comic_text("PSST...", 2.4, -0.8, P["cobalt"], fontsize=0.0, shadow_color=None),
            ly_comic_text("SNAP!", 9.6, 0.8, P["yellow"], fontsize=0.3, angle=6.0),
        ],
        "e'4\\pp r4 r4 e''8\\ff r8",
    )

    # Panel 17: CREEEAK...
    creak_pts = [(1.5, 2.6), (4.6, 2.1), (5.7, 3.0), (9.0, 1.9), (10.3, 2.7), (13.3, 1.3), (16.1, 1.7)]
    add(
        17, "Rogues' Gallery", "CREEEAK...", "navy", "purple",
        [
            ly_ribbon((1.5, 2.4), [((5.3, 3.2), (10.3, 0.9), (16.1, 1.9))], P["purple"], 0.45),
            ly_zigzag(creak_pts, P["orange"], 0.20),
            ly_comic_text("CREEEAK...", 2.8, -2.6, P["orange"], fontsize=0.2, angle=3.0),
        ],
        "g''4.\\p\\> fis''8 f''4. e''8\\pp",
        guide="cobalt",
    )

    # Panel 18: TRAP-DOOR! GASP!
    add(
        18, "Rogues' Gallery", "TRAP-DOOR! GASP!", "yellow", "ink",
        [
            ly_polygon([(2.0, 3.2), (8.0, 3.2), (15.2, -4.2), (9.2, -4.2)], P["ink"]),
            ly_starburst(12.6, 1.7, 2.2, 1.1, spikes=8, fill_color=P["crimson"], seed=9, aspect_x=1.3),
            ly_comic_text("TRAP-DOOR!", 1.3, 3.4, P["crimson"], fontsize=-1.0, angle=2.0),
            ly_comic_text("GASP!", 10.0, 1.4, P["yellow"], fontsize=0.2, angle=-6.0),
        ],
        "a''8\\sfz g''16 e''16 c''16 a'16 e'16 c'16 a8\\ff r8 r4",
    )

    # =========================================================================
    # SCENE 4 (Panels 19-28): THE 1966 POP-ART FISTFIGHT
    # =========================================================================
    # Panel 19: BAM!
    add(
        19, "1966 Pop-Art Fistfight", "BAM!", "yellow", "crimson",
        [
            ly_starburst(9.0, 0.0, 4.0, 2.1, spikes=11, fill_color=P["crimson"], seed=1, aspect_x=1.45),
            ly_comic_text("BAM!", 5.4, -0.6, P["yellow"], fontsize=3.0, angle=6.0),
        ],
        "c''4\\ff-> r4 r2",
    )

    # Panel 20: POW!
    add(
        20, "1966 Pop-Art Fistfight", "POW!", "cobalt", "yellow",
        [
            ly_starburst(9.0, 0.1, 4.2, 2.2, spikes=14, fill_color=P["yellow"], seed=4, aspect_x=1.45),
            ly_comic_text("POW!", 5.2, -0.5, P["crimson"], fontsize=3.0, angle=-6.0),
        ],
        "r4 g''4\\ff-> r2",
        guide="sky",
    )

    # Panel 21: BIFF! / SOCK!
    add(
        21, "1966 Pop-Art Fistfight", "BIFF! / SOCK!", "cream", "ink",
        [
            ly_polygon([(PANEL_X0, -PANEL_HALF_H), (11.8, -PANEL_HALF_H), (6.6, PANEL_HALF_H), (PANEL_X0, PANEL_HALF_H)], P["orange"]),
            ly_polygon([(11.8, -PANEL_HALF_H), (PANEL_X0 + PANEL_WIDTH, -PANEL_HALF_H), (PANEL_X0 + PANEL_WIDTH, PANEL_HALF_H), (6.6, PANEL_HALF_H)], P["cobalt"]),
            ly_starburst(5.0, 1.1, 2.6, 1.4, spikes=9, fill_color=P["yellow"], seed=5, aspect_x=1.3),
            ly_starburst(12.8, -1.1, 2.6, 1.4, spikes=9, fill_color=P["crimson"], seed=8, aspect_x=1.3),
            ly_comic_text("BIFF!", 2.8, 0.7, P["cobalt"], fontsize=1.3, angle=6.0),
            ly_comic_text("SOCK!", 10.2, -1.6, P["yellow"], fontsize=1.3, angle=-6.0),
        ],
        "d''8\\ff-> r8 r4 a'8\\ff-> r8 r4",
    )

    # Panel 22: ZLONK!
    add(
        22, "1966 Pop-Art Fistfight", "ZLONK!", "magenta", "yellow",
        [
            ly_polygon([(2.2, 4.2), (7.5, 4.2), (5.5, 0.4), (10.5, 0.4), (7.0, -4.3), (12.5, 1.5), (8.4, 1.5), (10.8, 4.2)], P["yellow"], shadow_offset=(0.30, -0.30)),
            ly_comic_text("ZLONK!", 3.8, -2.1, P["white"], fontsize=1.8, angle=8.0),
        ],
        "f''16\\ff g''16 a''16 b''16 c'''4\\sfz r2",
    )

    # Panel 23: THWACK! + BOING!
    coil = _sine_points(9.8, 16.1, -0.5, 2.6, 3.5, steps=28)
    add(
        23, "1966 Pop-Art Fistfight", "THWACK! + BOING!", "cream", "orange",
        [
            ly_starburst(4.8, 1.1, 2.5, 1.3, spikes=9, fill_color=P["crimson"], seed=6, aspect_x=1.3),
            ly_comic_text("THWACK!", 1.5, 0.8, P["yellow"], fontsize=-0.5, angle=7.0),
            ly_zigzag(coil, P["cobalt"], 0.34),
            ly_comic_text("BOING!", 9.2, 2.7, P["orange"], fontsize=0.2, angle=-5.0),
        ],
        "c'8\\ff-> r8 e'8\\mf g'8 c''8 e''8 g''4",
    )

    # Panel 24: CRUNCH!
    teeth_top = [(1.5, 3.8), (3.5, 0.6), (5.5, 3.8), (7.5, 0.6), (9.5, 3.8), (11.5, 0.6), (13.5, 3.8), (15.8, 0.6)]
    teeth_bot = [(1.5, -3.8), (3.5, -0.6), (5.5, -3.8), (7.5, -0.6), (9.5, -3.8), (11.5, -0.6), (13.5, -3.8), (15.8, -0.6)]
    add(
        24, "1966 Pop-Art Fistfight", "CRUNCH!", "orange", "ink",
        [
            ly_zigzag(teeth_top, P["ink"], 0.40),
            ly_zigzag(teeth_bot, P["yellow"], 0.40),
            ly_comic_text("CRUNCH!", 3.8, -0.5, P["crimson"], fontsize=1.4, angle=-3.0),
        ],
        "d'8->\\ff cis'8-> d'8-> dis'8-> e'4->\\fff r4",
    )

    # Panel 25: SPLAT!
    add(
        25, "1966 Pop-Art Fistfight", "SPLAT!", "green", "yellow",
        [
            ly_starburst(8.8, 0.3, 3.8, 1.8, spikes=13, fill_color=P["yellow"], seed=11, aspect_x=1.4),
            ly_circle(4.4, -3.1, 0.65, P["crimson"], filled=True),
            ly_circle(13.2, -3.4, 0.78, P["crimson"], filled=True),
            ly_comic_text("SPLAT!", 4.5, -0.3, P["magenta"], fontsize=2.0, angle=4.0),
        ],
        "a'4\\ff f'8 d'8 c'4\\sfz r4",
    )

    # Panel 26: ZAP! TZZZ!
    bolt1 = [(2.0, 3.8), (5.0, 1.1), (3.5, 0.7), (7.0, -3.0)]
    bolt2 = [(9.9, 3.8), (12.8, 0.9), (11.2, 0.5), (15.0, -3.4)]
    add(
        26, "1966 Pop-Art Fistfight", "ZAP! TZZZ!", "navy", "yellow",
        [
            ly_zigzag(bolt1, P["yellow"], 0.44),
            ly_zigzag(bolt2, P["green"], 0.44),
            ly_comic_text("ZAP!", 2.0, -2.4, P["crimson"], fontsize=1.4, angle=8.0),
            ly_comic_text("TZZZ!", 9.8, -2.4, P["yellow"], fontsize=1.3, angle=-6.0),
        ],
        "e''16\\ff d''16 e''16 f''16 g''4-> r16 c'''16 b''16 a''16 g''4->",
        guide="cobalt",
    )

    # Panel 27: WHAM! / KRAKK!
    add(
        27, "1966 Pop-Art Fistfight", "WHAM! / KRAKK!", "yellow", "crimson",
        [
            ly_starburst(5.0, 1.2, 2.8, 1.4, spikes=10, fill_color=P["crimson"], seed=12, aspect_x=1.3),
            ly_starburst(12.2, -1.0, 2.8, 1.4, spikes=11, fill_color=P["cobalt"], seed=14, aspect_x=1.3),
            ly_comic_text("WHAM!", 2.2, 0.8, P["yellow"], fontsize=0.5, angle=7.0),
            ly_comic_text("KRAKK!", 8.8, -1.5, P["white"], fontsize=0.0, angle=-6.0),
        ],
        "g''4\\fff-> r8 e'8\\fff-> c''4-> r4",
    )

    # Panel 28: KA-POWWW!! (Fight climax)
    add(
        28, "1966 Pop-Art Fistfight", "KA-POWWW!!", "crimson", "yellow",
        _speed_lines(0.0, "yellow", 7)
        + [
            ly_starburst(9.0, 0.0, 4.4, 2.3, spikes=16, fill_color=P["yellow"], seed=15, aspect_x=1.5),
            ly_starburst(9.0, 0.0, 2.9, 1.6, spikes=12, fill_color=P["orange"], seed=17, aspect_x=1.5),
            ly_comic_text("KA-POWWW!!", 2.2, -0.4, P["crimson"], fontsize=-0.5, angle=-3.0),
        ],
        "c'''4\\ffff-> c'''8-> b''8-> c'''2->\\sfz",
    )

    # =========================================================================
    # SCENE 5 (Panels 29-34): CLIFFHANGER DEATHTRAP
    # =========================================================================
    # Panel 29: SAME BAT-TIME...
    add(
        29, "Cliffhanger Deathtrap", "SAME BAT-TIME...", "navy", None,
        [
            ly_comic_text("SAME BAT-TIME...", 1.8, 1.3, P["yellow"], fontsize=-2.0, angle=0.0),
            ly_comic_text("SAME BAT-CHANNEL...", 1.3, -1.7, P["sky"], fontsize=-2.5, angle=0.0),
        ],
        "r1",
        guide="cobalt",
    )

    # Panel 30: TICK... TOCK...
    add(
        30, "Cliffhanger Deathtrap", "TICK... TOCK...", "cream", "ink",
        [
            ly_polygon([(3.5, -3.4), (4.6, -3.4), (4.6, 3.4), (3.5, 3.4)], P["cobalt"]),
            ly_polygon([(12.0, -3.4), (13.1, -3.4), (13.1, 3.4), (12.0, 3.4)], P["crimson"]),
            ly_comic_text("TICK...", 1.6, 1.7, P["cobalt"], fontsize=0.4, shadow_color=None),
            ly_comic_text("TOCK...", 9.8, -1.9, P["crimson"], fontsize=0.4, shadow_color=None),
        ],
        "e''4-.\\mp r4 e'4-.\\mp r4",
    )

    # Panel 31: ZZZZ-SAW!
    saw_pts = [(1.5 + i * 1.03, -2.3 + i * 0.38 + (1.10 if i % 2 == 0 else -1.10)) for i in range(15)]
    add(
        31, "Cliffhanger Deathtrap", "ZZZZ-SAW!", "orange", "ink",
        [
            ly_zigzag(saw_pts, P["ink"], 0.32),
            ly_comic_text("ZZZZ-SAW!", 3.2, 3.0, P["yellow"], fontsize=0.8, angle=5.0),
        ],
        "c'8\\mf cis'8 d'8 dis'8 e'8 f'8 fis'8 g'8\\f",
    )

    # Panel 32: GLUG-GLUG
    bubbles = [
        ly_circle(2.6 + i * 2.15, -3.1 + i * 1.0, 0.42 + (i % 3) * 0.28, P["green" if i % 2 == 0 else "sky"], filled=True)
        for i in range(6)
    ]
    add(
        32, "Cliffhanger Deathtrap", "GLUG-GLUG", "cobalt", "green",
        bubbles + [
            ly_comic_text("GLUG-GLUG", 3.4, -2.7, P["yellow"], fontsize=0.7, angle=3.0),
        ],
        "g'8\\mf a'8 b'8 c''8 d''8 e''8 f''8 g''8\\f",
        guide="sky",
    )

    # Panel 33: AIEEEE!
    scream_pts = _sine_points(1.5, 16.1, 2.8, 1.3, 7.0, steps=34)
    add(
        33, "Cliffhanger Deathtrap", "AIEEEE!", "magenta", "yellow",
        [
            ly_zigzag(scream_pts, P["yellow"], 0.32),
            ly_comic_text("AIEEEE!", 4.2, -2.2, P["yellow"], fontsize=1.8, angle=-4.0),
        ],
        "a''8\\ff b''8 c'''8 b''8 a''8 b''8 c'''4\\fff",
    )

    # Panel 34: BEEP-BEEP-BEEP!
    pings = [
        ly_circle(2.0 + i * 2.1, 1.8 - (i % 2) * 1.4, 0.40, P["crimson"], filled=True)
        for i in range(7)
    ]
    add(
        34, "Cliffhanger Deathtrap", "BEEP-BEEP-BEEP!", "yellow", "cobalt",
        pings + [
            ly_comic_text("BEEP-BEEP-BEEP!", 1.4, -2.7, P["cobalt"], fontsize=-1.9, angle=2.0),
        ],
        "g''8-.\\f r8 g''16-. r16 g''16-. r16 g''16-. g''16-. g''16-. g''16-. g''4\\ff",
    )

    # =========================================================================
    # SCENE 6 (Panels 35-40): ESCAPE & GRAND BAT-SPIN FINALE
    # =========================================================================
    # Panel 35: SHING! ZING! (Batarang boomerang arc)
    add(
        35, "Grand Finale", "SHING! ZING!", "sky", "cobalt",
        [
            ly_ribbon((1.7, -2.5), [((6.0, 4.2), (11.6, 4.2), (16.1, -2.5))], P["cobalt"], 0.46),
            ly_starburst(8.8, 2.2, 2.0, 0.95, spikes=8, fill_color=P["yellow"], seed=19, aspect_x=1.3),
            ly_comic_text("SHING! ZING!", 2.4, -2.3, P["crimson"], fontsize=-0.6, angle=3.0),
        ],
        "e'8\\f g'8 b'8 e''8 g''8 e''8 b'8 g'8",
    )

    # Panel 36: PFFFT-SMOKE!
    puffs = [
        ly_circle(3.8, -1.0, 2.0, P["white"], filled=True),
        ly_circle(7.8, 0.6, 2.4, P["sky"], filled=True),
        ly_circle(12.2, -0.4, 2.2, P["white"], filled=True),
        ly_circle(7.8, 0.6, 2.4, P["ink"], filled=False, thickness=0.18),
    ]
    add(
        36, "Grand Finale", "PFFFT-SMOKE!", "purple", "magenta",
        puffs + [
            ly_comic_text("PFFFT-SMOKE!", 1.6, 2.5, P["yellow"], fontsize=-1.5, angle=-3.0),
        ],
        "f'4\\mp\\> e'4 d'4 c'4\\pp",
        guide="sky",
    )

    # Panel 37: WHOOSH-UP! (Bat-rope grappling ascent)
    add(
        37, "Grand Finale", "WHOOSH-UP!", "cream", "yellow",
        [
            ly_ribbon((1.7, -4.0), [((6.0, -3.4), (9.2, 1.7), (15.9, 4.2))], P["crimson"], 0.56),
            ly_ribbon((1.9, -3.6), [((6.2, -3.0), (9.4, 2.1), (16.1, 4.6))], P["yellow"], 0.22),
            ly_comic_text("WHOOSH-UP!", 2.2, 1.4, P["cobalt"], fontsize=-0.5, angle=11.0),
        ],
        "c'16\\pp\\< d'16 e'16 f'16 g'16 a'16 b'16 c''16 d''16 e''16 f''16 g''16 a''16 b''16 c'''8\\ff",
    )

    # Panel 38: NA-NA-NA-NA! (Reprise)
    step_pts2 = [(1.3, -1.4), (4.2, -1.4), (4.2, 0.5), (7.5, 0.5), (7.5, 2.1), (11.0, 2.1), (11.0, 3.4), (16.2, 3.4)]
    add(
        38, "Grand Finale", "NA-NA-NA-NA!", "yellow", "cobalt",
        [
            ly_zigzag(step_pts2, P["cobalt"], 0.46),
            ly_zigzag([(x, y - 0.32) for x, y in step_pts2], P["crimson"], 0.22),
            ly_comic_text("NA-NA-NA-NA!", 1.6, -3.1, P["crimson"], fontsize=-1.3, angle=3.0),
        ],
        "d'8\\ff f'8 e'8 d'8 g'8 f'8 a'4\\fff",
    )

    # Panel 39: BAT-MAN!! (Monumental double burst)
    add(
        39, "Grand Finale", "BAT-MAN!!", "crimson", "yellow",
        [
            ly_starburst(9.0, 0.1, 4.3, 2.2, spikes=16, fill_color=P["yellow"], seed=21, aspect_x=1.45),
            ly_starburst(9.0, 0.1, 2.8, 1.5, spikes=12, fill_color=P["cobalt"], seed=23, aspect_x=1.45),
            ly_comic_text("BAT-MAN!!", 3.8, -0.5, P["yellow"], fontsize=0.9, angle=-4.0),
        ],
        "a'4\\fff d''4\\ffff~ d''2",
    )

    # Panel 40: HOLY FINALE! PING!
    add(
        40, "Grand Finale", "HOLY FINALE! PING!", "navy", "yellow",
        [
            ly_bat_emblem(6.8, 0.9, scale=1.35),
            ly_starburst(13.6, 2.1, 2.0, 0.95, spikes=9, fill_color=P["crimson"], seed=29, aspect_x=1.25),
            ly_comic_text("HOLY FINALE!", 1.4, -3.3, P["yellow"], fontsize=-1.2, angle=2.0),
            ly_comic_text("PING!", 11.4, 1.8, P["yellow"], fontsize=0.1, angle=-5.0),
        ],
        'd\'\'4\\fff r4 c\'\'\'4->\\ffff r4 \\bar "||"',
        guide="cobalt",
    )

    return panels


def verify_invariants(panels: list[PanelSpec]) -> dict[str, object]:
    """Verify 40-panel count, 160s duration, zero postscript, and scene/palette coverage."""
    assert len(panels) == TOTAL_PANELS, f"Expected {TOTAL_PANELS} panels, got {len(panels)}"
    scenes = {p.scene for p in panels}
    assert len(scenes) == 6, f"Expected 6 comic scenes, got {scenes}"
    all_markup = "\n".join(ly_panel_markup(p.layers, half_h=MARKUP_HALF_H) for p in panels)
    assert "\\postscript" not in all_markup
    assert "rgb-color" in all_markup
    assert "\\polygon" in all_markup
    assert "\\path" in all_markup
    return {
        "panels": len(panels),
        "duration_sec": float(TOTAL_PANELS * 4),
        "scenes": len(scenes),
    }


def main() -> None:
    panels = build_panels()
    stats = verify_invariants(panels)

    piece_root = Path(__file__).resolve().parent.parent
    meta = json.loads((piece_root / "metadata.json").read_text(encoding="utf-8"))

    staff_lines: list[str] = [
        f'\\tempo "Comico, teatrale (1 panel = 4 sec.)" 4 = {TEMPO_BPM}',
        "\\time 4/4",
    ]
    for p in panels:
        markup = ly_panel_markup(p.layers, half_h=MARKUP_HALF_H)
        tokens = p.music_bar.split(" ", 1)
        first_tok = f"{tokens[0]}^{markup}"
        rest_toks = f" {tokens[1]}" if len(tokens) > 1 else ""
        staff_lines.append(f"{first_tok}{rest_toks} | % m.{p.bar_num} ({p.title_text})")

    staff_body = "\n".join(staff_lines)
    staff_block = (
        '\\new Staff \\with {\n'
        '    instrumentName = \\markup \\right-column \\sans \\bold \\fontsize #-1 { "HIGH" "MID" "LOW" }\n'
        '    shortInstrumentName = \\markup \\right-column \\sans \\fontsize #-2 { "H" "M" "L" }\n'
        '    midiInstrument = "alto sax"\n'
        '    \\override StaffSymbol.line-count = #3\n'
        "    \\override StaffSymbol.line-positions = #'(-4 0 4)\n"
        '    \\omit StaffSymbol\n'
        '    \\omit Clef\n'
        '    \\omit TimeSignature\n'
        '    \\override BarLine.transparent = ##t\n'
        '    \\override NoteHead.transparent = ##t\n'
        '    \\override Stem.transparent = ##t\n'
        '    \\override Flag.transparent = ##t\n'
        '    \\override Beam.transparent = ##t\n'
        '    \\override Rest.transparent = ##t\n'
        '    \\override Dots.transparent = ##t\n'
        '    \\override Accidental.transparent = ##t\n'
        '    \\override LedgerLineSpanner.transparent = ##t\n'
        '    \\override DynamicText.transparent = ##t\n'
        '    \\override DynamicLineSpanner.transparent = ##t\n'
        '    \\override Hairpin.transparent = ##t\n'
        '    \\override Slur.transparent = ##t\n'
        '    \\override Script.transparent = ##t\n'
        '    \\override Tie.transparent = ##t\n'
        '    \\override TextScript.outside-staff-priority = ##f\n'
        '    \\override TextScript.Y-offset = #0\n'
        "    \\override TextScript.extra-spacing-width = #'(+inf.0 . -inf.0)\n"
        '  } {\n'
        + "\n".join(f"  {line}" for line in staff_body.splitlines())
        + "\n  }"
    )

    header = render_header(
        title=meta.get("title", "BATSODY!"),
        subtitle=meta.get("subtitle", "Full-Colour Pop-Art Graphic Score after Cathy Berberian's Stripsody & 1966 Batman"),
        composer="Sebastian Adams",
        date=meta.get("date", "2026-11-29"),
        model=(meta.get("ai") or {}).get("model", "gemini-2.5-pro"),
        instrumentation="",
        copyright_text=UNLICENSE_COPYRIGHT,
        tagline=UNLICENSE_COPYRIGHT,
    )
    extra_layout = (
        "\\context {\n"
        "      \\Score\n"
        "      proportionalNotationDuration = #(ly:make-moment 1/16)\n"
        "      \\override SpacingSpanner.uniform-stretching = ##t\n"
        "      \\override SpacingSpanner.strict-note-spacing = ##t\n"
        "      \\override SpacingSpanner.shortest-duration-space = #1.45\n"
        "      \\override MetronomeMark.padding = #6.2\n"
        "      \\omit BarNumber\n"
        "    }"
    )
    score_ly = render_score(
        staves=[staff_block],
        header=header,
        global_defs="#(set-global-staff-size 18)",
        extra_layout=extra_layout,
    )
    write_lilypond(piece_root / "score.ly", score_ly)
    print(f"Generated {piece_root / 'score.ly'} | stats={stats}")


if __name__ == "__main__":
    main()
