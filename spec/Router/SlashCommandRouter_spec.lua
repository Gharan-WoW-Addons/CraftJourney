local Addon = require("spec.support.addon")

describe("SlashCommandRouter", function()
  it("should run the subcommand typed", function()
    local ns = Addon.load("src/Utils/TextUtil.lua", "src/Router/SlashCommandRouter.lua")
    local expectedDispatch = "counting"
    local countSubCommand = {
      name = "count",
      run = function()
        return expectedDispatch
      end,
    }

    ns.SlashCommandRouter.register(countSubCommand)
    local actualDispatch = ns.SlashCommandRouter.dispatch("count")

    assert.are.equals(expectedDispatch, actualDispatch)
  end)
end)
