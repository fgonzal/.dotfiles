-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.
--
-- Ported 2026-08-15 from the pre-Quattro bindings.conf, which is no longer
-- read. Quattro's defaults already cover several of the old bindings at the
-- same keys (Tmux on SUPER+ALT+RETURN, WhatsApp on SUPER+SHIFT+ALT+G,
-- Google Messages on SUPER+SHIFT+CTRL+G, Grok on SUPER+SHIFT+ALT+A,
-- Browser private on SUPER+SHIFT+ALT+B, X / X Post on SUPER+SHIFT+[ALT+]X)
-- — only the deltas live here. Moved by Quattro defaults: ChatGPT is now
-- SUPER+SHIFT+A, Signal SUPER+SHIFT+G, Google Photos SUPER+SHIFT+P.

-- Pinned workspaces. Omarchy 4.5 made SUPER+N mean "slot N on the focused
-- monitor"; restore the old layout where 1-4 always live on the Acer and 5-6
-- on the Samsung, so the key alone picks the screen. Slots 7-0 keep Omarchy's
-- per-monitor behaviour. Slot numbers are what the bar shows on each monitor.
local pinned = { "DP-1", "DP-1", "DP-1", "DP-1", "HDMI-A-1", "HDMI-A-1" }

o.pinned_workspaces = {}

-- Move the focused window to a slot on a named monitor. A workspace that does
-- not exist yet is created by focusing it there first, since Hyprland would
-- otherwise create it on the focused monitor.
function o.pinned_workspaces.move_window(slot, monitor_name, follow)
  local fn = function()
    local window = hl.get_active_window()
    local monitor = hl.get_monitor(monitor_name)
    if not window or not monitor then
      return
    end

    local id = o.workspaces.workspace_id(monitor, slot)
    local existing = hl.get_workspace(id)
    if existing and existing.monitor and existing.monitor.name == monitor_name then
      hl.dispatch(hl.dsp.window.move({ workspace = tostring(id), follow = follow ~= false, window = "address:" .. window.address }))
      return
    end

    local origin = hl.get_active_workspace()
    o.workspaces.focus(slot, monitor_name)()
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(id), follow = true, window = "address:" .. window.address }))
    if follow == false and origin then
      hl.dispatch(hl.dsp.focus({ workspace = tostring(origin.id) }))
    end
  end

  o.bind_expressions[fn] = string.format("o.pinned_workspaces.move_window(%d, %q%s)", slot, monitor_name,
    follow == false and ", false" or "")
  return fn
end

for slot, monitor_name in ipairs(pinned) do
  local key = "code:" .. tostring(slot + 9)
  o.rebind("SUPER + " .. key, "Switch to workspace " .. slot, o.workspaces.focus(slot, monitor_name))
  o.rebind("SUPER + SHIFT + " .. key, "Move window to workspace " .. slot,
    o.pinned_workspaces.move_window(slot, monitor_name))
  o.rebind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. slot,
    o.pinned_workspaces.move_window(slot, monitor_name, false))
end

-- App launchers on the SUPER+SHIFT+ALT layer.
o.bind("SUPER + SHIFT + ALT + N", "Editor", { omarchy = "editor" })
o.bind("SUPER + SHIFT + ALT + T", "Activity", { tui = "btop" })
o.bind("SUPER + SHIFT + ALT + D", "Docker", { tui = "lazydocker" })
o.bind("SUPER + SHIFT + ALT + O", "Obsidian", { launch = "obsidian", focus = "^obsidian$" })
o.bind("SUPER + SHIFT + ALT + W", "Typora", o.launch("typora --enable-wayland-ime"))
o.bind("SUPER + SHIFT + ALT + SLASH", "Passwords", { omarchy = "1password" })
o.bind("SUPER + SHIFT + ALT + C", "Calendar", { webapp = "https://app.hey.com/calendar/weeks/" })
o.bind("SUPER + SHIFT + ALT + E", "Email", { webapp = "https://app.hey.com" })
o.bind("SUPER + SHIFT + ALT + Y", "YouTube", { webapp = "https://youtube.com/" })

-- Quattro puts "File manager (cwd)" here; restore the plain variant.
-- Folio is the file manager now (nautilus is not installed).
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + SHIFT + ALT + F", "File manager", o.launch("folio"))

-- Quattro puts a music TUI here; restore Spotify.
hl.unbind("SUPER + SHIFT + ALT + M")
o.bind("SUPER + SHIFT + ALT + M", "Music", { omarchy = "spotify" })

-- Screenshot on the usual key (old omarchy-cmd-screenshot is gone; Quattro's
-- omarchy-capture-screenshot freezes the screen, picks smart/region, saves to
-- ~/Pictures + clipboard, and offers editing in Tensaku via the notification
-- or SUPER+ALT+comma).
o.bind("SUPER + ALT + P", "Screenshot", "omarchy-capture-screenshot")

-- Keep the bare PRINT key quiet, as before. (SUPER+PRINT color picker and
-- SUPER+CTRL+PRINT OCR are new in Quattro and were never unbound — kept.)
hl.unbind("PRINT")
hl.unbind("ALT + PRINT")
