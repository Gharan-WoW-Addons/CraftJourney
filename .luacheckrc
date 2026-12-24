-- Luacheck configuration: https://luacheck.readthedocs.io/en/stable/config.html
std = "lua51"
max_line_length = 120

exclude_files = {
  "lua_modules/",
  ".luarocks/",
  ".release/",
  -- Type definitions for the language server only (no code to check).
  "spec/support/luassert_meta.lua",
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
  "UnitLevel",
  "UnitName",
}

-- WoW globals the addon writes to: the /cj slash command is registered by setting
-- SLASH_CRAFTJOURNEY1 and storing its handler in SlashCmdList.
-- CraftJourneyDB is the account-wide saved variable declared in the .toc.
globals = {
  "CraftJourneyDB",
  "SLASH_CRAFTJOURNEY1",
  "SlashCmdList",
}
