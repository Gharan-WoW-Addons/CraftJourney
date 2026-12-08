local _, ns = ...

local Locale = {}

function Locale.get(language)
  return ns.Locales[language] or ns.Locales.enUS
end

ns.Locale = Locale
