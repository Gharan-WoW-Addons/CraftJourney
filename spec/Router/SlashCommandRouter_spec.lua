local Addon = require("spec.support.addon")

describe("SlashCommandRouter", function()
  local ns

  before_each(function()
    ns = Addon.load("src/Utils/TextUtil.lua", "src/Errors.lua", "src/Router/SlashCommandRouter.lua")

    local countSubCommand = {
      name = "count",
      run = function(args)
        return args
      end,
    }
    ns.SlashCommandRouter.register(countSubCommand)
  end)

  it("should run the subcommand typed", function()
    local expectedDispatch = "helping"
    local helpSubCommand = {
      name = "help",
      run = function()
        return expectedDispatch
      end,
    }
    ns.SlashCommandRouter.register(helpSubCommand)

    local actualDispatch = ns.SlashCommandRouter.dispatch("help")

    assert.are.equal(expectedDispatch, actualDispatch)
  end)

  it("should pass the arguments to the subcommand", function()
    local expectedArgs = "Cuir moyen"

    local actualArgs = ns.SlashCommandRouter.dispatch("count Cuir moyen")

    assert.are.equal(expectedArgs, actualArgs)
  end)

  it("should find the subcommand whatever the case typed", function()
    local expectedArgs = "Cuir moyen"

    local actualArgs = ns.SlashCommandRouter.dispatch("COUNT Cuir moyen")

    assert.are.equal(expectedArgs, actualArgs)
  end)

  it("should raise an error code when the subcommand is unknown", function()
    local expectedErrorMessage = "UNKNOWN_SUBCOMMAND"

    assert.has_error(function()
      ns.SlashCommandRouter.dispatch("dance")
    end, { code = expectedErrorMessage })
  end)

  it("should list the registered subcommands", function()
    local expectedFirstSubcommand = "count"

    local subcommandList = ns.SlashCommandRouter.list()

    local actualFirstSubcommande = subcommandList[1]

    assert.are.equal(expectedFirstSubcommand, actualFirstSubcommande.name)
  end)

  it("should list the subcommands in alphabetical order", function()
    local helpSubCommand = {
      name = "help",
      run = function()
        return "help"
      end,
    }
    local aboutSubCommand = {
      name = "about",
      run = function()
        return "about"
      end,
    }
    ns.SlashCommandRouter.register(helpSubCommand)
    ns.SlashCommandRouter.register(aboutSubCommand)
    local expectedFirstSubcommand = "about"
    local expectedSecondSubcommand = "count"
    local expectedThirdSubcommand = "help"

    local actualSubcommandList = ns.SlashCommandRouter.list()

    assert.are.equal(expectedFirstSubcommand, actualSubcommandList[1].name)
    assert.are.equal(expectedSecondSubcommand, actualSubcommandList[2].name)
    assert.are.equal(expectedThirdSubcommand, actualSubcommandList[3].name)
  end)

  it("should run help when no subcommand is typed", function()
    local expectedDispatch = "helping"
    local helpSubCommand = {
      name = "help",
      run = function()
        return expectedDispatch
      end,
    }
    ns.SlashCommandRouter.register(helpSubCommand)

    local actualDispatch = ns.SlashCommandRouter.dispatch("")

    assert.are.equal(expectedDispatch, actualDispatch)
  end)
end)
