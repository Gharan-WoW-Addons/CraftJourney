local _, ns = ...

local SlashCommandRouter = {}

local subCommands = {}

local DEFAULT_SUBCOMMAND = "help"

function SlashCommandRouter.register(subCommand)
  subCommands[subCommand.name] = subCommand
end

function SlashCommandRouter.dispatch(input)
  local name, args = ns.TextUtil.splitFirstWord(input)
  name = string.lower(name)

  if name == "" then
    name = DEFAULT_SUBCOMMAND
  end

  local subCommand = subCommands[name]

  if subCommand == nil then
    return ns.Errors.raiseUnknownSubCommand()
  end
  return subCommand.run(args)
end

function SlashCommandRouter.list()
  local subCommandList = {}
  for _, subCommand in pairs(subCommands) do
    table.insert(subCommandList, subCommand)
  end

  table.sort(subCommandList, function(a, b)
    return a.name < b.name
  end)

  return subCommandList
end

ns.SlashCommandRouter = SlashCommandRouter
