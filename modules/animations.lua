-- Animation curves (tuned for fluid iOS-like sliding on 100 Hz)
local beziers = {
	-- Instant launch (~89% travel in first ~30% of duration) with a silky
	-- deceleration tail and a ~1.1% peak overshoot (~21px on 1920px).
	{
		name = "iosSlide",
		points = { 0.18, 1.0, 0.26, 1.045 },
	},
	-- Critically-damped sibling (zero overshoot) for exits, fades, and borders
	-- where rebounding past the target would look glitchy.
	{
		name = "iosSettle",
		points = { 0.16, 1.0, 0.3, 1.0 },
	},
}

-- Register animation curves
for _, bezier in ipairs(beziers) do
	hl.curve(bezier.name, {
		type = "bezier",
		points = {
			{ bezier.points[1], bezier.points[2] },
			{ bezier.points[3], bezier.points[4] },
		},
	})
end

-- Animation definitions (speed is in deciseconds: 1 = 100ms)
local animations = {
	-- Layers (non-Quickshell; Quickshell surfaces keep no_anim in rules.lua)
	{
		leaf = "layersIn",
		speed = 3.0,
		bezier = "iosSlide",
		style = "slide",
	},
	{
		leaf = "layersOut",
		speed = 2.5,
		bezier = "iosSettle",
		style = "slide",
	},
	{
		leaf = "fadeLayers",
		speed = 2.5,
		bezier = "iosSettle",
	},

	-- Windows (popin 85% keeps opens/closes cohesive; windowsMove drives tiling & scrolling glides)
	{
		leaf = "windowsIn",
		speed = 3.2,
		bezier = "iosSlide",
		style = "popin 85%",
	},
	{
		leaf = "windowsOut",
		speed = 2.6,
		bezier = "iosSettle",
		style = "popin 85%",
	},
	{
		leaf = "windowsMove",
		speed = 3.8,
		bezier = "iosSlide",
	},

	-- Workspaces (horizontal pager glide; vertical sheet contrast for special workspace)
	{
		leaf = "workspaces",
		speed = 4.5,
		bezier = "iosSlide",
		style = "slide",
	},
	{
		leaf = "specialWorkspace",
		speed = 4.0,
		bezier = "iosSlide",
		style = "slidevert",
	},

	-- Border & Fade (critically damped so opacity never overshoots)
	{
		leaf = "fade",
		speed = 3.5,
		bezier = "iosSettle",
	},
	{
		leaf = "fadeDim",
		speed = 3.5,
		bezier = "iosSettle",
	},
	{
		leaf = "border",
		speed = 4.0,
		bezier = "iosSettle",
	},
}

-- Register animations
for _, anim in ipairs(animations) do
	hl.animation({
		leaf = anim.leaf,
		enabled = anim.enabled ~= false,
		speed = anim.speed,
		bezier = anim.bezier,
		style = anim.style or "",
	})
end

-- Enable animations globally
hl.config({
	animations = {
		enabled = true,
	},
})
