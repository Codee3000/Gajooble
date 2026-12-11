SMODS.Back{
  key = "LOADSAMONEY",
  discovered = true,
  pos = { x = 6, y = 0 },
  atlas = 'decks_atlas',

  apply = function(self, back)
    G.GAME.modifiers.EconTagBuff = true
  end,
}