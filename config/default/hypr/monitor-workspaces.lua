-- Shadow of Omarchy's per-monitor workspaces module.
--
-- Omarchy's default gives every monitor its own block of ten workspaces
-- (laptop 1-10, next monitor 11-20, ...), the way Niri does. This override
-- restores classic Hyprland behaviour: ONE shared pool of workspaces 1-10,
-- where SUPER+1..10 always targets the single global workspace number.
--
-- How it works: bootstrap.lua puts ~/.config/?.lua BEFORE $OMARCHY_PATH/?.lua
-- on package.path, so this file shadows /usr/share/omarchy/default/hypr/
-- monitor-workspaces.lua. The default module never loads, so its per-monitor
-- reconcile hooks (hyprland.start, monitor.added, ...) are never registered.
--
-- To revert: delete this file and run `hyprctl reload`.

local SLOTS = 10
local M = { slots = SLOTS }

-- Bind actions return functions for hl.dispatch, so `hyprctl dispatch
-- 'o.workspaces.focus(3)'` runs the same thing as the key. The keybindings
-- menu replays a bind through this expression.
local function action(fn, expression)
  o.bind_expressions[fn] = expression
  return fn
end

local function literal(value)
  if value == nil then
    return "nil"
  end
  return string.format("%q", value)
end

-- Go to a workspace number directly (classic/global).
function M.focus(slot, monitor_name)
  return action(function()
    hl.dispatch(hl.dsp.focus({ workspace = tostring(slot) }))
  end, "o.workspaces.focus(" .. slot .. ")")
end

-- Move the active window to a workspace number (classic/global). Following it
-- unless `follow` is false, as the per-monitor default did.
function M.move_window(slot, follow)
  return action(function()
    local window = hl.get_active_window()
    if not window then
      return
    end

    hl.dispatch(hl.dsp.window.move({
      workspace = tostring(slot),
      follow = follow ~= false,
      window = "address:" .. window.address,
    }))
  end, "o.workspaces.move_window(" .. slot .. (follow == false and ", false" or "") .. ")")
end

-- Move the active workspace to the monitor in a direction.
function M.move_to_monitor(direction)
  return action(function()
    local target = hl.get_monitor(direction)
    if target then
      hl.dispatch(hl.dsp.workspace.move({ monitor = target.name }))
    end
  end, "o.workspaces.move_to_monitor(" .. literal(direction) .. ")")
end

-- Move the focused window to the monitor in a direction.
function M.move_window_to_monitor(direction)
  return action(function()
    local target = hl.get_monitor(direction)
    if target then
      hl.dispatch(hl.dsp.window.move({ monitor = target.name }))
    end
  end, "o.workspaces.move_window_to_monitor(" .. literal(direction) .. ")")
end

o.workspaces = M

return M
