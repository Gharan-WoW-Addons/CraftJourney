-- Luacheck configuration: https://luacheck.readthedocs.io/en/stable/config.html
std = "lua51"
max_line_length = 120

exclude_files = {
  "lua_modules/",
  ".luarocks/",
  ".release/",
}

-- Tests run with busted: allow its globals (describe, it, assert...) in specs only.
files["spec/"] = {
  std = "+busted",
}

-- WoW API globals used by the addon (read only).
read_globals = {
  "C_AddOns",
  "CreateFrame",
  "GetLocale",
}

-- WoW globals the addon writes to: the /cj slash command is registered by setting
-- SLASH_CRAFTJOURNEY1 and storing its handler in SlashCmdList.
globals = {
  "SLASH_CRAFTJOURNEY1",
  "SlashCmdList",
}
