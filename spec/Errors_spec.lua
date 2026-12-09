local Addon = require("spec.support.addon")

describe("Errors", function()
  it("should raise the unknown subcommand error", function()
    local ns = Addon.load("src/Errors.lua")
    local expectedErrorCode = "UNKNOWN_SUBCOMMAND"

    assert.has_error(function()
      ns.Errors.raiseUnknownSubCommand()
    end, { code = expectedErrorCode })
  end)
end)
