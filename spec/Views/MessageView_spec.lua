local Addon = require("spec.support.addon")

describe("MessageView", function()
  it("should display welcome message in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Views/MessageView.lua")
    local version = "0.1.0"

    local expectedMessage = "|cffff8000Craft Journey|r: version |cff00ccff0.1.0|r loaded."
    local actualMessage = ns.MessageView.welcome(ns.Locales.enUS, version)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display welcome message in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Views/MessageView.lua")
    local version = "0.1.0"

    local expectedMessage = "|cffff8000Craft Journey|r : version |cff00ccff0.1.0|r chargée."
    local actualMessage = ns.MessageView.welcome(ns.Locales.frFR, version)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display help in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Views/MessageView.lua")
    local subCommands = {
      { name = "help" },
    }
    local expectedMessage = "|cffff8000Craft Journey|r : commandes disponibles\n/cj help - affiche cette aide"

    local actualMessage = ns.MessageView.help(ns.Locales.frFR, subCommands)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display help in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Views/MessageView.lua")
    local subCommands = {
      { name = "help" },
    }
    local expectedMessage = "|cffff8000Craft Journey|r: available commands\n/cj help - show this help"

    local actualMessage = ns.MessageView.help(ns.Locales.enUS, subCommands)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display dev when the version is not replaced in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Views/MessageView.lua")
    local version = "@project-version@"

    local expectedMessage = "|cffff8000Craft Journey|r: version |cff00ccffdev|r loaded."
    local actualMessage = ns.MessageView.welcome(ns.Locales.enUS, version)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display dev when the version is not replaced in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Views/MessageView.lua")
    local version = "@project-version@"

    local expectedMessage = "|cffff8000Craft Journey|r : version |cff00ccffdev|r chargée."
    local actualMessage = ns.MessageView.welcome(ns.Locales.frFR, version)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display version without 'v' in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Views/MessageView.lua")
    local version = "v2.3.5"

    local expectedMessage = "|cffff8000Craft Journey|r: version |cff00ccff2.3.5|r loaded."
    local actualMessage = ns.MessageView.welcome(ns.Locales.enUS, version)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display version without 'v' in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Views/MessageView.lua")
    local version = "v2.3.5"

    local expectedMessage = "|cffff8000Craft Journey|r : version |cff00ccff2.3.5|r chargée."
    local actualMessage = ns.MessageView.welcome(ns.Locales.frFR, version)

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display the unknown command error in French", function()
    local ns = Addon.load("src/Locales/frFR.lua", "src/Views/MessageView.lua")
    local expectedMessage = "|cffff8000Craft Journey|r : commande inconnue. Tape /cj help pour la liste des commandes."

    local actualMessage = ns.MessageView.error(ns.Locales.frFR, "UNKNOWN_SUBCOMMAND")

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should display the unknown command error in English", function()
    local ns = Addon.load("src/Locales/enUS.lua", "src/Views/MessageView.lua")
    local expectedMessage = "|cffff8000Craft Journey|r: unknown command. Type /cj help for the list of commands."

    local actualMessage = ns.MessageView.error(ns.Locales.enUS, "UNKNOWN_SUBCOMMAND")

    assert.are.equal(expectedMessage, actualMessage)
  end)
end)
