-- Scale, resolution and arrangement are set from the monitor panel in the top
-- bar, as are refresh rate and rotation, and saved for each monitor in
-- ~/.local/state/omarchy/monitors/settings. This file is for what the panel
-- doesn't cover, and it loads after Omarchy's defaults. A choice made in the
-- panel still wins for that monitor, unless the panel's choices are switched
-- off below.
--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- Ignore the monitor panel's saved choices, so this file alone sets every
-- monitor, such as to keep the same setup in your dotfiles across machines.
-- The panel's changes then last only until Hyprland reloads. With the panel
-- off, match a monitor by its description rather than the port it's in:
-- hl.monitor({ output = "desc:Dell Inc. DELL U2723QE", mode = "preferred", position = "auto", scale = 1.5 })
-- omarchy_monitor_panel_settings = false

-- Scale every monitor without a choice of its own (Omarchy picks "auto").
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })

-- GTK and XWayland scale, a whole number (Omarchy sets 2 until a scale is
-- chosen in the panel, then follows the lowest monitor scale).
-- hl.env("GDK_SCALE", "1")

-- Keep a monitor off, such as the phantom output an Apple 6K XDR can show.
-- hl.monitor({ output = "DP-3", disabled = true })

-- Run a mode the panel doesn't offer: a resolution below 1080p or of another
-- shape, a fast rate at a resolution other than the current one, or a scale
-- outside its presets.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "auto", scale = 1.5 })

-- 10-bit color.
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, bitdepth = 10 })

-- Variable refresh rate (0 = off, 1 = always, 2 = fullscreen only, 3 = fullscreen games/video).
-- hl.config({ misc = { vrr = 2 } })

-- Kept from your earlier monitors.lua, which is saved as monitors.lua.bak.1796845058.
--
-- Ported 2026-08-15 from the pre-Quattro monitors.conf, which is no longer read
-- (Quattro's Hyprland uses the Lua config provider).

local omarchy_gdk_scale = 1.75

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))

-- HDR disabled 2026-08-13: the panel advertises no PQ/HLG EOTF in its EDID (only
-- "Traditional gamma - SDR luminance range") at ~486 nits, so cm,hdr bought BT.2020
-- signalling and nothing else, while costing washed-out screenshots and untuned
-- SDR tone-mapping. bitdepth 10 is kept for gradient banding. To re-enable, add
-- cm = "hdr" to the DP-1 spec — BUT hdr-resume-fix greps the old monitors.conf
-- for the literal "cm,hdr" token, so update /usr/local/bin/hdr-resume-fix to
-- read this file first or the post-resume re-commit will never fire.
hl.monitor({ output = "DP-1", mode = "3840x2160@160", position = "0x0", scale = 1.666667, bitdepth = 10 })
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1.666667 })

-- Workspaces 1-4 on DP-1 (Acer), 5-6 on HDMI-A-1 (Samsung).
--
-- Since Omarchy 4.5 every monitor owns its own block of ten workspace ids
-- (default/hypr/monitor-workspaces.lua; blocks persisted by monitor identity in
-- ~/.local/state/omarchy/monitor-workspaces). The old global workspace_rules
-- pinning ids 1-6 fought that scheme, so they are gone: the pinning now lives
-- in bindings.lua, which sends SUPER+1..4 to the Acer's slots 1-4 and
-- SUPER+5/6 to the Samsung's slots 5-6, whatever monitor has focus.
hl.on("hyprland.start", function()
  o.workspaces.focus(1, "DP-1")()
end)
