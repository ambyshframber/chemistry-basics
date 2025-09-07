require("local_util")

require("prototypes.intermediates")
require("prototypes.recipes")

if settings.startup[name("enable-flare-stack-changes")] then
	require("flare_stack")
end
