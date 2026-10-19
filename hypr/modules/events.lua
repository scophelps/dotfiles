-- Fixes issue with waybar rendering over minecraft
-- when switching into fullscreen workspace
hl.on("workspace.special_active", function(w, m)
	if w == nil or w.name == nil then
		return
	elseif
		w.name == "special:minecraft"
		and hl.get_active_window() ~= nil
		and hl.get_active_window().class == "Minecraft* 26.1.2"
	then
		hl.dispatch(hl.dsp.window.fullscreen({ action = "toggle" }))
		hl.dispatch(hl.dsp.window.fullscreen({ action = "toggle" }))
	end
end)
