local _, ns = ...

local Message = {}

local function prefix(L, text)
  local prefixTemplate = L.CHAT_PREFIX

  return string.format(prefixTemplate, "|cffff8000Craft Journey|r", text)
end

function Message.welcome(L, version)
  local template = L.WELCOME_MESSAGE
  local coloredVersion = "|cff00ccff" .. version .. "|r"
  local message = string.format(template, coloredVersion)

  return prefix(L, message)
end

function Message.help(L)
  local helpTemplate = L.HELP_MESSAGE

  return prefix(L, helpTemplate)
end

ns.Message = Message
