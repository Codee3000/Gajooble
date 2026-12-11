SMODS.Back{
  key = "florida",
  discovered = true,
  pos = { x = 0, y = 0 },
  atlas = 'decks_atlas',


  apply = function(self, back)

    local JokersToMake = {
      "j_gajooble_hurricane",
      "j_gajooble_hurricane",
    },

    delay(0.6)
    
    for _,joker in pairs(JokersToMake) do
      G.E_MANAGER:add_event(Event({
        func = function()
          if #G.jokers.cards + G.GAME.joker_buffer - 1 < G.jokers.config.card_limit then
          local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, joker, nil)
          newcard:add_to_deck()
          newcard:set_edition({negative = true}, false)
          newcard.ability.extra.SellValue = 0
          G.jokers:emplace(newcard)
          newcard:start_materialize()
          G.GAME.joker_buffer = 0
          end
          return true
        end
      }))
    end
  end
}