SMODS.Joker {
  key = "twoLeafClover",
  config = {
    extra = {
    }
  },
  rarity = 1,
  pos = { x = 2, y = 3 },
  atlas = 'jokers_atlas',
  cost = 4,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = true,
  soul_pos = nil,

  add_to_deck = function(self, card, from_debuff)
    for k, v in pairs(G.GAME.probabilities) do 
      G.GAME.probabilities[k] = v/2
    end
  end,

  remove_from_deck = function(self, card, from_debuff)
    for k, v in pairs(G.GAME.probabilities) do 
      G.GAME.probabilities[k] = v*2
    end
  end
}
