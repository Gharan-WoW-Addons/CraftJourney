local Addon = require("spec.support.addon")

describe("Errors", function()
  it("should raise the unknown subcommand error", function()
    local ns = Addon.load("src/Errors.lua")
    local expectedErrorCode = "UNKNOWN_SUBCOMMAND"

    assert.has_error(function()
      ns.Errors.raiseUnknownSubCommand()
    end, { code = expectedErrorCode })
  end)

  it("should recognize a player error", function()
    local ns = Addon.load("src/Errors.lua")

    assert.is_true(ns.Errors.isPlayerError({ code = "UNKNOWN_SUBCOMMAND" }))
  end)

  it("should not recognize a bug as a player error", function()
    local ns = Addon.load("src/Errors.lua")

    assert.is_false(ns.Errors.isPlayerError("attempt to index a nil value"))
  end)
end)
