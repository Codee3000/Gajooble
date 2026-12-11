SMODS.Joker {
  key = "perfect_balance",
  rarity = 2,
  pos = { x = 1, y = 1 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  calculate = function(self, card, context)
    if context.joker_main then
      if G.GAME.current_round.hands_left > 0 and G.GAME.current_round.hands_left == G.GAME.current_round.discards_left then
          return {
            x_mult = G.GAME.current_round.hands_left,
            card = card
          }
      end
    end
  end
}
--if G.GAME.current_round.hands_left == G.GAME.current_round.discards_left then
      --  return {
      --    x_mult = G.GAME.current_round.hands_left,
     --     card = card
      --  }