SMODS.Joker {
  key = "Pixelated",
  rarity = 1,
  pos = { x = 1, y = 5 },
  atlas = 'jokers_atlas',
  cost = 4,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  calculate = function(self, card, context)
    if context.joker_main then
      local mult = SMODS.Scoring_Parameters["mult"]
      return {
        x_mult = (math.ceil(math.sqrt(mult.current))^2)/mult.current,
        card = card
      }
    end
  end
}