SMODS.Consumable {
  set = "Spectral",
  key = "sacrifice",
  pos = { x = 0, y = 0 },
  config = {
    extra = {
      JokersDestroyed = 3,
      Soul_Chance = 10,
    }
  },
  cost = 4,
  atlas = "consumeables_atlas",
  unlocked = true,
  discovered = true,

  loc_vars = function(self, info_queue, center)
    return {
      vars = {
        G.GAME.probabilities.normal,
        center.ability.extra.Soul_Chance,
        center.ability.extra.JokersDestroyed,
      }
    }
  end,

  can_use = function(self, card)
    local Count = 0
    for _,Joker in pairs(G.jokers.cards) do
      if not Joker.ability.eternal then
        Count = Count + 1
      end
    end

    return Count >= card.ability.extra.JokersDestroyed
  end,

  use = function(self, card, area, copier)
    local NormalOdds = G.GAME.probabilities.normal -- If player destroys oops all 6s then thier effect still takes place

    local _first_dissolve = nil
    local Sacrifical_List = {}
    local JokersRemaining = {}
    for _,joker in pairs(G.jokers.cards) do
      table.insert(JokersRemaining, joker)
    end

    while #Sacrifical_List <= card.ability.extra.JokersDestroyed do
      local Selected = G.jokers.cards[GJ_UTIL.RandomInt('Sacrifice_thing',1,#JokersRemaining)]
      for i,remaningJoker in pairs(JokersRemaining) do
        if remaningJoker == Selected then
         table.remove(JokersRemaining,i)  
        end
      end
      if Selected and not Selected.ability.eternal and not Sacrifical_List[Selected] then
        table.insert(Sacrifical_List, Selected)
      end
    end

    for k, v in pairs(Sacrifical_List) do
      if v ~= eligible_card and (not v.ability.eternal) then 
        v:start_dissolve(nil, _first_dissolve)
        _first_dissolve = true
      end
    end

    if pseudorandom("Sacrifical_Create_Soul") < NormalOdds/card.ability.extra.Soul_Chance then
      G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
        if G.consumeables.config.card_limit > #G.consumeables.cards then
            play_sound('timpani')
            local card = create_card("Spectral", G.consumeables, nil, nil, true, true, "c_soul")
            card:add_to_deck()
            G.consumeables:emplace(card)
            card:juice_up(0.3, 0.5)
        end
        return true end }))
      delay(0.6)
    end
  end,
}