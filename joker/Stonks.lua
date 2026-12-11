SMODS.Joker {
  key = "Stonks",
  config = {
    extra = {
      Sell_val = 8,
      min_mult = 0.75,
      max_mult = 1.5,
      Current_sell_Val = 8,
    }
  },
  rarity = 1,
  pos = { x = 9, y = 1 },
  atlas = 'jokers_atlas',
  cost = 8,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = false,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Sell_val,
        card.ability.extra.Current_sell_Val,
        card.ability.extra.min_mult,
        card.ability.extra.max_mult,
      }
    }
  end,

  add_to_deck = function(self, card, from_debuff)
    card.sell_cost = card.ability.extra.Sell_val
    card.ability.extra.Current_sell_Val = card.ability.extra.Sell_val
  end,

  calculate = function(self, card, context)
    if context.joker_main and not context.blueprint then
      card.ability.extra.Current_sell_Val = card.ability.extra.Current_sell_Val * GJ_UTIL.RandomFloat('Stonks',card.ability.extra.min_mult,card.ability.extra.max_mult)
      card.ability.extra.Current_sell_Val = GJ_UTIL.RoundVal(card.ability.extra.Current_sell_Val*100)/100
      local OldSellVal = card.sell_cost
      card.sell_cost = card.ability.extra.Current_sell_Val
      if card.ability.extra.Current_sell_Val >= OldSellVal then
        return {
          delay = 0.2,
          message = localize {
            type = 'variable',
            key = 'gajooble_a_stonk_up',
            vars = {GJ_UTIL.RoundVal((card.ability.extra.Current_sell_Val/OldSellVal)*100)-100}
          },
          colour = G.C.money,
          card = card
        }
      else
        return {
          delay = 0.2,
          message = localize {
            type = 'variable',
            key = 'gajooble_a_stonk_down',
            vars = {100-GJ_UTIL.RoundVal((card.ability.extra.Current_sell_Val/OldSellVal)*100)}
          },
          colour = G.C.money,
          card = card
        }
      end
    end
  end
}
