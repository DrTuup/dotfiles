-- cmd+k clears the terminal; session picker moved
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- tmux
rex.bind("`>r", "client.config.reload")
rex.bind("`>\\", "pane.split", { direction = "right" })
rex.bind("`>-", "pane.split", { direction = "down" })
rex.bind("`>`", "pane.send_key", { key = "`" })

-- iTerm2
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" })
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("delete", "pane.send_key", { key = "ctrl+d" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
