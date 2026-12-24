local Addon = require("spec.support.addon")

describe("LoginController", function()
  local handler
  local printed
  local originalPrint = print
  local ns
  local characterFirstName = "Gharan"
  local characterSurname = "Tankenmousse"
  local characterLevel = 33
  local recordedCharacters

  before_each(function()
    _G.GetLocale = function()
      return "frFR"
    end

    _G.C_AddOns = {
      GetAddOnMetadata = function()
        return "0.1.0"
      end,
    }

    _G.CreateFrame = function()
      return {
        RegisterEvent = function() end,
        SetScript = function(_, _, fn)
          handler = fn
        end,
      }
    end

    _G.print = function(text)
      printed = text
    end

    _G.UnitName = function()
      return characterFirstName, characterSurname
    end

    _G.UnitLevel = function()
      return characterLevel
    end

    ns = Addon.load(
      "src/Locales/enUS.lua",
      "src/Locales/frFR.lua",
      "src/Locales/Locale.lua",
      "src/Views/MessageView.lua",
      "src/Controllers/LoginController.lua"
    )

    recordedCharacters = {}
    ns.CharacterService = {
      recordCharacter = function(gameCharacter)
        table.insert(recordedCharacters, gameCharacter)
      end,
    }
  end)

  after_each(function()
    _G.GetLocale = nil
    _G.C_AddOns = nil
    _G.CreateFrame = nil
    _G.print = originalPrint
    recordedCharacters = {}
    _G.UnitName = nil
    _G.UnitLevel = nil
  end)

  it("should greet the player in French at login", function()
    local expectedMessage = "|cffff8000Craft Journey|r : version |cff00ccff0.1.0|r chargée."

    handler(nil, "PLAYER_LOGIN")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should greet the player in English when the language is not translated", function()
    _G.GetLocale = function()
      return "deDE"
    end
    local expectedMessage = "|cffff8000Craft Journey|r: version |cff00ccff0.1.0|r loaded."

    handler(nil, "PLAYER_LOGIN")
    local actualMessage = printed

    assert.are.equal(expectedMessage, actualMessage)
  end)

  it("should record the player character at login", function()
    local expectedGameCharacter = { name = "Gharan Tankenmousse", level = characterLevel }

    handler(nil, "PLAYER_LOGIN")

    assert.are.same(expectedGameCharacter, recordedCharacters[1])
  end)
end)
