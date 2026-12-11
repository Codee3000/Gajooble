GJ_UTIL = NFS.load(SMODS.current_mod.path .. "/gajooble-utils.lua")()

SMODS.Atlas {
  key = 'jokers_atlas',
  px = 71,
  py = 95,
  path = 'Jokers.png'
}

SMODS.Atlas {
  key = 'Wide_atlas',
  px = 138,
  py = 93,
  path = 'Wide.png'
}

SMODS.Atlas {
  key = 'decks_atlas',
  px = 71,
  py = 95,
  path = 'Decks.png'
}

SMODS.Atlas {
  key = 'consumeables_atlas',
  px = 71,
  py = 95,
  path = 'consumables.png'
}

-- Registers the mod icon
SMODS.Atlas { -- modicon
  key = 'modicon',
  px = 32,
  py = 32,
  path = 'modicon.png'
}

local Sounds = {
  "BOOM",
  "Crab",
  "Parry",
  "Behold",
  "YAAI",
  "EDTFsound",
  "gunshot",
  "SHOWTIME",
}

for i = 1,#Sounds do
  SMODS.Sound{
    key = 'gajooble_'..Sounds[i],
    pitch = 1,
    volume = 1,
    path = {
      ['default'] = Sounds[i]..'.ogg'
    }
  }
end

local Shaders = {
  "Antique",
  "SHOWTIME",
}

for i = 1,#Shaders do
  SMODS.Shader{
    key = Shaders[i],
    path = Shaders[i]..'.fs'
  }
end

local Jokers = {
  ----------------------------Common----------
  --"omelette", -- It was mostly a test and i hate it.
  "yin",
  "yang",
  "idiot",
  "Stonks",
  "twoLeafClover",
  "Fog",
  "Pixelated",
  "trans",
  --"PrintContext",
  ----------------------------Uncommon--------
  "perfect_balance",
  "bloodmoon",
  "engineer",
  "missingtexture",
  "PD",
  "hurricane",
  "Renfield",
  "Bive",
  "FishBait",
  "Devesto",
  "TickTock",
  ----------------------------Rare------------
  "Harken",
  "pulsar",
  "alchemy",
  "jackpot",
  "NonagonInf",
  "57LeafClover",
  ----------------------------Legendary-------
  "MultidimensionalDJ",
}

local Joke_Jokers ={
    ----------------------------Common----------
  --"Test",
  "Stretch",
  --"VINCENT",
  ----------------------------Uncommon--------
  "glaggle",
  "pshrimp",
  "reactor",
  --"1x1x1x1",
  "Gun",
  --"WideJoker",
  ----------------------------Rare------------
  "gabriel",
  "two",
  "FiveBigBOOMS",
  ----------------------------Legendary-------
  "crab",
}

local Spectrals = {
  "sacrifice",
  "mockery"
}

local Decks = {
  "TestingDeck",
  "florida",
  --"negativeDeck",
  "SaleDeck",
  "GLOG",
  "THD",
  "EDTF",
  "LOADSAMONEY",
  "Casino",
  "Showtime",
  --"1337",
}

local Blinds = {
  --"UltraVioletVessel",
  --"huh",
}

local Editions = {
  "Antique",
  "ShowTime",
}
--3,4 -> placeholder pos

--138, 186 -- card dimentions

--exoder

if GJ_UTIL.config.jokers_enabled then
  for i = 1, #Jokers do
    local status, err = pcall(function()
      return NFS.load(SMODS.current_mod.path .. "/joker/" .. Jokers[i] .. ".lua")()
    end)
    sendDebugMessage("Loaded joker: " .. Jokers[i], "Gajooble")

    if not status then
      error(Jokers[i] .. " from Gajooble: " .. err)
    end
  end
end

if GJ_UTIL.config.joke_jokers_enabled then
  for i = 1, #Joke_Jokers do
    local status, err = pcall(function()
      return NFS.load(SMODS.current_mod.path .. "/joker/" .. Joke_Jokers[i] .. ".lua")()
    end)
    sendDebugMessage("Loaded joker: " .. Joke_Jokers[i], "Gajooble")

    if not status then
      error(Joke_Jokers[i] .. " from Gajooble: " .. err)
    end
  end
end

if GJ_UTIL.config.spectals_enabled then
  for i = 1, #Spectrals do
    local status, err = pcall(function()
      return NFS.load(SMODS.current_mod.path .. "/spectral/" .. Spectrals[i] .. ".lua")()
    end)
    sendDebugMessage("Loaded spectral: " .. Spectrals[i], "Gajooble")

    if not status then
      error(Spectrals[i] .. " from Gajooble: " .. err)
    end
  end
end

if GJ_UTIL.config.decks_enabled then
  for i = 1, #Decks do
    local status, err = pcall(function()
      return NFS.load(SMODS.current_mod.path .. "/decks/" .. Decks[i] .. ".lua")()
    end)
    sendDebugMessage("Loaded deck: " .. Decks[i], "Gajooble")

    if not status then
      error(Decks[i] .. " from Gajooble: " .. err)
    end
  end
end

if GJ_UTIL.config.blinds_enabled then
  for i = 1, #Blinds do
    local status, err = pcall(function()
      return NFS.load(SMODS.current_mod.path .. "/blinds/" .. Blinds[i] .. ".lua")()
    end)
    sendDebugMessage("Loaded Blind: " .. Blinds[i], "Gajooble")

    if not status then
      error(Blinds[i] .. " from Gajooble: " .. err)
    end
  end
end

if GJ_UTIL.config.editions_enabled then
  for i = 1, #Editions do
    local status, err = pcall(function()
      return NFS.load(SMODS.current_mod.path .. "/editions/" .. Editions[i] .. ".lua")()
    end)
    sendDebugMessage("Loaded Edition: " .. Editions[i], "Gajooble")

    if not status then
      error(Editions[i] .. " from Gajooble: " .. err)
    end
  end
end