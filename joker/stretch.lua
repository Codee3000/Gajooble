SMODS.Joker {
  key = 'stretch',
  config = {
    extra = {
      x_chips = 2,
      a_chips = 25,
    }
  },
  rarity = 1,
  pos = { x = 8, y = 1 },
  atlas = 'jokers_atlas',
  cost = 4,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.x_chips,
        card.ability.extra.a_chips,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      return {
        x_chips = card.ability.extra.x_chips,
        chips = card.ability.extra.a_chips,
        card = card
      }
    end
  end
}
