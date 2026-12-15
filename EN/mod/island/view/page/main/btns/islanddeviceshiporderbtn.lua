local slot0_0
slot0_0 = class("IslandDeviceShipOrderBtn", import(".IslandDeviceBaseBtn"))
slot0_0.STATES = {
	WAITING = 3,
	FINISHED = 1,
	RUNNING = 2
}

slot0_0.Init = function(slot0)
	slot0_0.super.Init(slot0)

	slot0.statesTF = slot0.unlockTF:Find("states")

	setText(slot0.statesTF:Find("finished/Text"), i18n("island_freight_btn_receive"))
	setText(slot0.statesTF:Find("waiting"), i18n("island_freight_btn_idle"))

	slot0.timeTxt = slot0.statesTF:Find("running/Text"):GetComponent(typeof(Text))
end

slot0_0.FlushDataUI = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = slot0:GetState()

	setActive(slot0.statesTF:Find("finished"), slot1 == slot0_0.STATES.FINISHED)
	setActive(slot0.statesTF:Find("running"), slot1 == slot0_0.STATES.RUNNING)
	setActive(slot0.statesTF:Find("waiting"), slot1 == slot0_0.STATES.WAITING)

	slot3 = slot0.statesTF:GetComponent(typeof(Animation))

	if slot1 == slot0_0.STATES.FINISHED then
		slot3:Play("IslandDeviceUI_shipoderfinished_")
	elseif slot1 == slot0_0.STATES.RUNNING then
		slot3:Play("IslandDeviceUI_shipoderrunning_")
	elseif slot1 == slot0_0.STATES.WAITING then
		slot3:Play("IslandDeviceUI_shipoderwaiting_")
	else
		slot3:Stop()
	end

	slot0:RemoveTimer()

	if slot1 == slot0_0.STATES.RUNNING then
		slot0:AddTimer(slot2)
	end
end

slot0_0.AddTimer = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1:GetEndTime()
	slot0_1.timer = Timer.New(function (slot0, slot1, slot2)
		local slot4
		slot4 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()
		slot0_1.timeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot4)

		if slot4 <= 0 then
			slot0_1:RemoveTimer()
			slot0_1:FlushDataUI()
		end
	end, 1, -1)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.GetState = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = getProxy(IslandProxy)
	slot1 = slot1:GetIsland()
	slot1 = slot1:GetOrderAgency()
	slot2 = underscore.values(slot1:GetShipSlotList())
	slot3 = underscore.detect(slot2, function (slot0)
		return slot0:IsFinished()
	end)

	if slot3 then
		return slot0_0.STATES.FINISHED, slot3
	end

	slot4 = underscore.select(slot2, function (slot0)
		return slot0:IsSubmited() and not slot0:IsFinished()
	end)

	table.sort(slot4, CompareFuncs({
		function (slot0)
			return slot0:GetEndTime()
		end,
		function (slot0)
			return slot0.id
		end
	}))

	if #slot4 > 0 then
		return slot0_0.STATES.RUNNING, slot4[1]
	end

	return slot0_0.STATES.WAITING, nil
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:RemoveTimer()
end

return slot0_0
