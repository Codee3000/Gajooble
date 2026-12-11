SMODS.Joker {
  key = "Renfield",
  rarity = 2,
  config = {
    extra = {
      triggers = 1
    }
  },
  pos = { x = 6, y = 4 },
  atlas = 'jokers_atlas',
  cost = 2,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.triggers
      }
    }
  end,

  calculate = function(self, card, context)
    if context.repetition and context.scoring_hand and context.other_card == context.scoring_hand[#context.scoring_hand] then
      local Uncommons = 0
      for _,joker in pairs(G.jokers.cards) do
        if joker.config.center.rarity == 2 then
          Uncommons = Uncommons + card.ability.extra.triggers
        end
      end

      return {
        message = localize('k_again_ex'),
        repetitions = Uncommons,
        card = card
      }
    end
  end
}