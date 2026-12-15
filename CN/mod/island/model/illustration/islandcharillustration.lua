local slot0_0
slot0_0 = class("IslandCharIllustration", import(".IslandIllustration"))

slot0_0.GetReachPoints = function(slot0, slot1_1, slot2_1)
	return slot0.basePoint + underscore.reduce(slot0:getConfig("collect_upgrade"), 0, function (slot0, slot1)
		return slot0 + (slot1[1] <= slot1_1 and slot1[2] or 0)
	end) + underscore.reduce(slot0:getConfig("collect_star"), 0, function (slot0, slot1)
		return slot0 + (slot1[1] <= slot2_1 and slot1[2] or 0)
	end)
end

slot0_0.CheckTip = function(slot0)
	local slot2
	if slot0.status == slot0_0.STATUS.CAN_UNLOCK then
		slot0.isTip = true

		return
	end

	slot2 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0:GetLinkConfigID())

	if not slot2 then
		slot0.isTip = false

		return
	end

	slot0.isTip = slot0:GetPoints() < slot0:GetReachPoints(slot2:GetLevel(), slot2:GetBreakLevel())
end

return slot0_0
