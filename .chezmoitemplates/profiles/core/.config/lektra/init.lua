-- Match the keybindings and appearance settings in the shared zathurarc.
local map = lektra.keymap.set

-- Free u and Shift+j/k without losing undo or page navigation.
map("undo", { "Ctrl+z" })
map("page_next", { "PgDown", "Space" })
map("page_prev", { "PgUp" })

map("scroll_up_half_page", { "u", "Ctrl+u" })
map("scroll_down_half_page", { "d" })
map("file_reload", { "r" })
map("rotate_clock", { "Shift+r", ">" })
map("zoom_in", { "Shift+k", "=" })
map("zoom_out", { "Shift+j", "-" })
map("invert_color", { "i" })

lektra.cmd.register("zathura_quit", function()
    lektra.quit()
end, "Quit (Zathura)")
map("zathura_quit", { "q" })

-- Zathura's toggle_page_mode switches between one and two pages per row.
-- Lektra's vertical and book layouts are the closest equivalents.
lektra.cmd.register("zathura_toggle_page_mode", function()
    local view = lektra.view.current()
    if not view then
        return
    end
    local layout = lektra.LayoutMode
    view:set_layout(view:layout() == layout.Book and layout.Vertical or layout.Book)
end, "Toggle one/two-page layout (Zathura)")
map("zathura_toggle_page_mode", { "Shift+d", "Ctrl+d" })

lektra.opt.statusbar.padding = 0
lektra.opt.selection.copy_on_select = true
