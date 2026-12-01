local addonName, ns = ...

local function currentLocale()
  return ns.Locales[GetLocale()] or ns.Locales.enUS
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
  local L = currentLocale()
  local version = C_AddOns.GetAddOnMetadata(addonName, "Version")

  print(ns.Message.welcome(L, version))
end)

SLASH_CRAFTJOURNEY1 = "/cj"
SlashCmdList.CRAFTJOURNEY = function()
  local L = currentLocale()
  print(ns.Message.help(L))
end
