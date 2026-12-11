GJ_UTIL = {}

-- a good amount of this comes from a very old version of the paperback mod. check that out.

-- Load mod config
GJ_UTIL.config = SMODS.current_mod.config

-- Create config UI
SMODS.current_mod.config_tab = function()
  return {
    n = G.UIT.ROOT,
    config = {
      align = 'cm',
      padding = 0.05,
      emboss = 0.05, -- raises this element
      r = 0.1,       -- adds a radius to the borders
      colour = G.C.BLACK
    },
    nodes = {
      {
        n = G.UIT.C, -- Column
        config = { align = 'cm' },
        nodes = {
          {
            n = G.UIT.R, -- Row
            config = { align = 'cm', minh = 1 },
            nodes = {
              {
                n = G.UIT.T, -- Text
                config = {
                  text = localize('gajooble_ui_requires_restart'),
                  colour = G.C.RED,
                  scale = 0.5
                }
              }
            }
          },
          {
            n = G.UIT.R,
            config = { align = 'cm' },
            nodes = {
              create_toggle {
                id = 'jokers_toggle',
                label = localize('gajooble_ui_enable_jokers'),
                ref_table = GJ_UTIL.config,
                ref_value = 'jokers_enabled'
              },
              create_toggle {
                id = 'JokeJokers_toggle',
                label = localize('gajooble_ui_enable_jokejokers'),
                ref_table = GJ_UTIL.config,
                ref_value = 'joke_jokers_enabled'
              },
              create_toggle {
                id = 'spectals_toggle',
                label = localize('gajooble_ui_enable_spectrals'),
                ref_table = GJ_UTIL.config,
                ref_value = 'spectals_enabled'
              },
              create_toggle {
                id = 'decks_toggle',
                label = localize('gajooble_ui_enable_decks'),
                ref_table = GJ_UTIL.config,
                ref_value = 'decks_enabled'
              },
              create_toggle {
                id = 'blinds_toggle',
                label = localize('gajooble_ui_enable_blinds'),
                ref_table = GJ_UTIL.config,
                ref_value = 'blinds_enabled'
              },
              create_toggle {
                id = 'editions_toggle',
                label = localize('gajooble_ui_enable_editions'),
                ref_table = GJ_UTIL.config,
                ref_value = 'editions_enabled'
              },
            }
          }
        }
      }
    }
  }
end


GJ_UTIL.TotalSounds = 0

function GJ_UTIL.RandomInt(Seed,minval,maxVal)
  return math.floor(minval + (pseudorandom(Seed)*(maxVal - minval)) + 0.5)
end

function GJ_UTIL.RandomFloat(Seed,minval,maxVal)
  return minval + (pseudorandom(Seed)*(maxVal - minval))
end

function GJ_UTIL.RoundVal(val)
  return math.floor(val+0.5)
end

