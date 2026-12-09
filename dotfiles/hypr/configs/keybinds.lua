-- ============================================================
-- Applications
-- ============================================================

hl.bind("SUPER + TAB",
    hl.dsp.exec_cmd("qs ipc -c overview call overview toggle")
)

hl.bind("SUPER + RETURN",
    hl.dsp.exec_cmd(terminal)
)

hl.bind("SUPER + Q",
    hl.dsp.window.close()
)

hl.bind("SUPER + E",
    hl.dsp.exec_cmd(fileManager)
)

hl.bind("SUPER + B",
    hl.dsp.exec_cmd(browser)
)

hl.bind("SUPER + S",
    hl.dsp.exec_cmd(menu)
)

hl.bind("SUPER + W",
    hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper")
)

hl.bind("SUPER + C",
    hl.dsp.exec_cmd("noctalia msg panel-toggle control-center system")
)

hl.bind("SUPER + R",
    hl.dsp.exec_cmd("noctalia msg panel-toggle yuuto/calculator:panel")
)

hl.bind("SUPER + SHIFT + S",
    hl.dsp.exec_cmd("noctalia msg screenshot-region")
)


-- ============================================================
-- System
-- ============================================================

hl.bind("CTRL + ALT + S",
    hl.dsp.exec_cmd("systemctl suspend")
)

hl.bind("CTRL + ALT + Q",
    hl.dsp.exec_cmd("shutdown now")
)

hl.bind("CTRL + ALT + P",
    hl.dsp.exec_cmd("noctalia msg panel-toggle session")
)

hl.bind("CTRL + ALT + L",
    hl.dsp.exec_cmd("noctalia msg session lock")
)


-- ============================================================
-- Layout / window state
-- ============================================================

hl.bind("SUPER + A",
    hl.dsp.window.fullscreen("maximized", "toggle")
)

hl.bind("SUPER + SPACE",
    hl.dsp.window.float({ action = "toggle" })
)


-- ============================================================
-- Layout-aware bindings
--
-- These let the luuke key do different things depending
-- on whether the current workspace uses dwindle or scrolling.
-- ============================================================

local function layout_bind(bind_table)
    return function()
        local workspace =
            hl.get_active_special_workspace()
            or hl.get_active_workspace()

        if not workspace then
            return
        end

        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end


-- ============================================================
-- Toggle Dwindle <-> Scrolling
-- ============================================================

