local _, ns = ...

local L = {
  CHAT_PREFIX = "%s: %s",
  WELCOME_MESSAGE = "version %s loaded.",
  HELP_TITLE = "available commands",
  HELP_HELP = "show this help",
  ERROR_UNKNOWN_SUBCOMMAND = "unknown command. Type /cj help for the list of commands.",
}

ns.Locales = ns.Locales or {}
ns.Locales.enUS = L
