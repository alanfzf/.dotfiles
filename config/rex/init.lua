local P = "ctrl+q>"

local function bind(keys, action, args)
	rex.bind(P .. keys, action, args)
end

-- Press the prefix twice to send a literal ctrl+q to the terminal
bind("ctrl+q", "pane.send_key", { key = "ctrl+q" })

-- 1. Session managment
bind("ctrl+s", "session.new")
bind("shift+s", "session.switch")
bind("shift+r", "session.rename")

-- 2. Tab managment
bind("ctrl+w", "client.tab.new")
bind("r", "client.tab.rename")
bind("w", "pane.go_to") -- choose-window, approximately

-- 2.1 Tab movement
bind("shift+h", "client.tab.previous")
bind("shift+l", "client.tab.next")
bind("shift+.", "client.tab.move.forward") -- ">" on a US layout
bind("shift+,", "client.tab.move.backward") -- "<" on a US layout
for i = 1, 9 do
	bind(i, "client.tab.goto", { index = i })
end

-- 3. Pane managment
bind("v", "pane.split", { direction = "right" })
bind("b", "pane.split", { direction = "down" })
bind("c", "pane.close")
bind("z", "pane.zoom")
bind("m", "pane.move_to_tab") -- join-pane (picker)
bind("ctrl+t", "pane.new_floating") -- Popup
bind("[", "pane.copy_mode.enter")

-- 3.1 Pane movement
bind("h", "pane.focus", { direction = "left" })
bind("j", "pane.focus", { direction = "down" })
bind("k", "pane.focus", { direction = "up" })
bind("l", "pane.focus", { direction = "right" })

-- 4. Resize mode
bind("e", "client.mode.enter", { name = "resize" })

rex.mode("resize", { exclusive = true })
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/l", "pane.resize", { direction = "right" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/b", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
