local _, ns = ...

ns.SlashCommandRouter.register({
  name = "help",
  run = function()
    local L = ns.Locale.get(GetLocale())
    return ns.MessageView.help(L)
  end,
})
