SMODS.Back{
  key = "negativeDeck",
  discovered = true,
  pos = { x = 1, y = 0 },
  atlas = 'decks_atlas',


  calculate = function(self, back, context)
    G.GAME.discount_percent = -200
    for k, v in pairs(G.I.CARD) do
      if v.set_cost then
        v:set_cost() 
      end
    end
    if context.end_of_round then
      if #G.jokers.cards > 0 then
        G.jokers.cards[GJ_UTIL.RandomInt('RandomSeedNegativeThingPlease',1,#G.jokers.cards)]:set_edition({negative = true}, true)
      end
    end
  end,


  apply = function(self, back)
    G.GAME.discount_percent = -200
    for k, v in pairs(G.I.CARD) do
      if v.set_cost then
        v:set_cost() 
      end
    end
  end
}