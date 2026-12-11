SMODS.Back{
    key = "THD",
    discovered = true,
    pos = { x = 4, y = 0 },
    atlas = 'decks_atlas',
    config = {joker_slot = -3},

    calculate = function(self, back, context)
      G.jokers.config.card_limit = #G.jokers.cards + 2
      --if context.buying_card or context.after then
      --  G.jokers.config.card_limit = #G.jokers.cards + 2
      --end
      if context.context == 'final_scoring_step' then
        context.mult = context.mult^(15/(#G.jokers.cards+10))
        update_hand_text({delay = 0.2}, {mult = context.mult, chips = context.chips})
        return context.chips, context.mult
      end
    end,
  }