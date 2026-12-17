# Changelog

## 0.4.0 — 2026-12-17

- Install LibreBar by dragging it into Applications from a signed, Apple-notarized disk image.
- Support Apple silicon and Intel in one download targeting macOS 13 and later.
- Add a custom app icon and a repeatable universal build script.

## 0.3.0 — 2026-12-17

- Color the menu bar reading and rounded trend badge red below target, green within it and yellow above it. Both boundaries are green.
- Cut the trend arrow out of the badge so the menu bar shows through. Hide the badge when the trend is unavailable.
- Match the arrows in History and Options to the same range and keep the stale reading warning separate.
- Test all five arrow directions, transparency, missing trends and custom range boundaries.

## 0.2.0 — 2026-11-08

- Click the menu bar reading to open a 12-hour glucose history graph.
- Highlight the target range returned by LibreLinkUp and show “Glucose In Range” for readings within its inclusive boundaries.
- Use a labeled 70–180 mg/dL default when API targets are missing or invalid; convert the range with the display units.
- Keep the history panel below the menu bar and inside the current screen, with close-button, Escape, toggle-click, and outside-click dismissal.
- Keep history in memory and show missing periods as gaps.
- Add checks for history filtering, screen placement, API targets, range boundaries, and fallback behavior.
