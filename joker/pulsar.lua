SMODS.Joker {
  key = "pulsar",
  config = {
    extra = {
      NegitiveChance = 10,
      DestroyChance = 5
    }
  },
  rarity = 3,
  pos = { x = 2, y = 0 },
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
        G.GAME.probabilities.normal,
        card.ability.extra.NegitiveChance,
        card.ability.extra.DestroyChance
      }
    }
  end,

  calculate = function(self, card, context)
    if context.cardarea == G.play then
      local polychrome_triggered = false

      -- Go through each card in the scoring hand and check if it is a valid card
      if context.other_card == context.scoring_hand[1] then
        local v = context.scoring_hand[1]
        if not v.debuffed then
          -- If the odds succeed, set the card's edition to polychrome
          if pseudorandom('antimatter_negative') < G.GAME.probabilities.normal / card.ability.extra.NegitiveChance then
            polychrome_triggered = true
            G.E_MANAGER:add_event(Event({
              trigger = 'before',
              delay = 0.4,
              func = function()
                v:set_edition({ negative = true }, true)
                v:juice_up(0.3, 0.5)
                return true
              end
            }))
          elseif pseudorandom('antimatter_destroy') < G.GAME.probabilities.normal / card.ability.extra.DestroyChance then
            v.destroyed = true

            local destroyed_cards = {v}

            GJ_UTIL.destroy_playing_cards(destroyed_cards, card, {
            message = localize('gajooble_destroy_ex'),
            colour = G.C.MULT
            })
          end
        end
      end

      -- Display a message if a card was turned polychrome
      if polychrome_triggered then
        return {
          message = localize('gajooble_negative_ex'),
          colour = G.C.GREEN,
          card = card
        }
      end
    end
  end
}
