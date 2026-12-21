local _, ns = ...

local function handleError(result)
  if ns.Errors.isPlayerError(result) then
    print(ns.MessageView.error(ns.Locale.get(GetLocale()), result.code))
  else
    error(result, 0)
  end
end

SLASH_CRAFTJOURNEY1 = "/cj"
SlashCmdList.CRAFTJOURNEY = function(input)
  local ok, result = pcall(ns.SlashCommandRouter.dispatch, input)
  if not ok then
    handleError(result)
  else
    print(result)
  end
end
