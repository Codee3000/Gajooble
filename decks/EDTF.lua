SMODS.Back{
  key = "EDTF",
  discovered = true,
  pos = { x = 5, y = 0 },
  atlas = 'decks_atlas',

  calculate = function(self, back, context)
    if context.first_hand_drawn then
      G.E_MANAGER:add_event(Event({
        func = function()
          play_sound('gajooble_EDTFsound',1,1)
          for i,cardToCopy in pairs(G.playing_cards) do
            if not GJ_UTIL.findItem(G.hand.cards,cardToCopy) then
              copy_card(G.hand.cards[GJ_UTIL.RandomInt("Seed.",1,#G.hand.cards)],cardToCopy)
            end
          end
          return true
        end
      })) 
    end
  end
}