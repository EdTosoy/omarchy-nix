-- Custom Real Programmers Dvorak keymap and cursor settings.
hl.config({
    input = {
        kb_file = "/home/jie/.config/omarchy-nix/real-prog-dvorak.xkb",
        kb_layout = "",
        kb_variant = "",
    },
})

-- Banana cursor.
hl.env("XCURSOR_THEME", "Banana")
hl.env("XCURSOR_SIZE", "36")
hl.env("HYPRCURSOR_SIZE", "36")
