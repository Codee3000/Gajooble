SMODS.Joker {
  key = "DebugJoker",
  rarity = 1,
  pos = { x = 9, y = 8 },
  atlas = 'jokers_atlas',
  cost = 0,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  config = {
    extra = {
      PrevContexts = {}
    }
  },

  calculate = function(self, card, context)
    if card.ability.extra.PrevContexts == context then
        return {}
    end
    sendDebugMessage("============= Contexts =============", "Gajooble")
    for c, v in pairs(context) do
        if v == true then
            sendDebugMessage(tostring(c), "Gajooble")
        end
    end
    card.ability.extra.PrevContexts = context
  end
}
