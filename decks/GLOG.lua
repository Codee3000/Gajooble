SMODS.Back{
    key = "glogDeck",
    discovered = true,
    pos = { x = 2, y = 0 },
    atlas = 'decks_atlas',
    config = {joker_slot = 1},
  
    apply = function(self, back)
  
      local JokersToMake = {
        "j_gajooble_twoLeafClover",
        "j_gajooble_glaggle",
        "j_gajooble_glaggle",
      }

      for _,joker in pairs(JokersToMake) do
        G.E_MANAGER:add_event(Event({
          func = function()
            local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, joker, nil)
            newcard:add_to_deck()
            G.jokers:emplace(newcard)
            if joker == "j_gajooble_twoLeafClover" then
              newcard.ability.eternal = true
            end
            --newcard:set_edition({negative = true}, true)
            newcard:start_materialize()
            G.GAME.joker_buffer = 0
            return true
          end
        }))
      end
    end
  }