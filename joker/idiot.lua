SMODS.Joker {
  key = "idiot",
  config = {
    extra = {
      StartingMult = 2.5,
      SellValue = 8
    }
  },
  rarity = 1,
  pos = { x = 4, y = 4 },
  atlas = 'jokers_atlas',
  cost = 0,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)

    if not card.ability.extra.TimesDuped then
      card.ability.extra.TimesDuped = 1
    end

    local CurrentMult = (2/(2^card.ability.extra.TimesDuped))*card.ability.extra.StartingMult
    return {
      vars = {
        card.ability.extra.TimesDuped,
        CurrentMult,
        card.ability.extra.StartingMult,
        card.ability.extra.SellValue
      }
    }
  end,

  add_to_deck = function(self, card, from_debuff)
    if not card.ability.extra.TimesDuped then
      card.ability.extra.TimesDuped = 1
    end
    local CurrentSellVal = (2/(2^card.ability.extra.TimesDuped))*card.ability.extra.SellValue
    G.E_MANAGER:add_event(Event({
      func = function()
        card.sell_cost = CurrentSellVal
        return true
      end
    }))
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      local CurrentMult = (2/(2^card.ability.extra.TimesDuped))*card.ability.extra.StartingMult

      if CurrentMult ~= 1 then
        return {
          x_mult = CurrentMult,
          card = card
        }
      end
    end

    if context.selling_self and not context.blueprint then
      play_sound('gajooble_YAAI')
      for i = 1,2 do
        if #G.jokers.cards + G.GAME.joker_buffer - i + 1 < G.jokers.config.card_limit then
          G.E_MANAGER:add_event(Event({
            func = function()
              if #G.jokers.cards + G.GAME.joker_buffer - 1 < G.jokers.config.card_limit then
              local newcard = create_card('Joker', G.jokers, nil, 0, nil, nil, 'j_gajooble_idiot', nil)
              newcard.ability.extra.TimesDuped = card.ability.extra.TimesDuped+1
              newcard:add_to_deck()
              G.jokers:emplace(newcard)
              newcard:start_materialize()
              G.GAME.joker_buffer = 0
              end
              return true
            end
          }))
        end
      end
    end
  end
}

