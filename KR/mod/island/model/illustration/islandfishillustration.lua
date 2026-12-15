local slot0_0
slot0_0 = class("IslandFishIllustration", import(".IslandIllustration"))
slot0_0.MIN_CUP_KEY = 1
slot0_0.MAX_CUP_KEY = 2

slot0_0.InitConfigData = function(slot0_1)
	local slot4
	slot0_1.maxCupPoint = 0
	slot0_1.minCupPoint = 0
	slot4 = "collect_star"

	for slot4, slot5_1 in ipairs(slot0_1:getConfig(slot4)) do
		switch(slot5_1[1], {
			[slot0_0.MIN_CUP_KEY] = function ()
				slot0_1.minCupPoint = slot5_1[2]
			end,
			[slot0_0.MAX_CUP_KEY] = function ()
				slot0_1.maxCupPoint = slot5_1[2]
			end
		})
	end
end

slot0_0.GetReachPoints = function(slot0, slot1, slot2)
	local slot3
	slot3 = 0

	if slot1 then
		slot3 = slot3 + slot0.minCupPoint
	end

	if slot2 then
		slot3 = slot3 + slot0.maxCupPoint
	end

	return slot0.basePoint + slot3
end

slot0_0.CheckTip = function(slot0)
	local slot2
	if slot0.status == slot0_0.STATUS.CAN_UNLOCK then
		slot0.isTip = true

		return
	end

	slot2 = getProxy(IslandProxy):GetIsland():GetFishingAgency():GetFish(slot0:GetLinkConfigID())

	if not slot2 then
		slot0.isTip = false

		return
	end

	slot0.isTip = slot0:GetPoints() < slot0:GetReachPoints(slot2:ReachMinCup(), slot2:ReachMaxCup())
end

slot0_0.IsGotMinCup = function(slot0)
	return slot0.starPointGotData[slot0_0.MIN_CUP_KEY]
end

slot0_0.IsGotMaxCup = function(slot0)
	return slot0.starPointGotData[slot0_0.MAX_CUP_KEY]
end

return slot0_0
