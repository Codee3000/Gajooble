SMODS.Joker {
  key = "missingtexture",
  config = {
    extra = {
      minVal = 1,
      maxVal = 5,
      odds = 2,

      TriggerChoice = 0,
      TriggerFirstSubChoice = 0,
      TriggerSecondSubChoice = 0,

      ChanceChoice = 0,

      SelectedVal = 0,
      MainChoice = 0,
      SellVal = 3,

      DefinitionLine1 = "Each round does a",
      DefinitionLine2 = "completely random thing",
      DefinitionLine3 = "",
    }
  },
  rarity = 2,
  pos = { x = 7, y = 1 },
  atlas = 'jokers_atlas',
  cost = 6,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.DefinitionLine1,
        card.ability.extra.DefinitionLine2,
        card.ability.extra.DefinitionLine3,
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
    if not context.blueprint then
      if context.end_of_round then
        GJ_UTIL.UpdateMissingTextureVals(card)
      end

      local TriggeredSubStage = false
      local Triggered = false
      --Blind Trigger

      
      if card.ability.extra.TriggerChoice == 1 then
        if context.setting_blind and  card.ability.extra.TriggerFirstSubChoice == 0 then
          Triggered = true
        elseif context.skip_blind and card.ability.extra.TriggerFirstSubChoice == 1 then
          Triggered = true
        end
      
      -- Percard trigger
      elseif card.ability.extra.TriggerChoice == 0 and context.individual then
        if context.cardarea == G.hand and card.ability.extra.TriggerFirstSubChoice == 0 then
          TriggeredSubStage = true
        elseif context.cardarea == G.play and card.ability.extra.TriggerFirstSubChoice == 1 then
          TriggeredSubStage = true
        end
        
        if TriggeredSubStage then
          if card.ability.extra.TriggerSecondSubChoice == 0 and context.other_card:is_suit("Spades") then
            Triggered = true
          elseif card.ability.extra.TriggerSecondSubChoice == 1 and context.other_card:is_suit("Hearts") then
            Triggered = true
          elseif card.ability.extra.TriggerSecondSubChoice == 2 and context.other_card:is_suit("Clubs") then
            Triggered = true
          elseif card.ability.extra.TriggerSecondSubChoice == 3 and context.other_card:is_suit("Diamonds") then
            Triggered = true
          elseif card.ability.extra.TriggerSecondSubChoice == 4 and GJ_UTIL.suit_type(context.other_card,'light') then
            Triggered = true
          elseif card.ability.extra.TriggerSecondSubChoice == 5 and GJ_UTIL.suit_type(context.other_card,'dark') then
            Triggered = true
          elseif card.ability.extra.TriggerSecondSubChoice > 5 then
            Triggered = true
          end
        end
      -- ShopTriggers
      elseif card.ability.extra.TriggerChoice == 2 then
        if context.reroll_shop and card.ability.extra.TriggerFirstSubChoice == 0 then
          Triggered = true
        elseif context.ending_shop and card.ability.extra.TriggerFirstSubChoice == 1 then
          Triggered = true
        end
      -- PlayedHandTrigger?
      --Discardtrigger?
      elseif card.ability.extra.TriggerChoice == 3 then
        if context.before and card.ability.extra.TriggerFirstSubChoice == 0 then
          Triggered = true
        elseif context.pre_discard and card.ability.extra.TriggerFirstSubChoice == 1 then
          Triggered = true
        end
      end

      if card.ability.extra.ChanceChoice == 0 and pseudorandom('ImSoDoneCodingThisJoker') > card.ability.extra.odds/card.ability.extra.maxVal then
        Triggered = false
      end

      if Triggered == true then
        if card.ability.extra.TriggerChoice == 0 then
          if card.ability.extra.MainChoice == 0 then
            return {
              chips = GJ_UTIL.RoundVal(card.ability.extra.SelectedVal * 10),
              card = card
            }
          elseif card.ability.extra.MainChoice == 1 then
            return {
              mult = GJ_UTIL.RoundVal(card.ability.extra.SelectedVal * 10),
              card = card
            }
          elseif card.ability.extra.MainChoice == 2 then
            return {
              x_mult = GJ_UTIL.RoundVal(card.ability.extra.SelectedVal),
              card = card
            }
          elseif card.ability.extra.MainChoice == 3 then
            return {
              x_chips = GJ_UTIL.RoundVal(card.ability.extra.SelectedVal),
              card = card
            }
          elseif card.ability.extra.MainChoice == 4 then
            G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + GJ_UTIL.RoundVal(card.ability.extra.SelectedVal)
            G.E_MANAGER:add_event(Event({func = (function() G.GAME.dollar_buffer = 0; return true end)}))
            return {
                dollars = GJ_UTIL.RoundVal(card.ability.extra.SelectedVal),
                card = card
            }
          end
        else
          if card.ability.extra.MainChoice == 0 then
            --this was copied from cryptid pitty prize joker
            local tag
            repeat
              tag = Tag(get_next_tag_key("TagGamblin"))
            until tag.name ~= "Boss Tag" and tag.name ~= "Gambler's Tag" and tag.name ~= "Empowered Tag"
            if tag.name == "Orbital Tag" then
              local _poker_hands = {}
              for k, v in pairs(G.GAME.hands) do
                if v.visible then
                  _poker_hands[#_poker_hands + 1] = k
                end
              end
              tag.ability.orbital_hand = pseudorandom_element(_poker_hands, pseudoseed("UhhhhhIDK"))
            end
            add_tag(tag)
          elseif card.ability.extra.MainChoice == 1 then
            G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + GJ_UTIL.RoundVal(card.ability.extra.SelectedVal)
            G.E_MANAGER:add_event(Event({func = (function() G.GAME.dollar_buffer = 0; return true end)}))
            return {
                dollars = GJ_UTIL.RoundVal(card.ability.extra.SelectedVal),
                card = card
            }
          elseif card.ability.extra.MainChoice == 2 and G.consumeables.cards[1] then
            G.E_MANAGER:add_event(Event({
                func = function() 
                    local card = copy_card(pseudorandom_element(G.consumeables.cards, pseudoseed('missingtexture')), nil)
                    card:set_edition({negative = true}, true)
                    card:add_to_deck()
                    G.consumeables:emplace(card) 
                    return true
                end}))
                return {
                  message = localize('gajooble_Dupe_ex'),
                  card = card
                }
            --card_eval_status_text(context.blueprint_card or self, 'extra', nil, nil, nil, {message = localize('k_duplicated_ex')})
          elseif card.ability.extra.MainChoice == 3 and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            
          elseif card.ability.extra.MainChoice == 4 then
            card.ability.extra.SellVal = card.ability.extra.SellVal + GJ_UTIL.RoundVal(card.ability.extra.SelectedVal)
            card.sell_cost = card.ability.extra.SellVal
          end
        end
      end
    end
  end
}
