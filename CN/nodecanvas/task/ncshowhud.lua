slot0 = class("NcShowHud", import("..base.NodeCanvasBaseTask"))

slot0.OnExecute = function(slot0)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot1 = slot0:GetAgent().gameObject:GetComponent(typeof(WorldObjectItem))
	slot2 = slot0:GetAgent().transform
	slot3 = slot1.id
	slot4 = slot1.type
	slot6 = slot0:GetStringArg("viewLuaName")

	if slot0:GetBoolArg("show") then
		slot7 = slot0:GetStringArg("uiLuaName")
		slot8 = slot0:GetStringArg("positionX")
		slot9 = slot0:GetStringArg("positionY")
		slot10 = slot0:GetStringArg("param1")
		slot11 = slot0:GetStringArg("param2")
		slot12 = slot0:GetStringArg("param3")

		slot0:SendEvent(ISLAND_EVT.SHOW_HUD, {
			id = tonumber(slot3),
			type = tonumber(slot4),
			unitTransform = slot2,
			viewLuaName = slot6,
			uiLuaName = slot7,
			positionX = tonumber(slot8),
			positionY = tonumber(slot9),
			param1 = slot10,
			param2 = slot11,
			param3 = slot12
		})
	else
		slot0:SendEvent(ISLAND_EVT.HIDE_HUD, {
			id = tonumber(slot3),
			type = tonumber(slot4),
			viewLuaName = slot6
		})
	end

	slot0:EndAction()
end

return slot0
