local Addon = require("spec.support.addon")

local ns

describe("CharacterRepository", function()
  before_each(function()
    ns = Addon.load("src/Domain/Character.lua", "src/Repositories/CharacterRepository.lua")
    _G.CraftJourneyDB = nil
  end)

  after_each(function()
    _G.CraftJourneyDB = nil
  end)

  it("should save a character sheet under his name", function()
    local name = "Gharan Tankenmousse"
    local level = 33
    local expectedCharacter = ns.Character.new(name, level, {})

    ns.CharacterRepository.saveCharacter(expectedCharacter)

    assert.are.same(expectedCharacter, _G.CraftJourneyDB.characters[name])
  end)
end)
