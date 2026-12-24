local Addon = require("spec.support.addon")

local ns
local savedRecipes

describe("RecipeService", function()
  before_each(function()
    ns = Addon.load("src/Domain/Recipe.lua", "src/Services/RecipeService.lua")
    savedRecipes = {}
    ns.RecipeRepository = {
      saveRecipe = function(recipe)
        table.insert(savedRecipes, recipe)
      end,
    }
  end)
  it("should write a learned recipe in the recipe book", function()
    local id = 2548
    local itemID = 265
    local quantityMin = 1
    local quantityMax = 2
    local reagents = { { itemID = 9854, quantity = 3 } }
    local gameRecipes = {
      {
        id = id,
        learned = true,
        itemID = itemID,
        quantityMin = quantityMin,
        quantityMax = quantityMax,
        reagents = reagents,
      },
    }

    local expectedRecipe = ns.Recipe.new(id, itemID, quantityMin, quantityMax, reagents)

    ns.RecipeService.recordRecipes(gameRecipes)

    assert.are.same(expectedRecipe, savedRecipes[1])
  end)

  it("should not write an unlearned recipe in the recipe book", function()
    local id = 2548
    local itemID = 265
    local quantityMin = 1
    local quantityMax = 2
    local reagents = { { itemID = 9854, quantity = 3 } }
    local gameRecipes = {
      {
        id = id,
        learned = false,
        itemID = itemID,
        quantityMin = quantityMin,
        quantityMax = quantityMax,
        reagents = reagents,
      },
    }
    local expectedRecipe = {}

    ns.RecipeService.recordRecipes(gameRecipes)

    assert.are.same(expectedRecipe, savedRecipes)
  end)
end)
