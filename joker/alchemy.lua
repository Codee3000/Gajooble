SMODS.Joker {
  key = "alchemy",
  rarity = 3,
  config = {
    extra = {
      Chance = 5,
    }
  },
  pos = { x = 6, y = 1 },
  atlas = 'jokers_atlas',
  cost = 8,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        G.GAME.probabilities.normal,
        card.ability.extra.Chance,
      }
    }
  end,

  calculate = function(self, card, context)
    local Chance = card.ability.extra.Chance
    if context.individual and not context.end_of_round then
      if context.cardarea == G.hand then
        local othercard = context.other_card
        if othercard.config.center == G.P_CENTERS.m_steel then
          if pseudorandom("alchemist_gold") < G.GAME.probabilities.normal / Chance then
          
            G.E_MANAGER:add_event(
              Event(
                {trigger = 'before',
                delay = 0.1,
                func = function()
                  othercard:set_ability(G.P_CENTERS['m_gold']
                  );
                  return true end 
            }))
  
            return {
              message = localize('gajooble_gold_ex'),
              colour = G.C.MONEY,
              card = card
              }
          end
        end

        if othercard.config.center ~= G.P_CENTERS.m_steel and othercard.config.center ~= G.P_CENTERS.m_gold then
          if pseudorandom("alchemist_steel") < G.GAME.probabilities.normal / Chance then
          
            G.E_MANAGER:add_event(
              Event(
                {trigger = 'before',
                delay = 0.1,
                func = function()
                  othercard:set_ability(G.P_CENTERS['m_steel']
                  );
                  return true end 
            }))
  
            return {
              message = localize('gajooble_steel_ex'),
              colour = G.C.GREY,
              card = card
              }
          end
        end
      end
    end
  end
}
