SMODS.Joker {
  key = "jackpot",
  config = {
    extra = {
      Increase = 1.05,
      Reward = 5,
      Currently = 1,
    }
  },
  rarity = 3,
  pos = { x = 6, y = 3 },
  atlas = 'jokers_atlas',
  cost = 7,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Increase,
        card.ability.extra.Reward,
        card.ability.extra.Currently,
        G.GAME.probabilities.normal
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main and context.scoring_name == "Three of a Kind" then
      local Enabled = true
      for i,scoring_card in pairs(context.scoring_hand) do
        if scoring_card:get_id() ~= 7 then
          Enabled = false
        end
      end
      if Enabled == true then
        for k, v in pairs(G.GAME.probabilities) do 
          G.GAME.probabilities[k] = v*card.ability.extra.Increase
          G.GAME.probabilities[k] = GJ_UTIL.RoundVal(G.GAME.probabilities[k]*1000)/1000
        end
        card.ability.extra.Currently = card.ability.extra.Currently * card.ability.extra.Increase
        ease_dollars(card.ability.extra.Reward)
        return {
          message = localize('gajooble_Lucky_ex'),
          colour = G.C.MONEY,
          card = card
        }
      end
    end
  end,
}
