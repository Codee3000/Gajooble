SMODS.Joker {
  key = "PD",
  config = {
    extra = {
      Power = 0.75,
      Reward = 5,
    }
  },
  rarity = 2,
  pos = { x = 5, y = 3 },
  atlas = 'jokers_atlas',
  cost = 6,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Power,
        card.ability.extra.Reward,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      local mult = SMODS.Scoring_Parameters["mult"]
      mult:modify(mult.current ^ card.ability.extra.Power - mult.current)
      return {
--        x_mult = 1/((context.mult)^(1-card.ability.extra.Power)),
        dollars = card.ability.extra.Reward,
        card = card
      }
    end
  end
}
