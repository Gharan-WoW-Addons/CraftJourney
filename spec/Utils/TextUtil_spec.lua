local Addon = require("spec.support.addon")

describe("TextUtil", function()
  it("should return the word when there is only one", function()
    local ns = Addon.load("src/Utils/TextUtil.lua")
    local expectedText = "help"

    local actualText = ns.TextUtil.splitFirstWord("help")

    assert.are.equals(expectedText, actualText)
  end)

  it("should split the first word from the rest", function()
    local ns = Addon.load("src/Utils/TextUtil.lua")
    local expectedFirstWord = "count"
    local expectedRestWords = "Cuir moyen"

    local actualFirstWord, actualRestWords = ns.TextUtil.splitFirstWord("count Cuir moyen")

    assert.are.equals(expectedFirstWord, actualFirstWord)
    assert.are.equals(expectedRestWords, actualRestWords)
  end)

  it("should remove the spaces around the text", function()
    local ns = Addon.load("src/Utils/TextUtil.lua")
    local expectedFirstWord = "count"
    local expectedRestWords = "Cuir moyen"

    local actualFirstWord, actualRestWords = ns.TextUtil.splitFirstWord("  count Cuir moyen  ")

    assert.are.equals(expectedFirstWord, actualFirstWord)
    assert.are.equals(expectedRestWords, actualRestWords)
  end)

  it("should ignore the extra spaces between the first word and the rest", function()
    local ns = Addon.load("src/Utils/TextUtil.lua")
    local expectedFirstWord = "count"
    local expectedRestWords = "Cuir moyen"

    local actualFirstWord, actualRestWords = ns.TextUtil.splitFirstWord("count   Cuir moyen")

    assert.are.equals(expectedFirstWord, actualFirstWord)
    assert.are.equals(expectedRestWords, actualRestWords)
  end)
end)
