SMODS.Joker {
  key = "two",
  rarity = 3,
  config = {
    extra = {
      EVERYTHING = 2
    }
  },
  pos = { x = 5, y = 1 },
  atlas = 'jokers_atlas',
  cost = 2,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.EVERYTHING
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
        return {
          mult = card.ability.extra.EVERYTHING,
          chips = card.ability.extra.EVERYTHING,
          x_chips = card.ability.extra.EVERYTHING,
          x_mult = card.ability.extra.EVERYTHING,
          dollars = card.ability.extra.EVERYTHING,
          card = card
        }
    end
  end
}