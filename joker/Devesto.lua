function CheckForLMS()
  if #G.jokers.cards == 2 and G.jokers.cards[1].ability.name == "Devesto" and G.jokers.cards[2] and (G.jokers.cards[2].ability.name == 'Cavendish' or  G.jokers.cards[2].ability.name == 'Gros Michel') then
    return true
  elseif  #G.jokers.cards == 2 and G.jokers.cards[2] and G.jokers.cards[2].ability.name == "Devesto" and (G.jokers.cards[1].ability.name == 'Cavendish' or  G.jokers.cards[1].ability.name == 'Gros Michel') then
    return true
  end
  return false
end

SMODS.Joker {
  key = "Devesto",
  name = "Devesto",
  rarity = 2,
  pos = { x = 9, y = 4 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,
  config = {
    extra = {
      LMStriggered = false,
      LMSend = false,
      SavedJokerSlots = 5,
      StartTime = 0,
      ShowtimeMult = 1.25,
    }
  },

  update = function(self, card, dt)
    if card.ability.extra.LMStriggered and not card.ability.extra.LMSend then
      if love.timer.getTime() - card.ability.extra.StartTime > 93 or #G.jokers.cards ~= 2 then
        G.jokers.config.card_limit = G.jokers.config.card_limit + card.ability.extra.SavedJokerSlots - 2
        card.ability.extra.LMSend = true
        if #G.jokers.cards == 1 then
          G.jokers.cards[1]:set_eternal(false)
          G.jokers.cards[1]:set_edition({base = true}, true)
        elseif G.jokers.cards[1].ability.name == "Devesto" then
          G.jokers.cards[2]:start_dissolve()
          G.jokers.cards[1]:set_eternal(false)
          G.jokers.cards[1]:set_edition({base = true}, true)
        else
          G.jokers.cards[2]:set_eternal(false)
          G.jokers.cards[2]:set_edition({base = true}, true)
          G.jokers.cards[1]:start_dissolve()
        end
      end
    end
	end,

  calculate = function(self, card, context)
    if CheckForLMS() and not card.ability.extra.LMStriggered then
      card.ability.extra.StartTime = love.timer.getTime()
      play_sound('gajooble_SHOWTIME')
      attention_text({
        scale = 1.4,
        text = localize("gajooble_ShowTime_ex"),
        hold = 50,
        align = "cm",
        offset = { x = 0, y = -2.7 },
        major = G.play,
      })
      card.ability.extra.LMStriggered = true
      card.ability.extra.SavedJokerSlots = G.jokers.config.card_limit
      G.jokers.config.card_limit = 2
      for _,joker in ipairs(G.jokers.cards) do
        joker:set_edition("e_gajooble_ShowTime", true)
        joker:set_eternal(true)
        joker.ability.eternal = true
      end
    end

    if context.repetition and 
    (not context.other_card.debuff) and
    (context.other_card:is_suit('Hearts') or
    context.other_card:is_suit('Spades')) then

      if GJ_UTIL.RandomInt("DEVESTOOOOOO",1,1000) == 1 then
        return {
          message = localize('gajooble_petition_ex'),
          repetitions = 1,
          card = card
        }
      end

      if card.ability.extra.LMStriggered and not card.ability.extra.LMSend then
        return {
          message = localize('k_again_ex'),
          repetitions = 2,
          card = card
        }   
      end
      return {
        message = localize('k_again_ex'),
        repetitions = 1,
        card = card
      }
    end

    if card.ability.extra.LMStriggered and context.cardarea == G.play and context.individual and not card.ability.extra.LMSend then
      return {
        x_mult = card.ability.extra.ShowtimeMult,
        card = card
      }
    end
  end
}
