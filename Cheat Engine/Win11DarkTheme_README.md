# Cheat Engine Windows 11 Dark Theme

This branch adds a Fluent-inspired dark UI layer on top of the repository's existing Lazarus/LCL UI.

## Current scope

- Adds `CEWin11Theme.pas` with a shared dark palette and recursive styling for common LCL controls.
- Synchronizes the existing `betterControls` color set with the same palette.
- Applies Windows immersive dark title-bar styling and rounded-corner preference where supported.
- Hooks the theme into the main form's `FormShow` path. The original scan, address-list, debugger, Lua and memory operations are not intentionally changed.

## Palette

| Role | Color |
| --- | --- |
| Window | `#181818` |
| Panel | `#202020` |
| Raised surface | `#292929` |
| Input | `#1B1B1B` |
| Border | `#3A3A3A` |
| Main text | `#FFFFFF` |
| Secondary text | `#A8A8A8` |
| Accent | `#60CDFF` |

## Build notes

Open `Cheat Engine/cheatengine.lpi` in Lazarus and build the Windows 64-bit configuration using the same Lazarus/FPC dependencies required by this source tree.

**Important:** the repository's current `master` project metadata identifies itself as Cheat Engine 7.5 (build 7712), not 7.6. This branch is intentionally based on the requested `master`. The patch has not been compiled in the user's local Lazarus environment, so treat it as an integration work-in-progress until a full build and UI pass are completed.

## Known limitations / next pass

The recursive LCL styling covers common controls, but owner-drawn grids, custom canvases, native popup menus, third-party editor surfaces, and independently created secondary forms may require per-form/per-control work. Windows dark title-bar attributes are best-effort and silently fall back on unsupported Windows/LCL combinations. A full UI audit should include Memory Viewer, Lua Engine, Auto Assemble, settings, pointer scan, debugger windows, dialogs, and table/address-list editors.
