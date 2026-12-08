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

-- Kept from your earlier monitors.lua, which is saved as monitors.lua.bak.1796747118.
--
-- Two layouts, switched with `monitor-profile` (Super+R -> Monitor profile):
--   default  - external monitor landscape, left of the laptop
--   vertical - external monitor rotated 90 CCW, left of the laptop
-- Positions are auto-right, so either external panel (BenQ 1080p or HP 4K)
-- places the laptop correctly with no gap or overlap.
--
-- This repo is shared with other machines. Everything below the hostname
-- check is the laptop's (mattop) layout. Any other host gets Omarchy's stock
-- defaults until it has a section of its own.

local hostname = "mattop"
do
  local f = io.open("/etc/hostname", "r")
  if f then
    hostname = (f:read("l") or ""):gsub("%s+", "")
    f:close()
  end
end

if hostname ~= "mattop" then
  hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
  hl.env("GDK_SCALE", "2")
  return
end

hl.env("GDK_SCALE", "3")

local profile = "default"
do
  local f = io.open((os.getenv("HOME") or "") .. "/.local/state/omarchy/monitor-profile", "r")
  if f then
    local value = (f:read("l") or ""):gsub("%s+", "")
    f:close()
    if value ~= "" then
      profile = value
    end
  end
end

-- Anything not listed below: preferred mode, auto position and scale.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 3 })

-- External monitor, leftmost.
hl.monitor({
  output = "DP-1",
  mode = "preferred",
  position = "0x0",
  scale = 1.5,
  transform = profile == "vertical" and 3 or 0,
})

-- Laptop display, right of the external.
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto-right", scale = 2 })

-- Miracast virtual output, streamed to the MiraScreen dongle.
hl.monitor({ output = "HEADLESS-2", mode = "1920x1080@60", position = "auto-right", scale = 1 })
