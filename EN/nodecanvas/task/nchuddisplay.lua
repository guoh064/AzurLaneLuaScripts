slot0 = class("NcHudDisplay", import("..base.NodeCanvasBaseTask"))

slot0.OnExecute = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot0_1:GetAgent().gameObject:GetComponent(typeof(WorldObjectItem))
	slot3 = slot2.id
	slot4 = slot2.type

	if slot0_1:GetBoolArg("show") then
		slot5 = function()
			slot0_1:EndAction()
		end

		slot6 = slot0_1:GetStringArg("type")
		slot7 = slot0_1:GetStringArg("height")

		slot0_1:SendEvent(ISLAND_EVT.SHOW_UNIT_HUD_OP, {
			id = tonumber(slot3),
			height = tonumber(slot7),
			operationType = tonumber(slot6),
			type = slot4
		})
	else
		slot0_1:SendEvent(ISLAND_EVT.HIDE_UNIT_HUD_OP, {
			id = tonumber(slot3),
			type = slot4
		})
		slot0_1:EndAction()
	end
end

return slot0
