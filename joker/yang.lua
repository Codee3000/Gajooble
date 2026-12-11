SMODS.Joker {
  key = "yang",
  rarity = 1,
  config = {
    extra = {
      Mult = 0.25,
      X_chips = 4
    }
  },
  pos = { x = 3, y = 1 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Mult,
        card.ability.extra.X_chips
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      for JokerPos,Joker in pairs(G.jokers.cards) do
        if Joker.ability.name == "j_gajooble_yang" then
          if G.jokers.cards[JokerPos-1] and G.jokers.cards[JokerPos-1].ability.name == "j_gajooble_yin" then
            return {
				      message = localize({
					    type = "variable",
					    key = "a_xchips",
					    vars = {card.ability.extra.X_chips},
				      }),
				      x_chips = card.ability.extra.X_chips,
			      }
          end
        end
      end
      return {
        x_chips = card.ability.extra.X_chips,
        x_mult = card.ability.extra.Mult,
        card = card
      }
    end
  end
}