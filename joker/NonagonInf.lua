SMODS.Joker {
  key = "NonagonInf",
  rarity = 3,
  pos = { x = 0, y = 5 },
  soul_pos = nil,
  atlas = 'jokers_atlas',
  cost = 9,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = true,
  config = {
    extra = {
      RoundsLeft = 9,
      XMult = 1,
    }
  },

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.RoundsLeft,
        card.ability.extra.XMult,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
      card.ability.extra.RoundsLeft = card.ability.extra.RoundsLeft - 1
      if card.ability.extra.RoundsLeft < 1 then
        card.ability.extra.RoundsLeft = 9
        --card.ability.extra.XMult = card.ability.extra.XMult*0.75
        ease_ante(-1)
      end
    end
    if context.joker_main then
      return {
        x_mult = card.ability.extra.XMult,
        card = card
      }
    end
  end
}