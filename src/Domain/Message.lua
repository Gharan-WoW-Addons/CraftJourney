local _, ns = ...

local Message = {}

function Message.welcome(L, version)
  local template = L.WELCOME_MESSAGE
  local coloredVersion = "|cff00ccff" .. version .. "|r"
  local message = string.format(template, coloredVersion)

  return Message.prefix(L, message)
end

function Message.prefix(L, text)
  local prefixTemplate = L.CHAT_PREFIX

  return string.format(prefixTemplate, "|cffff8000Craft Journey|r", text)
end

ns.Message = Message
