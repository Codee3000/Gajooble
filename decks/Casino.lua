SMODS.Back{
  key = "Casino",
  discovered = true,
  pos = { x = 1, y = 0 },
  atlas = 'decks_atlas',

  apply = function(self, back)
    G.E_MANAGER:add_event(Event({
      func = function()
        local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, "j_gajooble_jackpot", nil)
        newcard:add_to_deck()
        G.jokers:emplace(newcard)
        newcard:start_materialize()
        G.GAME.joker_buffer = 0
        
        for c = #G.playing_cards, 1, -1 do
          if G.playing_cards[c]:get_id() == 7 then
            G.playing_cards[c]:set_ability("m_lucky", true, true)
          end
				end
				return true
      end
    }))
  end
}