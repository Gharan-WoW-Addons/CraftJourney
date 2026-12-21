local _, ns = ...

SLASH_CRAFTJOURNEY1 = "/cj"
SlashCmdList.CRAFTJOURNEY = function(input)
  local ok, result = pcall(ns.SlashCommandRouter.dispatch, input)
  if not ok then
    print(ns.MessageView.error(ns.Locale.get(GetLocale()), result.code))
  else
    print(result)
  end
end
