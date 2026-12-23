local Addon = require("spec.support.addon")

describe("Recipe", function()
  it("should create a recipe with the item it produces", function()
    local ns = Addon.load("src/Domain/Recipe.lua")
    local expectedId = 1
    local expectedItemId = 2584
    local expectedQuantityMin = 1
    local expectedQuantityMax = 20

    local recipe = ns.Recipe.new(expectedId, expectedItemId, expectedQuantityMin, expectedQuantityMax)

    assert.are.equal(expectedId, recipe.id)
    assert.are.equal(expectedItemId, recipe.itemID)
    assert.are.equal(expectedQuantityMin, recipe.quantityMin)
    assert.are.equal(expectedQuantityMax, recipe.quantityMax)
  end)

  it("should keep the reagents of the recipe", function()
    local ns = Addon.load("src/Domain/Recipe.lua")
    local expectedReagents = { { itemID = 253, quantity = 3 }, { itemID = 874, quantity = 1 } }

    local recipe = ns.Recipe.new(1, 2584, 1, 20, expectedReagents)

    assert.are.same(expectedReagents, recipe.reagents)
  end)
end)