function GJ_UTIL.RandomTag(Seed)
  local tag
  tag = Tag(get_next_tag_key(Seed))
  if tag.name == "Orbital Tag" then
    local _poker_hands = {}
    for k, v in pairs(G.GAME.hands) do
      if v.visible then
        _poker_hands[#_poker_hands + 1] = k
      end
    end
    tag.ability.orbital_hand = pseudorandom_element(_poker_hands, pseudoseed(Seed.."NowADiffernetSeed"))
  end
  add_tag(tag)
end

function GJ_UTIL.UpdateMissingTextureVals(card)
  card.ability.extra.TriggerSecondSubChoice = nil
  if GJ_UTIL.RandomInt('Scoring',0,1) == 0 then
    card.ability.extra.TriggerChoice = 0
    card.ability.extra.TriggerSecondSubChoice = GJ_UTIL.RandomInt('SeconbdSubChoice',0,10)
  else
    card.ability.extra.TriggerChoice = GJ_UTIL.RandomInt('TriggerChoice',1,3)
  end
  card.ability.extra.TriggerFirstSubChoice = GJ_UTIL.RandomInt('FisrtSubChoice',0,1)

  local TriggerPreText = {"Each card ","When blind is ","When ","For each ",}
  local TriggerText = {{"held in hand","played"},{"selected","skipped"},{"shop is rerolled","leaving the shop"},{"played hand","discard used"}}
  local TriggerTextExtra = {{" of suit Spades"," of suit Hearts"," of suit Clubs"," of suit Diamonds"," of a light suit"," of a dark suit",""," "," "," ",""},{},{},{}}

  card.ability.extra.DefinitionLine1 = TriggerPreText[card.ability.extra.TriggerChoice+1]
  card.ability.extra.DefinitionLine1 = card.ability.extra.DefinitionLine1..TriggerText[card.ability.extra.TriggerChoice+1][card.ability.extra.TriggerFirstSubChoice+1]
  if card.ability.extra.TriggerSecondSubChoice then
    card.ability.extra.DefinitionLine1 = card.ability.extra.DefinitionLine1..TriggerTextExtra[card.ability.extra.TriggerChoice+1][card.ability.extra.TriggerSecondSubChoice+1]
  end

  card.ability.extra.SelectedVal = GJ_UTIL.RandomFloat('RandomValueThing',card.ability.extra.minVal,card.ability.extra.maxVal)
  card.ability.extra.MainChoice = GJ_UTIL.RandomInt('MainChoice',0,4)

  local EffectTexts = {{"gives +","gives +","gives X","gives X","earn $"}
  ,{"create a random tag","earn $","perkeo a consumable","Nothing","increase sell value by $"}}

  local EffectTextExtra = {{" chips"," mult"," mult"," chips",""},{}}

  card.ability.extra.ChanceChoice = GJ_UTIL.RandomInt('Chance',0,1)

  if card.ability.extra.ChanceChoice == 0 then
    card.ability.extra.odds = GJ_UTIL.RandomInt('Odds',1,card.ability.extra.maxVal)
    card.ability.extra.DefinitionLine2 = "have a 1/"..tostring(card.ability.extra.odds).." chance this card"
    if card.ability.extra.TriggerChoice == 0 then
      card.ability.extra.DefinitionLine3 = EffectTexts[1][card.ability.extra.MainChoice+1]
      if card.ability.extra.MainChoice < 2 then
        card.ability.extra.DefinitionLine3 = card.ability.extra.DefinitionLine3..tostring(GJ_UTIL.RoundVal(card.ability.extra.SelectedVal*10))..EffectTextExtra[1][card.ability.extra.MainChoice+1]
      else
        card.ability.extra.DefinitionLine3 = card.ability.extra.DefinitionLine3..tostring(GJ_UTIL.RoundVal(card.ability.extra.SelectedVal))..EffectTextExtra[1][card.ability.extra.MainChoice+1]
      end
    else
      card.ability.extra.DefinitionLine3 = EffectTexts[2][card.ability.extra.MainChoice+1]
      if card.ability.extra.MainChoice == 1 or card.ability.extra.MainChoice == 4 then
        card.ability.extra.DefinitionLine3 = card.ability.extra.DefinitionLine3..tostring(GJ_UTIL.RoundVal(card.ability.extra.SelectedVal))
      end
    end
  else
    card.ability.extra.DefinitionLine3 = ""
    card.ability.extra.odds = 1
    if card.ability.extra.TriggerChoice == 0 then
      card.ability.extra.DefinitionLine2 = EffectTexts[1][card.ability.extra.MainChoice+1]
      if card.ability.extra.MainChoice < 2 then
        card.ability.extra.DefinitionLine2 = card.ability.extra.DefinitionLine2..tostring(GJ_UTIL.RoundVal(card.ability.extra.SelectedVal*10))..EffectTextExtra[1][card.ability.extra.MainChoice+1]
      else
        card.ability.extra.DefinitionLine2 = card.ability.extra.DefinitionLine2..tostring(GJ_UTIL.RoundVal(card.ability.extra.SelectedVal))..EffectTextExtra[1][card.ability.extra.MainChoice+1]
      end
    else
      card.ability.extra.DefinitionLine2 = EffectTexts[2][card.ability.extra.MainChoice+1]
      if card.ability.extra.MainChoice == 1 or card.ability.extra.MainChoice == 4 then
        card.ability.extra.DefinitionLine2 = card.ability.extra.DefinitionLine2..tostring(GJ_UTIL.RoundVal(card.ability.extra.SelectedVal))
      end
    end
  end
end

GJ_UTIL.light_suits = { 'Diamonds', 'Hearts' }
GJ_UTIL.dark_suits = { 'Spades', 'Clubs' }

--- @param type 'light' | 'dark'
function GJ_UTIL.suit_type(card, type)
  for _, v in ipairs(type == 'light' and GJ_UTIL.light_suits or GJ_UTIL.dark_suits) do
    if card:is_suit(v) then return true end
  end
end

function GJ_UTIL.destroy_playing_cards(destroyed_cards, card, effects)
  G.E_MANAGER:add_event(Event({
    func = function()
      -- Show a message on the card at the same time the playing cards are
      -- being destroyed
      if #destroyed_cards > 0 and type(effects) == 'table' then
        effects.sound = 'tarot1'
        effects.instant = true
        SMODS.calculate_effect(effects, card)
      end

      -- Destroy every card
      for _, v in ipairs(destroyed_cards) do
        if SMODS.shatters(v) then
          v:shatter()
        else
          v:start_dissolve()
        end
      end

      G.E_MANAGER:add_event(Event {
        func = function()
          SMODS.calculate_context({
            remove_playing_cards = true,
            removed = destroyed_cards
          })
          return true
        end
      })

      return true
    end
  }))

  -- Mark the cards as destroyed
  for _, v in ipairs(destroyed_cards) do
    if SMODS.shatters(v) then
      v.shattered = true
    else
      v.destroyed = true
    end
  end
end

function GJ_UTIL.destroy_joker(card, after)
  G.E_MANAGER:add_event(Event({
    func = function()
      play_sound('tarot1')
      card.T.r = -0.2
      card:juice_up(0.3, 0.4)
      card.states.drag.is = true
      card.children.center.pinch.x = true
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.3,
        blockable = false,
        func = function()
          G.jokers:remove_card(card)
          card:remove()

          if after and type(after) == "function" then
            after()
          end

          return true
        end
      }))
      return true
    end
  }))
