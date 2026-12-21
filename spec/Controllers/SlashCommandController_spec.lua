local Addon = require("spec.support.addon")

describe("SlashCommandController", function()
  local printed
  local originalPrint = print

  before_each(function()
    _G.GetLocale = function()
      return "frFR"
    end

    _G.print = function(text)
      printed = text
    end

    _G.SlashCmdList = {}
  end)

  after_each(function()
    _G.GetLocale = nil
    _G.print = originalPrint
    _G.SlashCmdList = nil
  end)

  it("should show the help in French when the player types /cj", function()
    Addon.load(
      "src/Locales/enUS.lua",
      "src/Locales/frFR.lua",
      "src/Locales/Locale.lua",
      "src/Views/MessageView.lua",
      "src/Utils/TextUtil.lua",
      "src/Errors.lua",
      "src/Router/SlashCommandRouter.lua",
      "src/Controllers/HelpController.lua",
      "src/Controllers/SlashCommandController.lua"
    )
    local expectedMessage = "|cffff8000Craft Journey|r : aucune commande disponible pour l'instant."

    SlashCmdList.CRAFTJOURNEY("")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should show the help in English when the player types /cj", function()
    _G.GetLocale = function()
      return "enUS"
    end
    Addon.load(
      "src/Locales/enUS.lua",
      "src/Locales/frFR.lua",
      "src/Locales/Locale.lua",
      "src/Views/MessageView.lua",
      "src/Utils/TextUtil.lua",
      "src/Errors.lua",
      "src/Router/SlashCommandRouter.lua",
      "src/Controllers/HelpController.lua",
      "src/Controllers/SlashCommandController.lua"
    )
    local expectedMessage = "|cffff8000Craft Journey|r: no commands available yet."

    SlashCmdList.CRAFTJOURNEY("")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should show an error in French when the player types an unknown command", function()
    Addon.load(
      "src/Locales/enUS.lua",
      "src/Locales/frFR.lua",
      "src/Locales/Locale.lua",
      "src/Views/MessageView.lua",
      "src/Utils/TextUtil.lua",
      "src/Errors.lua",
      "src/Router/SlashCommandRouter.lua",
      "src/Controllers/HelpController.lua",
      "src/Controllers/SlashCommandController.lua"
    )
    local expectedMessage = "|cffff8000Craft Journey|r : commande inconnue. Tape /cj help pour la liste des commandes."

    SlashCmdList.CRAFTJOURNEY("bad subcommand")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should show an error in English when the player types an unknown command", function()
    _G.GetLocale = function()
      return "enUS"
    end
    Addon.load(
      "src/Locales/enUS.lua",
      "src/Locales/frFR.lua",
      "src/Locales/Locale.lua",
      "src/Views/MessageView.lua",
      "src/Utils/TextUtil.lua",
      "src/Errors.lua",
      "src/Router/SlashCommandRouter.lua",
      "src/Controllers/HelpController.lua",
      "src/Controllers/SlashCommandController.lua"
    )
    local expectedMessage = "|cffff8000Craft Journey|r: unknown command. Type /cj help for the list of commands."

    SlashCmdList.CRAFTJOURNEY("bad subcommand")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)
end)
