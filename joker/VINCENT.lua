SMODS.Joker {
  key = "VINCENT",
  rarity = 1,
  config = {
    extra = {
      INFMONEYGLITCH = 999
    }
  },
  pos = { x = 5, y = 4 },
  atlas = 'jokers_atlas',
  cost = 0,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.INFMONEYGLITCH
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
        return {
          message = localize('gajooble_VINCENT_ex'),
          dollars = card.ability.extra.INFMONEYGLITCH,
        }
    end
  end
}