local _, ns = ...

local SlashCommandRouter = {}

local subCommands = {}

function SlashCommandRouter.register(subCommand)
  subCommands[subCommand.name] = subCommand
end

function SlashCommandRouter.dispatch(input)
  local name, args = ns.TextUtil.splitFirstWord(input)

  local subCommand = subCommands[name]
  return subCommand.run(args)
end

ns.SlashCommandRouter = SlashCommandRouter
