local Addon = require("spec.support.addon")

local ns
local savedCharacters

describe("CharacterService", function()
  before_each(function()
    ns = Addon.load("src/Domain/Character.lua", "src/Services/CharacterService.lua")
    savedCharacters = {}
    ns.CharacterRepository = {
      saveCharacter = function(character)
        table.insert(savedCharacters, character)
      end,
    }
  end)

  it("should create the character sheet of a new character", function()
    local name = "Gharan Tankenmousse"
    local level = 33
    local gameCharacter = {
      name = name,
      level = level,
    }
    local professions = {}
    local expectedCharacter = ns.Character.new(name, level, professions)

    ns.CharacterService.recordCharacter(gameCharacter)

    assert.are.same(expectedCharacter, savedCharacters[1])
  end)

  --   it("should create the character sheet of a new character", function()
  --     local name = "Gharan Tankenmousse"
  --     local level = 33
  --     local professionID = 8
  --     local professionLevel = 2
  --     local recipeID = 2548
  --     local gameCharacter = {
  --       name = name,
  --       level = level,
  --     }
  --     local gameProfession = {
  --       id = professionID,
  --       level = professionLevel,
  --     }
  --     local gameRecipes = {
  --       id = recipeID,
  --       learned = true,
  --       itemID = 87,
  --       quantityMin = 1,
  --       quantityMax = 1,
  --       reagents = { { itemID = 9854, quantity = 3 } },
  --     }
  --     local professions = { [professionID] = { level = professionLevel, recipeIDs = recipeID } }

  --     local expectedCharacter = ns.Character.new(name, level, professions)

  --     ns.CharacterService.recordProfession(gameCharacter, gameProfession, gameRecipes)

  --     assert.are.same(expectedCharacter, savedCharacters[1])
  --   end)
end)
