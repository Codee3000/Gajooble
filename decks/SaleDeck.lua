SMODS.Back{
  key = "SaleDeck",
  discovered = true,
  pos = { x = 3, y = 0 },
  atlas = 'decks_atlas',
  config = { SaleAmount = 100, Change = 10 },

  calculate = function(self, back, context)
    G.GAME.discount_percent = self.config.SaleAmount
    if context.setting_blind then
      self.config.SaleAmount = self.config.SaleAmount - self.config.Change
      G.GAME.discount_percent = self.config.SaleAmount
      G.E_MANAGER:add_event(Event({
					func = function()
						play_sound("tarot1", 1)
						attention_text({
							scale = 1.4,
							text = tostring(self.config.SaleAmount)..localize("gajooble_SASALELE_ex"),
							hold = 2,
							align = "cm",
							offset = { x = 0, y = -2.7 },
							major = G.play,
						})
						return true
					end,
				}))
    end
  end,


  apply = function(self, back)
    G.GAME.discount_percent = 100
    for k, v in pairs(G.I.CARD) do
      if v.set_cost then
        v:set_cost() 
      end
    end
  end
}