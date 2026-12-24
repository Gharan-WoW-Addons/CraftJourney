local _, ns = ...

local RecipeService = {}

function RecipeService.recordRecipes(gameRecipes)
  for _, gameRecipe in ipairs(gameRecipes) do
    if gameRecipe.learned then
      local recipe = ns.Recipe.new(
        gameRecipe.id,
        gameRecipe.itemID,
        gameRecipe.quantityMin,
        gameRecipe.quantityMax,
        gameRecipe.reagents
      )
      ns.RecipeRepository.saveRecipe(recipe)
    end
  end
end

ns.RecipeService = RecipeService
