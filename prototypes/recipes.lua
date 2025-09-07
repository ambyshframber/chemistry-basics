-- main intermediate recipes

data:extend{
	{
		name = name("air-distillation-nauvis"),
		type = "recipe",
		icon = icon("air-distillation"),
		category = "oil-processing",
		subgroup = "fluid-recipes",
		energy_required = 1,
		enabled = false,
		results = {
			{ type = "fluid", name = name("nitrogen"), amount = 80 },
			{ type = "fluid", name = name("oxygen"), amount = 20 },
		},
		surface_conditions = {
			{
				property = "pressure",
				min = 1000,
				max = 1000
			}
		},
	},
	{
		name = name("air-distillation-gleba"),
		type = "recipe",
		icon = icon("air-distillation"),
		category = "oil-processing",
		subgroup = "fluid-recipes",
		energy_required = 1,
		enabled = false,
		results = {
			{ type = "fluid", name = name("nitrogen"), amount = 60 },
			{ type = "fluid", name = name("oxygen"), amount = 40 },
		},
		surface_conditions = {
			{
				property = "pressure",
				min = 2000,
				max = 2000
			}
		},
	},


	{
		name = name("grey-hydrogen"),
		type = "recipe",
		icon = icon("hydrogen"),
		category = "chemistry",
		subgroup = "fluid-recipes",
		energy_required = 1,
		enabled = false,
		allow_productivity = true,
		ingredients = {
			{ type = "fluid", name = "petroleum-gas", amount = 40 },
			{ type = "fluid", name = "steam", amount = 400 },
		},
		results = {
			{ type = "fluid", name = name("hydrogen"), amount = 100 }
		},
		emissions_multiplier = 4,
	},
	{
		name = name("ammonia"),
		type = "recipe",
		icon = AMMONIA_ICON,
		category = "chemistry",
		subgroup = "fluid-recipes",
		energy_required = 1,
		enabled = false,
		allow_productivity = true,
		ingredients = {
			{ type = "fluid", name = name("nitrogen"), amount = 20 },
			{ type = "fluid", name = name("hydrogen"), amount = 60 },
			{ type = "item", name = "iron-plate", amount = 1 }
		},
		results = {
			{ type = "fluid", name = AMMONIA_NAME, amount = 20 },
			{ type = "item", name = "iron-plate", amount = 1, probability = 0.9, ignored_by_productivity = 1 }
		},
    		crafting_machine_tint = {
    			primary = { r = 0.596, g = 0.764, b = 0.780, a = 1.000 },
    			secondary = { r = 0.551, g = 0.762, b = 0.844, a = 1.000 },
    			tertiary = { r = 0.596, g = 0.773, b = 0.895, a = 1.000 },
    			quaternary = { r = 0.290, g = 0.734, b = 1, a = 1.000 },
    		}
	},
	{
		name = name("nitrogen-dioxide"),
		type = "recipe",
		icon = icon("nitrogen-dioxide"),
		category = "chemistry",
		subgroup = "fluid-recipes",
		energy_required = 2,
		enabled = false,
		allow_productivity = true,
		ingredients = {
			{ type = "fluid", name = AMMONIA_NAME, amount = 40 },
			{ type = "fluid", name = name("oxygen"), amount = 70 },
		},
		results = {
			{ type = "fluid", name = name("nitrogen-dioxide"), amount = 30 },
			{ type = "fluid", name = "steam", amount = 60, ignored_by_productivity = 60, temperature = 165 },
		},
		crafting_machine_tint = {
			primary = { 181, 50, 2 },
			secondary = { 181, 70, 10 },
			tertiary = { 181, 50, 2 },
			quaternary = { 181, 70, 10 },
		},
	},
	{
		name = name("nitric-acid"),
		type = "recipe",
		icon = icon("nitric-acid"),
		category = "chemistry",
		subgroup = "fluid-recipes",
		energy_required = 2,
		enabled = false,
		allow_productivity = true,
		ingredients = {
			{ type = "fluid", name = name("nitrogen-dioxide"), amount = 30 },
			{ type = "fluid", name = "water", amount = 10 },
		},
		results = {
			{ type = "fluid", name = name("nitric-acid"), amount = 15 },
		},
		emissions_multiplier = 2,
		crafting_machine_tint = {
			primary = { 181, 50, 2 },
			secondary = { 181, 70, 10 },
			tertiary = { 181, 50, 2 },
			quaternary = { 181, 70, 10 },
		},
	},
	{
		name = name("red-fuming-nitric-acid"),
		type = "recipe",
		icon = icon("red-fuming-nitric-acid"),
		category = "oil-processing",
		subgroup = "fluid-recipes",
		energy_required = 4,
		enabled = false,
		ingredients = {
			{ type = "fluid", name = name("nitric-acid"), amount = 50 },
			{ type = "fluid", name = "sulfuric-acid", amount = 50 },
		},
		results = {
			{ type = "fluid", name = name("red-fuming-nitric-acid"), amount = 40 },
			{ type = "fluid", name = name("nitrogen-dioxide"), amount = 10, ignored_by_productivity = 10 },
			{ type = "fluid", name = "sulfuric-acid", amount = 40, ignored_by_productivity = 50 },
		},
		emissions_multiplier = 2,
		crafting_machine_tint = {
			primary = { 181, 50, 2 },
			secondary = { 181, 70, 10 },
			tertiary = { 181, 50, 2 },
			quaternary = { 181, 70, 10 },
		},
	},
}

data:extend{
	{
		name = name("nitric-acid-rocket-fuel"),
		type = "recipe",
		icon = "__base__/graphics/icons/rocket-fuel.png",
		category = "chemistry",
		energy_required = 15,
		enabled = false,
		allow_productivity = true,
		ingredients = {
			{ type = "fluid", name = "light-oil", amount = 10 },
			{ type = "item", name = "solid-fuel", amount = 10 },
			{ type = "fluid", name = name("red-fuming-nitric-acid"), amount = 20 }
		},
		results = {
			{ type = "item", name = "rocket-fuel", amount = 3 }
		},
		crafting_machine_tint = data.raw.recipe["rocket-fuel"].crafting_machine_tint,
	}
}
