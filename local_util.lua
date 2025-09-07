MOD_NAME = "chemistry-basics"
MOD_PATH_PREFIX = "__" .. MOD_NAME .. "__/"
MOD_GRAPHICS_PATH_PREFIX = MOD_PATH_PREFIX .. "graphics/"

function name(s) return MOD_NAME .. "-" .. s end
function icon(s) return MOD_GRAPHICS_PATH_PREFIX .. "icons/" .. s .. ".png" end

AMMONIA_NAME = "ammonia"
AMMONIA_ICON = "__space-age__/graphics/icons/fluid/ammonia.png"
