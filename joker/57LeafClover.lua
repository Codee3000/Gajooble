SMODS.Joker {
  key = "57LeafClover",
  rarity = 3,
  pos = { x = 5, y = 5 },
  atlas = 'jokers_atlas',
  cost = 6,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = false,
  soul_pos = nil,

  add_to_deck = function(self, card, from_debuff)
    G.GAME.shop.rarity_rerolls = G.GAME.shop.rarity_rerolls + 1
  end,

  remove_from_deck = function(self, card, from_debuff)
    G.GAME.shop.rarity_rerolls = G.GAME.shop.rarity_rerolls - 1
  end
}
