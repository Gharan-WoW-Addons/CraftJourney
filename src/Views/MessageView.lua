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

function MessageView.help(L, subCommands)
  local helpTitle = L.HELP_TITLE
  local helpTemplate = helpTitle
  local subLine = "/cj %s - %s"
  for _, subCommand in ipairs(subCommands) do
    local commandName = subCommand.name
    local subcommandHelp = string.format(subLine, commandName, L["HELP_" .. string.upper(commandName)])
    helpTemplate = helpTemplate .. "\n" .. subcommandHelp
  end

  return prefix(L, helpTemplate)
end

function MessageView.error(L, code)
  local errorTemplate = L["ERROR_" .. code]

  return prefix(L, errorTemplate)
end

ns.MessageView = MessageView
