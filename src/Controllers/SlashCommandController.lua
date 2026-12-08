local _, ns = ...

SLASH_CRAFTJOURNEY1 = "/cj"
SlashCmdList.CRAFTJOURNEY = function()
  local L = ns.Locale.get(GetLocale())
  print(ns.MessageView.help(L))
end
