local _, ns = ...

local L = {
  CHAT_PREFIX = "%s : %s",
  WELCOME_MESSAGE = "version %s chargée.",
  HELP_MESSAGE = "aucune commande disponible pour l'instant.",
  ERROR_UNKNOWN_SUBCOMMAND = "commande inconnue. Tape /cj help pour la liste des commandes.",
}

ns.Locales = ns.Locales or {}
ns.Locales.frFR = L
