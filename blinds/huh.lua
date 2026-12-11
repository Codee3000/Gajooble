SMODS.Blind{
    key = "huh",
    dollars = 5,
    mult = 3,
    discovered = true,
    boss_colour = HEX('008000'),
    boss = {
		min = 1,
		max = 10,
		yes_orb = true,
	},

    loc_vars = function(self, info_queue, card)
		return {
             vars = {
                MinMult = 0.25,
                MaxMult = 4,
             } 
            }
	end,

    modify_hand = function(self, cards, poker_hands, text, mult, hand_chips)
        G.GAME.blind.dollars = GJ_UTIL.RandomFloat("HUH",1,10)
        self.triggered = true
        return mult*GJ_UTIL.RandomFloat("huh?",self:loc_vars().vars[1],self:loc_vars().vars[2]), hand_chips*GJ_UTIL.RandomFloat("hhuuhh?",self:loc_vars().vars[1],self:loc_vars().vars[2]), true
    end
end
}