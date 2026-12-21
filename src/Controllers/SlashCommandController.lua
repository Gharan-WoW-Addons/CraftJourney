local _, ns = ...

SLASH_CRAFTJOURNEY1 = "/cj"
SlashCmdList.CRAFTJOURNEY = function(input)
  print(ns.SlashCommandRouter.dispatch(input))
end
