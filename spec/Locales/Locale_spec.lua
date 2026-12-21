local Addon = require("spec.support.addon")

describe("Locale", function()
  it("should return the table of the language asked", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Locales/Locale.lua")
    local expectedTable = ns.Locales.frFR

    local actualTable = ns.Locale.get("frFR")

    assert.are.equal(expectedTable, actualTable)
  end)

  it("should fall back to English when the language is not translated", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Locales/Locale.lua")
    local expectedTable = ns.Locales.enUS

    local actualTable = ns.Locale.get("deDE")

    assert.are.equal(expectedTable, actualTable)
  end)
end)
