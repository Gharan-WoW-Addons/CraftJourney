local addonName, ns = ...

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
  local L = ns.Locale.get(GetLocale())
  local version = C_AddOns.GetAddOnMetadata(addonName, "Version")

  print(ns.MessageView.welcome(L, version))
  local firstName, surname = UnitName("player")
  local gameCharacter = { name = firstName .. " " .. surname, level = UnitLevel("player") }
  ns.CharacterService.recordCharacter(gameCharacter)
end)
