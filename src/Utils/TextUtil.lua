local _, ns = ...

local TextUtil = {}

local function removeSurroundingSpaces(text)
  -- Pattern "^%s*(.-)%s*$":
  --   ^      start of the text
  --   %s*    any number of spaces (possibly none)
  --   (.-)   the captured text: anything, as short as possible,
  --          so the trailing spaces are left to the next %s*
  --   %s*    any number of spaces
  --   $      end of the text
  return string.match(text, "^%s*(.-)%s*$")
end

function TextUtil.splitFirstWord(text)
  text = removeSurroundingSpaces(text)

  local firstSpace = string.find(text, " ", 1, true)

  if firstSpace == nil then
    return text
  end

  local firstWord = string.sub(text, 1, firstSpace - 1)
  local restWords = string.sub(text, firstSpace + 1)

  restWords = removeSurroundingSpaces(restWords)

  return firstWord, restWords
end

ns.TextUtil = TextUtil
