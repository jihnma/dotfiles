#!/bin/sh
# ctrl+h/j/k/l from AeroSpace: when Rex is the focused app, move between Rex
# panes; at the edge of the Rex layout (or in any other app), move AeroSpace
# window focus instead. Needs Remote Control on in Rex Settings > General.
# Usage: rex-nav.sh left|down|up|right

dir="$1"
AEROSPACE=/opt/homebrew/bin/aerospace
REX=/opt/homebrew/bin/rex

app=$("$AEROSPACE" list-windows --focused --format '%{app-bundle-id}' 2>/dev/null)

if [ "$app" = "com.superlogical.rex" ]; then
  # Exits 0 only when a Rex pane actually took focus.
  "$REX" --autostart=false --timeout 2s do -e '
    local function revisions()
      local t = {}
      local list = rex.call("session.list")
      for _, s in ipairs(list and list.sessions or {}) do
        local v = rex.session.view{ session_id = s.session_id }
        if v then t[s.session_id] = v.revision end
      end
      return t
    end

    local app
    for _, c in ipairs(rex.call("client.list").clients or {}) do
      if c.info and c.info.kind == "app" and c.info.platform == "macos" then
        app = c.client_id
      end
    end
    if not app then rex.stop(1) end

    local before = revisions()
    local ok = rex.call("client.perform", {
      client_id = app,
      action = "pane.focus",
      args = { direction = rex.args.dir, wrap = false },
      timeout_ms = 1500,
    })
    if not ok then rex.stop(1) end

    for id, rev in pairs(revisions()) do
      if before[id] ~= rev then rex.stop(0) end
    end
    rex.stop(1)
  ' dir="$dir" >/dev/null 2>&1 && exit 0
fi

exec "$AEROSPACE" focus "$dir"
