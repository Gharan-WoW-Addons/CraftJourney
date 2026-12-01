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

  it("should prefix a message in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Domain/Message.lua")

    local ExpectedMessage = "|cffff8000Craft Journey|r : Bonjour"
    local ActualMessage = ns.Message.prefix(ns.Locales.frFR, "Bonjour")

    assert.are.equal(ExpectedMessage, ActualMessage)
  end)

  it("should prefix a message in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Domain/Message.lua")

    local ExpectedMessage = "|cffff8000Craft Journey|r: Hello"
    local ActualMessage = ns.Message.prefix(ns.Locales.enUS, "Hello")

    assert.are.equal(ExpectedMessage, ActualMessage)
  end)
end)
