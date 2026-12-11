SMODS.Joker {
  key = "omelette",
  config = {
    extra = {
      EatenChance = 80
    }
  },
  rarity = 1,
  pos = { x = 1, y = 0 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        G.GAME.probabilities.normal,
        card.ability.extra.EatenChance
      }
    }
  end,

  add_to_deck = function(self, card, from_debuff)
    G.E_MANAGER:add_event(Event({
      func = function()
        card.sell_cost = 4
        return true
      end
    }))
  end,

  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
      local eligible_jokers = {}
  
      for k, v in pairs(G.jokers.cards) do
       if v.ability.name == "Egg" and not v.ability.eternal and not v.getting_sliced then
          eligible_jokers[#eligible_jokers + 1] = v
        end
      end

      if #eligible_jokers > 0 then
        GJ_UTIL.destroy_joker(pseudorandom_element(eligible_jokers, pseudoseed("Omelette_Egg")))
        
        card.sell_cost = card.sell_cost * 2
        card.ability.extra.EatenChance = card.ability.extra.EatenChance/2

        return {
          message = localize('k_val_up'),
          colour = G.C.MONEY
          }
      end

      if pseudorandom("Omelette_Eat") < G.GAME.probabilities.normal / card.ability.extra.EatenChance then
        GJ_UTIL.destroy_joker(card)
        
      return {
        message = localize('k_eaten_ex'),
        colour = G.C.MULT,
        card = card
        }
      else
      return {
        message = localize('k_safe_ex'),
        colour = G.C.MULT,
        card = card
        }
      end
    end
  end
}
