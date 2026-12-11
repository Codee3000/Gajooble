SMODS.Joker {
  key = "VeryHungryJoker",
  rarity = 2,
  config = {
    extra = {
      MoneyMult = 3,
    }
  },
  pos = { x = 6, y = 4 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = false,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.MoneyMult
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main and #G.consumeables.cards > 0 then
      local Selected = pseudorandom_element(G.consumeables.cards, pseudoseed('NOMNOMNOMNOM'))
      local SelectedValue = Selected.sell_cost
      G.E_MANAGER:add_event(Event({
        func = function()
          play_sound('tarot1')
            card.T.r = -0.2
            card:juice_up(0.3, 0.4)
            card.states.drag.is = true
            card.children.center.pinch.x = true
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false,
              func = function()
                G.consumables:remove_card(Selected)
                Selected:remove()
                Selected = nil
              return true; end})) 
            return true
        end
      }))

      return {
        --message = localize('yummy'),
        dollars = SelectedValue * card.ability.extra.MoneyMult,
      }
    end
  end
}