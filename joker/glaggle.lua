SMODS.Joker {
  key = "glaggle",
  rarity = 2,
  config = {
    extra = {
      MaxMult = 2.5,
      MinMult = 0.5,
      Cloned = false,
      dupeChance = 3,
    }
  },
  pos = { x = 4, y = 0 },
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
        card.ability.extra.dupeChance,
        card.ability.extra.MinMult,
        card.ability.extra.MaxMult,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.setting_blind and not (context.blueprint or card.ability.extra.Cloned) then
      if pseudorandom("Giggily_Glaggle") < G.GAME.probabilities.normal / card.ability.extra.dupeChance then
        --if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
          card.ability.extra.Cloned = true
          local CardToAdd = copy_card(card, nil, nil, nil, false)
          card:add_to_deck()
          G.jokers:emplace(CardToAdd)
          return {
              message = localize('gajooble_clone_ex'),
              colour = G.C.MONEY
              }
        --end
      end
    end

    if context.joker_main then
      card.ability.extra.Cloned = false
      if pseudorandom("Giggily_Glaggle") < 1 / 2 then
        return {
          x_mult = card.ability.extra.MinMult,
          card = card
        }
      else
        return {
          x_mult = card.ability.extra.MaxMult,
          card = card
        }
      end
    end
  end
}
