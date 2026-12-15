local slot0_0
slot0_0 = class("MainCoreActivityBtn", import(".MainBaseActivityBtn"))

slot0_0.Register = function(slot0)
	slot0_0.super.Register(slot0)
	slot0.event:connect(MainBaseActivityBtn.UPDATED_TIP, handler(slot0, slot0.OnRefreshBtn))
end

slot0_0.GetEventName = function(slot0)
	return "event_core"
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:PickPriortyActAsyn(function (slot0, slot1)
		slot0_1.priority = slot0

		if slot1 > 0 then
			slot0_1.tipTxt.text = slot1
		end

		setActive(slot0_1.tipTr.gameObject, slot1 > 0)
	end)
end

slot0_0.PickPriortyActAsyn = function(slot0_1, slot1_1)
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
	seriesAsync(slot2, function ()
		slot1_1(slot4_1, slot3_1)
	end)
end

slot0_0.CollectActivity = function(slot0)
	local slot3, slot4
	slot3 = 0
	slot4 = nil

	for slot9, slot10 in pairs(getProxy(ActivityProxy):getCorePanelActivities(pg.activity_template[slot0:GetLinkConfig().time[2]].page_core)) do
		if slot10:readyToAchieve() then
			slot3 = slot3 + 1

			if not slot4 or slot4 and slot10.id < slot4.id then
				slot4 = slot10
			end
		end
	end

	return slot3, slot4
end

slot0_0.GetTipImage = function(slot0)
	return "tip_1920"
end

slot0_0.OnRefreshBtn = function(slot0)
	slot0:OnInit()
end

slot0_0.Dispose = function(slot0)
	slot0.event:disconnect(MainBaseActivityBtn.UPDATED_TIP, handler(slot0, slot0.OnRefreshBtn))
	slot0_0.super.Dispose(slot0)
end

return slot0_0
