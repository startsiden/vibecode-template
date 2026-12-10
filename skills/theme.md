# skills/theme.md — Colours, type and the look of the app

**When to load**: the journalist asks for other colours, a different font, "make it darker", "more personality", or
any change to how the app looks.

**The rule:** every Finansavisen app looks the same because its colours, type, spacing, radius and components all come
from the **Fa Design System** (`vendor/fa-design-system-*.tgz`, imported in `src/styles/globals.css`). Nothing is
defined per app.

- Use the design system's components and its semantic token classes (`text-primary`, `bg-brand-solid`, `text-md`).
  The `fa-design-system` skill (`.claude/skills/fa-design-system`) lists them, with a page per component.
- ❌ No hex colours, palette steps (`gray-500`), `dark:` classes, extra fonts or `@theme` blocks in the app.
- ❌ No other UI library (shadcn, MUI, DaisyUI, Headless UI…) and no hand-made copy of a component the system has.
- Dark mode is the `.dark-mode` class on `<html>`; the tokens switch on their own.

**What the journalist asks for isn't in the system?** Say so plainly ("the design system has no red theme"), build the
closest thing from what exists, and note it under OPEN QUESTIONS in `BRIEF.md` as "not in the design system: …" so the
designer can add it. Never add it in the app.

**A newer design system?** New releases reach the templates on their own. In an existing app, `/harness:build` offers
the update.
