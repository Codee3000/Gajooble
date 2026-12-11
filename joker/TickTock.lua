SMODS.Joker {
  key = "TickTock",
  rarity = 2,
  pos = { x = 3, y = 5 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,
  config = {
    extra = {
      StartTime = 5,
      Timer = 5,
    }
  },

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        5/(card.ability.extra.Timer/8)
      }
    }
  end,

    update = function(self, card, dt)
        --card.ability.extra.Timer = card.ability.extra.Timer + (dt / 15.4838709677)
        card.ability.extra.Timer = 5 + (love.timer.getTime() - card.ability.extra.StartTime)
        --sendDebugMessage(tostring(card.ability.extra.Timer), "Gajooble")
    end,

    calculate = function(self, card, context)
        if context.setting_blind then
            card.ability.extra.StartTime = love.timer.getTime()
            --card.ability.extra.Timer = 5 + (love.timer.getTime() - card.ability.extra.StartTimer)
        elseif context.joker_main then
            return {
          x_mult = 5/(card.ability.extra.Timer/8),
          card = card
        }
        end
    end
}
