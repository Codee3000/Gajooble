SMODS.Joker {
  key = "engineer",
  rarity = 2,
  config = {
    extra = {
      Mult = 5
    }
  },
  pos = { x = 0, y = 0 },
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
        card.ability.extra.Mult
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main and context.blueprint then
        return {
          x_mult = card.ability.extra.Mult,
          card = self
        }
    end
  end
}
--if G.GAME.current_round.hands_left == G.GAME.current_round.discards_left then
      --  return {
      --    x_mult = G.GAME.current_round.hands_left,
     --     card = card
      --  }