SMODS.Back{
  key = "TestingDeck",
  discovered = true,
  pos = { x = 1, y = 0 },
  atlas = 'decks_atlas',



  apply = function(self, back)

    local JokersToMake = {
      --"j_gajooble_idiot",
    --  "j_gajooble_Stonks",
    --  "j_gajooble_Fog",
    --  "j_gajooble_perfect_balance",
    --  "j_gajooble_bloodmoon",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_oops",
      --"j_gajooble_jackpot",
      --"j_cavendish",
      --"j_gajooble_Devesto",
      --"j_smeared",
      --"j_gajooble_NonagonInf"

    --  "j_gajooble_yang",
    --  "j_gajooble_engineer",
    --  "j_gajooble_missingtexture",
    --  "j_gajooble_PD",
    --  "j_gajooble_hurricane",
    --  "j_gajooble_pulsar",
    --  "j_gajooble_alchemy",
    --  "j_gajooble_jackpot",
      --"j_gajooble_Bive",
      --"j_gajooble_Bive",
      --"j_gajooble_Bive",
      --"j_gajooble_Bive",
      --"j_gajooble_Bive",
    --  "j_gajooble_MultidimensionalDJ",
    --  "j_gajooble_VINCENT",
    --  "j_gajooble_glaggle",
    --  "j_gajooble_pshrimp",
    --  "j_gajooble_reactor",
    --  "j_gajooble_Renfield",
    --  "j_blueprint",
    --  "j_blueprint",
    --  "j_gajooble_engineer",
    --  "j_gajooble_engineer",
    --  "j_gajooble_engineer",
    --  "j_gajooble_engineer",
    --  "j_gajooble_gabriel",
    --  "j_gajooble_two",
    --  "j_gajooble_FiveBigBOOMS",
    --  "j_gajooble_crab",
    --  "j_gajooble_Gun",
    --"j_gajooble_TickTock",
    --"j_gajooble_trans",--"j_gajooble_trans",
    --"j_gajooble_DebugJoker",
      --"j_gajooble_57LeafClover",
      "j_gajooble_Harken",
    }

    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
      --if G.consumeables.config.card_limit > #G.consumeables.cards then
    --  for i = 0,0 do
    --      play_sound('timpani')
    --      local card = create_card("Spectral", G.consumeables, nil, nil, true, true, "c_gajooble_mockery")
    --      card:add_to_deck()
    --      G.consumeables:emplace(card)
    --      card:juice_up(0.3, 0.5)
    --  end
      --end
      return true 
    end }))
    delay(0.6)
    
    for _,joker in pairs(JokersToMake) do
      G.E_MANAGER:add_event(Event({
        func = function()
          local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, joker, nil)
          --newcard:set_edition({gajooble_Antique = true}, true)
          newcard:add_to_deck()
          G.jokers:emplace(newcard)
          newcard:start_materialize()
          G.GAME.joker_buffer = 0
          return true
        end
      }))
    end
  end,

  calculate = function(self, back, context)
    --[[if context.setting_blind then
      G.E_MANAGER:add_event(Event({
        func = function()
          local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, "j_gajooble_Devesto", nil)
          newcard:add_to_deck()
          G.jokers:emplace(newcard)
          newcard:start_materialize()
          G.GAME.joker_buffer = 0
          return true
        end
      }))
    end]]
  end,
}