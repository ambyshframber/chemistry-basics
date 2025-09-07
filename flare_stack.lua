data:extend{
	{
		name = name("flaring"),
		type = "recipe-category"
	}
}

data.raw.furnace["flare-stack"].crafting_categories = { name("flaring") }

function make_flare_recipe(fluid, emissions_multiplier)
	return {
		name = name("flaring-" .. fluid),
		type = "recipe",
        	category = name("flaring"),
        	enabled = true,
        	hidden_in_factoriopedia = true,
        	hide_from_player_crafting = true,
        	hide_from_signal_gui = true,
		energy_required = 1,
		ingredients = {
			{ type = "fluid", name = fluid, amount = settings.startup["flare-stack-fluid-rate"].value }
		},
		results = {},
		emissions_multiplier = emissions_multiplier,
		icon = icon("empty"),
	}
end

data:extend{
	make_flare_recipe("steam", 0),
	make_flare_recipe("water", 0),
	make_flare_recipe(name("oxygen"), 0),
	make_flare_recipe(name("nitrogen"), 0),
	make_flare_recipe(name("hydrogen"), 0),

	make_flare_recipe(name("nitrogen-dioxide"), 10),
	make_flare_recipe(AMMONIA_NAME),
}
