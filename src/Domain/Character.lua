local _, ns = ...

local Character = {}

function Character.new(name, level, professions)
  return {
    name = name,
    level = level,
    professions = professions,
  }
end

ns.Character = Character
