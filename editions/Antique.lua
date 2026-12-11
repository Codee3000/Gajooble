SMODS.Edition{
	key = "Antique",
	weight = 10,
	shader = "Antique",
	in_shop = true,
	unlocked = true,
	discovered = true,
	extra_cost = 4,
	config = {
		 ValueMult = 1.02,
		 trigger = nil,
		},
	get_weight = function(self)
		return G.GAME.edition_rate * self.weight
	end,
	loc_vars = function(self, info_queue)
		return { vars = { self.config.ValueMult} }
	end,
	calculate = function(self, card, context)
		if
			(
				context.edition 
				and context.cardarea == G.jokers
				and card.config.trigger 
			) or (
				context.main_scoring
				and context.cardarea == G.play
			)
		then
			if card.ability then
				printTable(card.ability)
				if card.ability.extra and type(card.ability.extra) == "table" then
					for Var,value in pairs(card.ability.extra) do
						if type(value) == "number" then
							card.ability.extra[Var] = value * self.config.ValueMult
						end
					end
				end
			end
			if card.base and card.base.nominal then
				card.base.nominal = card.base.nominal * self.config.ValueMult
			end
		end
		if context.joker_main then
			card.config.trigger = true
		elseif context.after then
			card.config.trigger = nil
		end
	end,
}