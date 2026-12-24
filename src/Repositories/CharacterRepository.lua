local _, ns = ...

local CharacterRepository = {}

function CharacterRepository.saveCharacter(character)
  if CraftJourneyDB == nil then
    CraftJourneyDB = { characters = {} }
  end
  CraftJourneyDB.characters[character.name] = character
end

ns.CharacterRepository = CharacterRepository
