SMODS.Joker {
  key = "FishBait",
  config = {
    extra = {
      odds = 100000,
      exp = 999,
      triggered = false,
      triggeredTXT = "not yet!",
    }
  },
  rarity = 2,
  pos = { x = 8, y = 4 },
  atlas = 'jokers_atlas',
  cost = 0,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        G.GAME.probabilities.normal,
        card.ability.extra.odds,
        card.ability.extra.exp,
        card.ability.extra.triggeredTXT,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      if (pseudorandom("fishbait") < G.GAME.probabilities.normal/card.ability.extra.odds) or card.ability.extra.triggered then
        card.ability.extra.triggered = true
        card.ability.extra.triggeredTXT = "HOLY SHIT ^999 MULT"
        return {
          Emult_mod = card.ability.extra.exp,
          card = self
        }
      end
    end
  end
}
