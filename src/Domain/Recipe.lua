local _, ns = ...

local Recipe = {}

function Recipe.new(id, itemID, quantityMin, quantityMax, reagents)
  return {
    id = id,
    itemID = itemID,
    quantityMin = quantityMin,
    quantityMax = quantityMax,
    reagents = reagents,
  }
end

ns.Recipe = Recipe
