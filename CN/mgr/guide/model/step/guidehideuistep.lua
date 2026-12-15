local slot0_0
slot0_0 = class("GuideHideUIStep", import(".GuideStep"))

slot0_0.Ctor = function(slot0, slot1)
	local slot9
	slot0_0.super.Ctor(slot0, slot1)

	slot0.nodes = {}

	for slot5, slot6 in ipairs(slot1.hideui) do
		slot9 = {
			path = slot6.path,
			delay = slot6.delay or 0,
			pathIndex = slot6.pathIndex or -1,
			hideFlag = slot6.ishide,
			type = slot6.type
		}

		table.insert(slot0.nodes, slot9)
	end
end

slot0_0.GetType = function(slot0)
	return GuideStep.TYPE_HIDEUI
end

slot0_0.GetHideNodes = function(slot0)
	return slot0.nodes
end

return slot0_0
