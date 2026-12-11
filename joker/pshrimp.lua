SMODS.Joker {
  key = "pshrimp",
  config = {
    extra = {
      Mult = 0.75
    }
  },
  rarity = 2,
  pos = { x = 6, y = 0 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = { x = 5, y = 0 },

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Mult
      }
    }
  end,

  calculate = function(self, card, context)
    if not card.debuff then
      if context.repetition and context.cardarea == G.play then
          return {
            message = localize('k_again_ex'),
            repetitions = 1,
            card = card
          }
      end
    end

    if context.joker_main then
      return {
        x_mult = card.ability.extra.Mult,
        card = card
      }
    end
  end
}
