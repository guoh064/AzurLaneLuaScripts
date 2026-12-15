local slot0_0
slot0_0 = class("IslandGiftAllocator", import(".IslandComparableAllocator"))

slot0_0.Ctor = function(slot0, slot1)
	slot0.controller = slot1
	slot0.signInAgency = slot1:GetIsland():GetSignInAgency()

	slot0_0.super.Ctor(slot0, slot1)
	slot0:AddTimer()
end

slot0_0.AddTimer = function(slot0_1)
	local slot3
	slot0_1:RemoveTimer()

	slot3 = GetZeroTime() - pg.TimeMgr.GetInstance():GetServerTime()

	if slot3 > 0 then
		slot0_1.timer = Timer.New(function ()
			slot0_1:Flush()
		end, slot3, 1)

		slot0_1.timer:Start()
	end
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnInitFlags = function(slot0)
	for slot4, slot5 in ipairs(slot0.controller.sceneData.giftUnits) do
		slot0.flags[slot4] = slot0:IsVisible(slot4)
	end
end

slot0_0.OnCompareSample = function(slot0, slot1, slot2)
	local slot8, slot9, slot10
	for slot6, slot7 in pairs(slot1) do
		slot8 = slot7
		slot9 = slot2[slot6]

		if slot8 ~= nil and slot9 ~= nil and slot8 ~= slot9 then
			if slot8 == true and slot9 == false then
				slot10 = slot0:GetUnitData(slot6)

				if slot10 then
					slot0:RemoveUnit(IslandConst.UNIT_LIST_OBJ, slot10.id)
				end
			elseif slot8 == false and slot9 == true then
				slot10 = slot0:GetUnitData(slot6)

				if slot10 then
					slot0:GenUnit(slot10)
				end
			end
		end
	end
end

slot0_0.IsVisible = function(slot0, slot1)
	local slot2, slot4, slot7
	slot2 = slot0.signInAgency:Visible(slot1)

	if slot0.signInAgency:IsOutRange(slot1) then
		return false
	end

	if slot0.controller:IsSelfIsland() then
		if slot0.signInAgency.signInCnt <= 0 then
			return false
		end

		slot4 = 0

		return slot2 or slot0.signInAgency.signInCnt > slot4 and slot0.signInAgency.fetchCnt == 0
	else
		slot3 = slot0.controller:GetIsland()
		slot4 = slot3:GetAccessAgency():HasOpenFlag(IslandConst.OPEN_SIGNIN)
		slot5 = slot3:GetSignInAgency():InInInviteList(getProxy(PlayerProxy):getRawData().id)
		slot6 = slot3:GetSignInAgency()
		slot7 = slot6
		slot6 = slot6.IsExpiration(slot7)
		slot7 = slot2 and (slot4 or slot5) and not slot6

		return slot7
	end
end

slot0_0.GetUnitData = function(slot0, slot1)
	assert(slot0.controller.sceneData.giftUnits[slot1], "unit data is nil ." .. slot1)

	return slot0.controller.sceneData.giftUnits[slot1]
end

slot0_0.OnDispose = function(slot0)
	slot0.signInAgency = nil

	slot0:RemoveTimer()
end

return slot0_0
