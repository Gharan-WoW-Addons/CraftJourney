local _, ns = ...

local Errors = {}

Errors.UNKNOWN_SUBCOMMAND = "UNKNOWN_SUBCOMMAND"

local function raise(code)
  error({ code = code })
end

function Errors.raiseUnknownSubCommand()
  raise(Errors.UNKNOWN_SUBCOMMAND)
end

ns.Errors = Errors
