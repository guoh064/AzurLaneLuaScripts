local slot0_0
slot0_0 = class("IslandItemIllustration", import(".IslandIllustration"))

slot0_0.GetReachPoints = function(slot0_1)
	return slot0_1.basePoint + underscore.reduce(slot0_1:getConfig("collect_star"), 0, function (slot0, slot1)
		return slot0 + (slot1[1] <= slot0_1.historyCount and slot1[2] or 0)
	end)
end

slot0_0.CheckTip = function(slot0)
	if slot0.status == slot0_0.STATUS.CAN_UNLOCK then
		slot0.isTip = true

		return
	end

	slot0.isTip = slot0:GetPoints() < slot0:GetReachPoints()
end

slot0_0.SetHistoryCnt = function(slot0, slot1)
	slot0.historyCount = slot1

	slot0:CheckTip()
end

slot0_0.GetHistoryCnt = function(slot0)
	return slot0.historyCount
end

slot0_0.AddHistoryCnt = function(slot0, slot1)
	slot0.historyCount = slot0.historyCount + slot1
end

slot0_0.GetCurPhase = function(slot0)
	slot2 = 0

	for slot6, slot7 in ipairs(slot0:getConfig("collect_star")) do
		if slot0.starPointGotData[slot7[1]] then
			slot2 = slot6
		end
	end

	return slot2
end

slot0_0.GetCurTarget = function(slot0)
	for slot5, slot6 in ipairs(slot0:getConfig("collect_star")) do
		if not slot0.starPointGotData[slot6[1]] then
			return slot6[1]
		end
	end

	return nil
end

return slot0_0
