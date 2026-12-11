SMODS.Back{
  key = "ShowTime",
  discovered = true,
  pos = { x = 1, y = 0 },
  atlas = 'decks_atlas',



  apply = function(self, back)

    local JokersToMake = {
      "j_cavendish",
      "j_gajooble_Devesto",
    }

    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
      return true 
    end }))
    delay(0.6)
    
    for _,joker in pairs(JokersToMake) do
      G.E_MANAGER:add_event(Event({
        func = function()
          local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, joker, nil)
          newcard:add_to_deck()
          G.jokers:emplace(newcard)
          newcard:start_materialize()
          G.GAME.joker_buffer = 0
          return true
        end
      }))
    end
  end,
}