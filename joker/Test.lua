SMODS.Joker {
  key = "Test",
  config = {
    extra = {
    }
  },
  rarity = 1,
  pos = { x = 0, y = 6 },
  atlas = 'jokers_atlas',
  cost = 4,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = false,
  soul_pos = nil,

  add_to_deck = function(self, card, from_debuff)
    card.sell_cost = 10000000
  end,
}
