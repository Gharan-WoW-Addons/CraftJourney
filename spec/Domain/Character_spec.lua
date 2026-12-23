local Addon = require("spec.support.addon")

describe("Character", function()
  it("should create a character with his name and level", function()
    local ns = Addon.load("src/Domain/Character.lua")
    local expectedName = "Gharan Tankenmousse"
    local expectedLevel = 32

    local character = ns.Character.new(expectedName, expectedLevel)

    assert.are.equal(expectedName, character.name)
    assert.are.equal(expectedLevel, character.level)
  end)

  it("should keep the professions of the character", function()
    local ns = Addon.load("src/Domain/Character.lua")
    local expectedLevelProfession = 1
    local expectedRecipeIDs = { 978, 2548 }
    local professions = { [8] = { level = expectedLevelProfession, recipeIDs = expectedRecipeIDs } }

    local character = ns.Character.new("Gharan Tankenmousse", 32, professions)

    assert.are.equal(expectedLevelProfession, character.professions[8].level)
    assert.are.same(expectedRecipeIDs, character.professions[8].recipeIDs)
  end)
end)