hl.bind("SUPER + L", function()
    local layouts = {
        "scrolling",
        "dwindle",
    }

    local workspace =
        hl.get_active_special_workspace()
        or hl.get_active_workspace()

    if not workspace then
        return
    end

    local next_layout = "dwindle"

    for i = 1, #layouts do
        if layouts[i] == workspace.tiled_layout then
            local next_layout_idx = (i % #layouts) + 1
            next_layout = layouts[next_layout_idx]
            break
        end
    end

    if workspace.special then
        hl.workspace_rule({
            workspace = tostring(workspace.name),
            layout = next_layout
        })
    else
        hl.workspace_rule({
            workspace = tostring(workspace.id),
            layout = next_layout
        })
    end
end)

-- Toggle layout globally: Dwindle <-> Scrolling
hl.bind("SUPER + SHIFT + L", function()
    local layout = hl.get_active_workspace().tiled_layout

    if layout == "scrolling" then
        hl.config({
            general = {
                layout = "dwindle"
            }
        })
    else
        hl.config({
            general = {
                layout = "scrolling"
            }
        })
    end
end)


-- ============================================================
-- Layout-specific split operation
--
-- Dwindle:
--     toggles the current split
--
-- Scrolling:
--     promotes the current window into its own column
-- ============================================================

hl.bind("SUPER + J",
    layout_bind({
        dwindle = hl.dsp.layout("togglesplit"),
        scrolling = hl.dsp.layout("promote")
    })
)


-- ============================================================
-- Focus
-- ============================================================

hl.bind("SUPER + left",
    layout_bind({
        dwindle = hl.dsp.focus({ direction = "left" }),
        scrolling = hl.dsp.layout("focus l")
    })
)

hl.bind("SUPER + right",
    layout_bind({
        dwindle = hl.dsp.focus({ direction = "right" }),
        scrolling = hl.dsp.layout("focus r")
    })
)

hl.bind("SUPER + up",
    hl.dsp.focus({ direction = "up" })
)

hl.bind("SUPER + down",
    hl.dsp.focus({ direction = "down" })
)

hl.bind("SUPER + mouse_up",
    layout_bind({
        scrolling = hl.dsp.layout("focus l")
    })
)

hl.bind("SUPER + mouse_down",
    layout_bind({
        scrolling = hl.dsp.layout("focus r")
    })
)


-- ============================================================
-- Resize
--
-- Dwindle:
--     normal pixel-based window resizing
--
-- Scrolling:
--     resize the current column
--
-- Left / up  = narrower
-- Right/down = wider
-- ============================================================

hl.bind(
    "SUPER + SHIFT + right",
    layout_bind({
        dwindle = hl.dsp.window.resize({
            x = 100,
            y = 0,
            relative = true
        }),

        scrolling = hl.dsp.layout("colresize +0.05")
    }),
    { repeating = true }
)

hl.bind(
    "SUPER + SHIFT + left",
    layout_bind({
        dwindle = hl.dsp.window.resize({
            x = -100,
            y = 0,
            relative = true
        }),

        scrolling = hl.dsp.layout("colresize -0.05")
    }),
    { repeating = true }
)

hl.bind(
    "SUPER + SHIFT + down",
    layout_bind({
        dwindle = hl.dsp.window.resize({
            x = 0,
            y = 100,
            relative = true
        }),

        scrolling = hl.dsp.layout("colresize +0.05")
    }),
    { repeating = true }
)

hl.bind(
    "SUPER + SHIFT + up",
    layout_bind({
        dwindle = hl.dsp.window.resize({
            x = 0,
            y = -100,
            relative = true
        }),

        scrolling = hl.dsp.layout("colresize -0.05")
    }),
    { repeating = true }
)

hl.bind(
    "SUPER + slash",
    layout_bind({
        scrolling = hl.dsp.layout("colresize +conf")
    })
)


-- ============================================================
-- Swap
--
-- Dwindle:
--     swap individual windows
--
-- Scrolling:
--     swap entire columns
-- ============================================================

hl.bind(
    "SUPER + CTRL + right",
    layout_bind({
        dwindle = hl.dsp.window.swap({
            direction = "right"
        }),

        scrolling = hl.dsp.layout("swapcol r")
    })
)

hl.bind(
    "SUPER + CTRL + left",
    layout_bind({
        dwindle = hl.dsp.window.swap({
            direction = "left"
        }),

        scrolling = hl.dsp.layout("swapcol l")
    })
)

hl.bind(
    "SUPER + CTRL + up",
    layout_bind({
        dwindle = hl.dsp.window.swap({
            direction = "up"
        }),

        scrolling = hl.dsp.layout("swapcol l")
    })
)

hl.bind(
    "SUPER + CTRL + down",
    layout_bind({
        dwindle = hl.dsp.window.swap({
            direction = "down"
        }),

        scrolling = hl.dsp.layout("swapcol r")
    })
)

-- Move current window into the column on the left
hl.bind(
    "SUPER + ALT + left",
    hl.dsp.layout("consume_or_expel prev")
)

-- Move current window into the column on the right
hl.bind(
    "SUPER + ALT + right",
    hl.dsp.layout("consume_or_expel next")
)


-- ============================================================
-- Scrolling-specific navigation
-- ============================================================

-- Fit the active column into the viewport.

hl.bind(
    "SUPER + SHIFT + A",
    hl.dsp.layout("fit active")
)


-- ============================================================
-- Window switching
-- ============================================================

hl.bind("ALT + Tab",
    hl.dsp.exec_cmd("noctalia msg window-switcher")
)


-- ============================================================
-- Workspaces
-- ============================================================

for i = 1, 10 do
    local key = i % 10

    hl.bind(
        "SUPER + " .. key,
        hl.dsp.focus({ workspace = i })
    )

    hl.bind(
        "SUPER + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i })
    )
end

hl.bind("SUPER + bracketleft", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + bracketright", hl.dsp.focus({ workspace = "e+1" }))

hl.bind("SUPER + SHIFT + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + SHIFT + mouse_down", hl.dsp.focus({ workspace = "e+1" }))




-- ============================================================
-- Special workspace
-- ============================================================

hl.bind(
    "SUPER + grave",
    hl.dsp.workspace.toggle_special("magic")
)

hl.bind(
    "SUPER + SHIFT + grave",
    hl.dsp.window.move({
        workspace = "special:magic"
    })
)


local liquid_glass = false

local function toggle_liquid_glass()
    liquid_glass = not liquid_glass

    if liquid_glass then
        hl.config({
            decoration = {
                active_opacity = 0.8,
                inactive_opacity = 0.8,

                blur = {
                    enabled = true,
                },
            },
        })
    else
        hl.config({
            decoration = {
                active_opacity = 1.0,
                inactive_opacity = 1.0,

                blur = {
                    enabled = false,
                },
            },
        })
    end
end

hl.bind("SUPER + SHIFT + O", toggle_liquid_glass)

-- ============================================================
-- Mouse
-- ============================================================

hl.bind(
    "SUPER + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

hl.bind(
    "SUPER + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)


-- ============================================================
-- Media / brightness
-- ============================================================

hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("noctalia msg volume-up"),
    { repeating = true }
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("noctalia msg volume-down"),
    { repeating = true }
)

hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd("noctalia msg volume-mute"),
    { repeating = true }
)

hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd("noctalia msg brightness-up"),
    { repeating = true }
)

hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd("noctalia msg brightness-down"),
    { repeating = true }
)

hl.bind(
    "XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

hl.bind(
    "XF86AudioPause",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)


-- ============================================================
-- Lid switch
-- ============================================================

hl.bind("switch:on:Lid Switch", function()
    hl.monitor({
        output = "eDP-1",
        disabled = true,
    })
end)

hl.bind("switch:off:Lid Switch", function()
    hl.monitor({
        output = "eDP-1",
        mode = "preferred",
        position = "auto",
        scale = "1.6",
        disabled = false,
    })
end)

hl.bind("SUPER + SHIFT + M", function()
    hl.monitor({
        output = "eDP-1",
        disabled = true,
    })
end)