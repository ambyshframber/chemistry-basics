require("local_util")

data:extend{
	{
		type = "bool-setting",
		name = name("enable-flare-stack-changes"),
		setting_type = "startup",
		default_value = true
	}
}
