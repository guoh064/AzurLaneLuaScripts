local slot0_0
slot0_0 = class("WindFogCorridorCoreActivityUI", import("view.activity.CorePage.StarsCity.StarsCityCoreActivityUI"))

slot0_0.getResource = function(slot0, slot1)
	local slot2
	slot2 = {
		"coreactivityuitable/windfogcorridorcoreactivityui_subtitle_1_text",
		"coreactivityuitable/windfogcorridorcoreactivityui_subtitle_1_text_selected"
	}

	table.insertto(slot2, slot0_0.super.getResource(slot0, slot1))

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "WindFogCorridorCoreActivityUI"
end

return slot0_0