end

function GJ_UTIL.destroy_cards(destroyed_cards, card, effects)
  G.E_MANAGER:add_event(Event({
    func = function()
      -- Show a message on the card at the same time the playing cards are
      -- being destroyed
      if #destroyed_cards > 0 and type(effects) == 'table' then
        effects.sound = 'tarot1'
        effects.instant = true
        SMODS.calculate_effect(effects, card)
      end

      -- Destroy every card
      for _, v in ipairs(destroyed_cards) do
        if SMODS.shatters(v) then
          v:shatter()
        else
          v:start_dissolve()
        end
      end

      G.E_MANAGER:add_event(Event {
        func = function()
          SMODS.calculate_context({
            remove_playing_cards = true,
            removed = destroyed_cards
          })
          return true
        end
      })

      return true
    end
  }))

  -- Mark the cards as destroyed
  for _, v in ipairs(destroyed_cards) do
    if SMODS.shatters(v) then
      v.shattered = true
    else
      v.destroyed = true
    end
  end
end

function GJ_UTIL.suit_tooltip(type)
  local suits = type == 'light' and GJ_UTIL.light_suits or GJ_UTIL.dark_suits
  local key = 'gajooble_' .. type .. '_suits'
  local colours = {}

  -- If any modded suits were loaded, we need to dynamically
  -- add them to the localization table
  if #suits > 2 then
    local text = {}
    local line = ""
    local text_parsed = {}

    for i = 1, #suits do
      local suit = suits[i]

      colours[#colours + 1] = G.C.SUITS[suit] or G.C.IMPORTANT
      line = line .. "{V:" .. i .. "}" .. localize(suit, 'suits_plural') .. "{}"

      if i < #suits then
        line = line .. ", "
      end

      if #line > 25 then
        text[#text + 1] = line
        line = ""
      end
    end

    if #line > 0 then
      text[#text + 1] = line
    end

    for _, v in ipairs(text) do
      text_parsed[#text_parsed + 1] = loc_parse_string(v)
    end

    G.localization.descriptions.Other[key].text = text
    G.localization.descriptions.Other[key].text_parsed = text_parsed
  end

  return {
    set = 'Other',
    key = key,
    vars = {
      colours = colours
    }
  }
end

function GJ_UTIL.findItem(FindTable,ToFind)
    for _,Item in pairs(FindTable) do
      if Item == ToFind then
        return true
      end
    end
    return false
end

function GJ_UTIL.deep_copy(original_table, seen)
    seen = seen or {}
    if type(original_table) ~= "table" then
        return original_table
    end
    if seen[original_table] then
        return seen[original_table]
    end

    local new_table = {}
    seen[original_table] = new_table

    for k, v in pairs(original_table) do
        new_table[GJ_UTIL.deep_copy(k, seen)] = GJ_UTIL.deep_copy(v, seen)
    end

    return new_table
end

function GJ_UTIL.t013375p34k(s)
  local replaceTable = {a = '4',b = '8',e='3',g='6',i='1',l='1',o='0',s='5',t='7',z='2',ate = '8',['for'] = '4'}
  if s and type(s) == "string" then
    s = string.lower(s)
    for k,v in pairs(replaceTable) do
      s = string.gsub(s,k,v)
    end
  elseif type(s) == "table" then
    for i = 1,#s do
      GJ_UTIL.t013375p34k(s[i])
    end
  end

  return s
end

function printTable(t, indent)
    indent = indent or 0
    for k, v in pairs(t) do
        local formatting = string.rep("  ", indent) .. k .. ": "
        if type(v) == "table" then
            sendDebugMessage(formatting, "Gajooble")
            printTable(v, indent + 1)
        else
          sendDebugMessage(formatting .. tostring(v), "Gajooble")
        end
    end
end

return GJ_UTIL
