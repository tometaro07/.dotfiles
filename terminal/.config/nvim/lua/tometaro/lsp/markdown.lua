local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local t = ls.text_node
local f = ls.function_node

--- Snippets

local snippets = {
    --- Presenterm
    --- pause
    s("pause", { t("<!-- pause -->") }),

    --- end_slide
    s("end_slide", { t("<!-- end_slide -->") }),

    --- new_line
    s("new_line", { t("<!-- new_line -->") }),

    -- new_lines
    s("new_lines", { t("<!-- new_lines: "), i(1), t(" -->") }),

    -- jump_to_middle
    s("jump_to_middle", { t("<!-- jump_to_middle -->") }),

    -- column_layout
    s("column_layout", { t("<!-- column_layout: ["), i(1), t(","), i(2), t("] -->"),
        t({ "", "<!-- column: 0 -->" })
    }),

    -- column
    s("column", { t("<!-- column: "), i(0), t(" -->") }),

    -- reset_layout
    s("reset_layout", { t("<!-- reset_layout -->") }),

    -- incremental_lists
    s("incremental_lists", { t("<!-- incremental_lists: true -->"), i(1),
        t({ "", "<!-- incremental_lists: false -->" })
    }),

}



ls.add_snippets("markdown", snippets)
