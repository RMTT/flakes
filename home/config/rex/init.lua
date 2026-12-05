-- Rex configuration
-- Docs: https://www.superlogical.com/rex/docs/customize/config
-- Reload with: rex config reload

-- Windows & sessions
rex.unbind("shift+cmd+n", "client.window.new")
rex.unbind("cmd+n", "session.new")
rex.unbind("alt+cmd+n", "session.new.on_host")

rex.bind("cmd+n", "client.window.new")
rex.bind("alt+shift+cmd+n", "session.new.on_host")

-- Quick terminal
rex.bind("alt+[Backquote]", "client.quick_terminal.toggle")

-- Panes
rex.unbind("alt+cmd+enter", "pane.float")

rex.bind("shift+cmd+h", "pane.focus.left")
rex.bind("shift+cmd+j", "pane.focus.down")
rex.bind("shift+cmd+k", "pane.focus.up")
rex.bind("shift+cmd+l", "pane.focus.right")
