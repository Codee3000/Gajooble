SMODS.Joker {
  key = "1x1x1x1",
  config = {
    extra = {
      odds = 5,
    }
  },
  rarity = 2,
  pos = { x = 3, y = 3 },
  atlas = 'jokers_atlas',
  cost = 6,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = false,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        G.GAME.probabilities.normal,
        card.ability.extra.odds,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.before and context.cardarea == G.jokers then
      if pseudorandom("HakerManXDXD") < G.GAME.probabilities.normal / card.ability.extra.odds then
        G.E_MANAGER:add_event(Event({
          func = function()
              play_sound('tarot1')
              card.T.r = -0.2
              card:juice_up(0.3, 0.4)
              card.states.drag.is = true
              card.children.center.pinch.x = true
              G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false,
                  func = function()
                          G.jokers:remove_card(card)
                          card:remove()
                          card = nil
                      return true; end})) 
              return true
          end
        }))
      else
        local Editions = {{base = true},{foil = true},{holo = true},{polychrome = true},{negative = true}}
        if GJ_UTIL.config.editions_enabled then
          table.insert(Editions,1,{gajooble_Antique = true})
        end
        for i,card in pairs(G.play.cards) do
          local suit = pseudorandom_element({'S','H','D','C'}, pseudoseed('1x'))
          local rank = pseudorandom_element({'2','3','4','5','6','7','8','9','T','J','Q','K','A'}, pseudoseed('1x1x'))
          local enhancement = pseudorandom_element({'m_gold','m_steel','c_base','m_mult','m_wild','m_glass','m_stone','m_lucky','m_bonus'}, pseudoseed('1x1x1x'))
          local edition = pseudorandom_element(Editions, pseudoseed('1x1x1x1x'))
          local seal = pseudorandom_element({'Red','Blue','Purple','Gold'}, pseudoseed('1x1x1x1x1x'))
  
          card:set_base(G.P_CARDS[suit..'_'..rank])
          card:set_edition(edition, true)
          card:set_ability(G.P_CENTERS[enhancement], nil, true)
          card:set_seal(seal, true)
          G.E_MANAGER:add_event(Event({
            func = function()
                card:juice_up()
                return true
            end
          })) 
        end
        return {
          message = localize('gajooble_Hack_ex'),
          card = card
        }
      end
    end
  end
}
