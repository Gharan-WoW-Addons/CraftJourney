local _, ns = ...

local MessageView = {}

local function prefix(L, text)
  local prefixTemplate = L.CHAT_PREFIX

  return string.format(prefixTemplate, "|cffff8000Craft Journey|r", text)
end

local function displayedVersion(version)
  if string.find(version, "project-version", 1, true) then
    return "dev"
  end

  if string.lower(string.sub(version, 1, 1)) == "v" then
    return string.sub(version, 2)
  end

  return version
end

function MessageView.welcome(L, version)
  local template = L.WELCOME_MESSAGE
  version = displayedVersion(version)
  local coloredVersion = "|cff00ccff" .. version .. "|r"
  local message = string.format(template, coloredVersion)

  return prefix(L, message)
end

function MessageView.help(L)
  local helpTemplate = L.HELP_MESSAGE

  return prefix(L, helpTemplate)
end

function MessageView.error(L, code)
  local errorTemplate = L["ERROR_" .. code]

  return prefix(L, errorTemplate)
end

ns.MessageView = MessageView
