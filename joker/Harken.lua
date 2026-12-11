SMODS.Joker {
  key = "Harken",
  rarity = 2,
  pos = { x = 5, y = 5 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,
  config = {
    extra = {
      Enraged = false,
      neededNoise = 25,
      Noise = 0,
      EnragedMult = 3,
      NonEnragedMult = 0.8,
      prevtime = 0,
      perCard = 1,
      perEnhanced = 2,
      noisePaused = true
    }
  },

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Enraged,
        card.ability.extra.Noise,
        card.ability.extra.neededNoise,
        card.ability.extra.EnragedMult,
        card.ability.extra.NonEnragedMult,
      }
    }
  end,

  update = function(self, card, dt)
    if card.ability.extra.Enraged and not card.ability.extra.noisePaused then
      card.ability.extra.Noise = math.max(card.ability.extra.Noise - ((love.timer.getTime() - card.ability.extra.prevtime)),0)
      card.ability.extra.prevtime = love.timer.getTime()
      if card.ability.extra.Noise == 0 then
        card.ability.extra.Enraged = false
      end
    elseif not card.ability.extra.Enraged then
      if card.ability.extra.Noise > card.ability.extra.neededNoise then
        card.ability.extra.prevtime = love.timer.getTime()
        card.ability.extra.Enraged = true
        local eval = function(card) return card.ability.extra.Enraged end
        juice_card_until(card, eval, true)
      end
    end
      --sendDebugMessage(#GJ_UTIL.getAllPlayingSounds(), "Gajooble")
  end,

  calculate = function(self, card, context)
    if context.cardarea == G.play and context.individual then
      card.ability.extra.Noise = card.ability.extra.Noise + 1
    elseif context.joker_main then
      sendDebugMessage(card.ability.extra.Noise, "Gajooble")

      if card.ability.extra.Enraged then
        return {
          x_mult = card.ability.extra.EnragedMult,
          card = card
        }
      else
        return {
          x_mult = card.ability.extra.NonEnragedMult,
          card = card
        }
      end
    end
  end
}
