local slot0_0
slot0_0 = class("IslandMapPage", import(".IslandBaseMapPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.timers = {}
end

slot0_0.Flush = function(slot0)
	slot0_0.super.Flush(slot0)

	for slot4, slot5 in pairs(slot0.maps) do
		if slot0:CheckUnlock(slot4) then
			slot0:CheckProductions(slot4)
			slot0:CheckAcceptableTask(slot4)
			slot0:CheckFinishableTask(slot4)
			setActive(slot5:Find("icon"), not isActive(slot5:Find("fetch")) and not isActive(slot5:Find("finish")) and not isActive(slot5:Find("fetch")))
		end
	end
end

slot0_0.OnHide = function(slot0)
	slot0:RemoveAllTimer()
end

slot0_0.CheckAcceptableTask = function(slot0_1, slot1_1)
	(function (slot0)
		SetActive(slot0_1.maps[slot1_1]:Find("fetch"), slot0)
	end)(#getProxy(IslandProxy):GetIsland():GetTaskAgency():GetCanAcceptTasksByMapId(slot1_1) > 0)
end

slot0_0.CheckFinishableTask = function(slot0_1, slot1_1)
	(function (slot0)
		SetActive(slot0_1.maps[slot1_1]:Find("finish"), slot0)
	end)(#getProxy(IslandProxy):GetIsland():GetTaskAgency():GetCanSubmitTasksByMapId(slot1_1) > 0)
end

slot0_0.CheckProductions = function(slot0_1, slot1_1)
	local slot4, slot6, slot2_1
	slot2_1 = function(slot0)
		SetActive(slot0_1.maps[slot1_1]:Find("full"), slot0)
	end

	if slot0_1.timers[slot1_1] then
		slot0_1.timers[slot1_1]:Stop()

		slot0_1.timers[slot1_1] = nil
	end

	slot4 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetMinimumDelegationCompletionTimeByMapId(slot1_1)

	if slot4 < 0 then
		slot2_1(false)

		return
	end

	slot6 = slot4 - pg.TimeMgr.GetInstance():GetServerTime()

	if slot6 <= 0 then
		slot2_1(true)

		return
	end

	slot0_1.timers[slot1_1] = Timer.New(function ()
		slot2_1(true)
	end, slot6, 1)

	slot0_1.timers[slot1_1]:Start()
end

slot0_0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

slot0_0.GoDesc = function(slot0, slot1)
	slot0:OpenPage(IslandMapDescPage, slot1)
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveAllTimer()
end

return slot0_0
