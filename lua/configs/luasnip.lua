local ls = require "luasnip"
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets("html", {
  s({
    trig = "!",
    priority = 2000,
  }, {
    t {
      "<!DOCTYPE html>",
      '<html lang="',
    },
    i(1, "ja"),
    t {
      '">',
      "<head>",
      '  <meta charset="UTF-8">',
      '  <meta name="viewport" content="width=device-width, initial-scale=1.0">',
      "  <title>",
    },
    i(2),
    t {
      "</title>",
      "</head>",
      "<body>",
      "",
    },
    i(3),
    t {
      "",
      "</body>",
      "</html>",
    },
  }),
})
