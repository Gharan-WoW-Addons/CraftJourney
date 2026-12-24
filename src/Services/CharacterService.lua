local _, ns = ...

local CharacterService = {}

function CharacterService.recordCharacter(gameCharacter)
  local character = ns.Character.new(gameCharacter.name, gameCharacter.level, {})
  ns.CharacterRepository.saveCharacter(character)
end

ns.CharacterService = CharacterService
