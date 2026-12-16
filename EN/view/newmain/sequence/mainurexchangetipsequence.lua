local slot0_0
slot0_0 = class("MainURExchangeTipSequence")
slot0_0.ACTIVITY_ID = {
	51217
}
slot0_0.REMAIN_TIME = 259200
slot0_0.FORMAL_SHIP_STAGE = 7
slot0_0.isTip = false

slot0_0.Execute = function(slot0, slot1)
	if slot0_0.isTip or not slot0:ShouldTip() then
		slot1()

		return
	end

	slot0_0.isTip = true

	slot0:ShowMsgBox(slot1)
end

slot0_0.ShouldTip = function(slot0)
	local slot6
	if slot0:HasFormalShip() then
		return false
	end

	for slot4, slot5 in ipairs(slot0_0.ACTIVITY_ID) do
		slot6 = getProxy(ActivityProxy):getActivityById(slot5)

		if slot0:IsInRemainTime(slot6) and not slot0:IsReachStage(slot6) then
			return true
		end
	end

	return false
end

slot0_0.IsInRemainTime = function(slot0, slot1)
	local slot2
	if not slot1 or slot1:isEnd() then
		return false
	end

	if not slot1.stopTime or slot1.stopTime <= 0 then
		return false
	end

	slot2 = slot1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

	return slot2 > 0 and slot2 <= slot0_0.REMAIN_TIME
end

slot0_0.IsReachStage = function(slot0, slot1)
	return slot0_0.FORMAL_SHIP_STAGE <= ActivityPtData.New(slot1):GetLevel()
end

slot0_0.HasFormalShip = function(slot0)
	local slot1
	slot1 = pg.gameset.special_npc_flag.key_value
	slot5 = slot1

	for slot5, slot6 in ipairs(getProxy(BayProxy):findShipsByGroup(slot5)) do
		if not slot6:isActivityNpc() then
			return true
		end
	end

	return false
end

slot0_0.ShowMsgBox = function(slot0_1, slot1_1)
	local slot2
	slot0_1.page = BlackSunURExchangeMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	slot2 = slot0_1.page

	slot2:ExecuteAction("Show", function ()
		slot0_1:Clear()
		slot1_1()
	end)
end

slot0_0.Clear = function(slot0)
	if slot0.page then
		slot0.page:Destroy()

		slot0.page = nil
	end
end

slot0_0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0_0
