local Addon = require("spec.support.addon")

describe("Message", function()
  it("should display message in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Domain/Message.lua")
    local version = "0.1.0"

    local ExpectedMessage = "|cffff8000Craft Journey|r: version |cff00ccff0.1.0|r loaded."
    local ActualMessage = ns.Message.welcome(ns.Locales.enUS, version)

    assert.are.equal(ExpectedMessage, ActualMessage)
  end)

  it("should display message in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Domain/Message.lua")
    local version = "0.1.0"

    local ExpectedMessage = "|cffff8000Craft Journey|r : version |cff00ccff0.1.0|r chargée."
    local ActualMessage = ns.Message.welcome(ns.Locales.frFR, version)

    assert.are.equal(ExpectedMessage, ActualMessage)
  end)

  it("should display help in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Domain/Message.lua")

    local ExpectedMessage = "|cffff8000Craft Journey|r : aucune commande disponible pour l'instant."
    local ActualMessage = ns.Message.help(ns.Locales.frFR)

    assert.are.equal(ExpectedMessage, ActualMessage)
  end)

  it("should display help in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Domain/Message.lua")

    local ExpectedMessage = "|cffff8000Craft Journey|r: no commands available yet."
    local ActualMessage = ns.Message.help(ns.Locales.enUS)

    assert.are.equal(ExpectedMessage, ActualMessage)
  end)
end)
