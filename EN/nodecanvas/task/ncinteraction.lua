slot0 = class("NcInteraction", import("..base.NodeCanvasBaseTask"))

slot0.OnExecute = function(slot0_1)
	local slot3, slot5
	slot3 = slot0_1:GetAgent().gameObject:GetComponent(typeof(WorldObjectItem)).id

	if slot0_1:GetBoolArg("show") then
		slot5 = slot0_1:GetStringArg("type")

		slot0_1:SendEvent(ISLAND_EVT.APPROACH_UNIT, {
			id = tonumber(slot3),
			type = tonumber(slot5),
			callback = function ()
				slot0_1:EndAction()
			end
		})
	else
		slot0_1:SendEvent(ISLAND_EVT.LEAVE_UNIT, {
			id = tonumber(slot3)
		})
		slot0_1:EndAction()
	end
end

return slot0
