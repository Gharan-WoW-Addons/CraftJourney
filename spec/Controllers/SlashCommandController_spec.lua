local Addon = require("spec.support.addon")

describe("SlashCommandController", function()
  local printed
  local originalPrint = print
  local ns

  before_each(function()
    _G.GetLocale = function()
      return "frFR"
    end

    _G.print = function(text)
      printed = text
    end

    _G.SlashCmdList = {}

    ns = Addon.load(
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
  end)

  after_each(function()
    _G.GetLocale = nil
    _G.print = originalPrint
    _G.SlashCmdList = nil
  end)

  it("should show the help in French when the player types /cj", function()
    local expectedMessage = "|cffff8000Craft Journey|r : commandes disponibles\n/cj help - affiche cette aide"

    SlashCmdList.CRAFTJOURNEY("")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should show the help in English when the player types /cj", function()
    _G.GetLocale = function()
      return "enUS"
    end

    local expectedMessage = "|cffff8000Craft Journey|r: available commands\n/cj help - show this help"

    SlashCmdList.CRAFTJOURNEY("")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should show an error in French when the player types an unknown command", function()
    local expectedMessage = "|cffff8000Craft Journey|r : commande inconnue. Tape /cj help pour la liste des commandes."

    SlashCmdList.CRAFTJOURNEY("bad subcommand")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should show an error in English when the player types an unknown command", function()
    _G.GetLocale = function()
      return "enUS"
    end

    local expectedMessage = "|cffff8000Craft Journey|r: unknown command. Type /cj help for the list of commands."

    SlashCmdList.CRAFTJOURNEY("bad subcommand")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should rethrow a bug instead of hiding it", function()
    ns.SlashCommandRouter.register({
      name = "broken",
      run = function()
        error("boom", 0)
      end,
    })

    assert.has_error(function()
      SlashCmdList.CRAFTJOURNEY("broken")
    end, "boom")
  end)

  it("should list a new subcommand in the help", function()
    ns.SlashCommandRouter.register({
      name = "count",
    })
    ns.Locales.frFR.HELP_COUNT = "compte les objets"
    local expectedMessage =
      "|cffff8000Craft Journey|r : commandes disponibles\n/cj count - compte les objets\n/cj help - affiche cette aide"

    SlashCmdList.CRAFTJOURNEY("")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)
end)
