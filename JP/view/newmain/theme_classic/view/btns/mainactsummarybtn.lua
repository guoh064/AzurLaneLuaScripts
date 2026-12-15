slot0 = class("MainActSummaryBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_all"
end

slot0.GetTipImage = function(slot0)
	return "tip_1920"
end

slot0.GetActivityID = function(slot0)
	return nil
end

slot0.OnInit = function(slot0_1)
	slot0_1:PickPriortyActAsyn(function (slot0, slot1)
		slot0_1.priority = slot0

		if slot1 > 0 then
			slot0_1.tipTxt.text = slot1
		end

		setActive(slot0_1.tipTr.gameObject, slot1 > 0)
	end)
end

slot0.PickPriortyActAsyn = function(slot0_1, slot1_1)
	local slot2, slot3_1, slot4_1
	slot2 = {}
	slot3_1 = 0
	slot4_1 = nil

	table.insert(slot2, function (slot0)
		local slot1
		slot1, slot4_1 = slot0_1:CollectActivity()
		slot3_1 = slot3_1 + slot1

		onNextTick(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot3_1 = slot3_1 + slot0_1:CollectActEntrance()

		onNextTick(slot0)
	end)
	seriesAsync(slot2, function ()
		slot1_1(slot4_1, slot3_1)
	end)
end

slot0.CollectActivity = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = nil

	for slot7, slot8 in pairs(getProxy(ActivityProxy):getPanelActivities()) do
		if slot8:readyToAchieve() then
			slot1 = slot1 + 1

			if not slot2 or slot2 and slot8.id < slot2.id then
				slot2 = slot8
			end
		end
	end

	return slot1, slot2
end

slot0.CollectActEntrance = function(slot0)
	slot1 = 0

	return #_.filter(ActivityMainScene.GetOnShowEntranceData(), function (slot0)
		return slot0.isTip and slot0.isTip()
	end)
end

slot0.CustomOnClick = function(slot0)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CARD_TOWER_MODE_SELECT)
end

return slot0
