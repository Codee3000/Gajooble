SMODS.Joker {
  key = "markiplier",
  config = {
    extra = {
      PerJoker = 1,
      Mult = 0,
    }
  },
  rarity = 2,
  pos = { x = 4, y = 3 },
  atlas = 'jokers_atlas',
  cost = 6,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    if G.jokers then
      card.ability.extra.Mult = #G.jokers.cards * card.ability.extra.PerJoker
    end
    return {
      vars = {
        card.ability.extra.PerJoker,
        card.ability.extra.Mult,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      if #G.jokers.cards > 0 then
        card.ability.extra.Mult = #G.jokers.cards * card.ability.extra.PerJoker
        return {
          x_mult = card.ability.extra.Mult
        }
      end
    end
  end
}
