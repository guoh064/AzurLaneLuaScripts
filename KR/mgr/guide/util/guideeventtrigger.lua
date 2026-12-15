slot0 = class("GuideEventTrigger")

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	pg.DelegateInfo.New(slot0)

	slot6 = nil

	if slot1 == GuideFindUIStep.TRIGGER_TYPE_BUTTON then
		slot6 = slot0:HandleBtnTrigger(slot2, slot3, slot5)
	elseif slot1 == GuideFindUIStep.TRIGGER_TYPE_TOGGLE then
		slot6 = slot0:HandleToggleTrigger(slot2, slot3, slot4, slot5)
	elseif slot1 == GuideFindUIStep.EVENT_TYPE_CLICK then
		slot6 = slot0:HandleClickTrigger(slot2, slot3, slot5)
	elseif slot1 == GuideFindUIStep.EVENT_TYPE_STICK then
		slot6 = slot0:HandleStickTrigger(slot2, slot3, slot5)
	elseif slot1 == GuideFindUIStep.SHOW_UI then
		slot6 = slot0:HandleShowUITrigger(slot2, slot3, slot5)
	elseif slot1 == GuideFindUIStep.TRIGGER_TYPE_BUTTONEX then
		slot6 = slot0:HandleBtnExTrigger(slot2, slot3, slot4, slot5)
	elseif slot1 == GuideFindUIStep.SNAP_PAGE then
		slot6 = slot0:HandleSnapPageTrigger(slot2, slot3, slot4, slot5)
	elseif slot1 == GuideFindUIStep.EVENT_TYPE_EVT_CLICK then
		slot6 = slot0:HandleEvtClickTrigger(slot2, slot3, slot5)
	end

	slot0.trigger = slot6
end

slot0.Trigger = function(slot0)
	if slot0.trigger then
		slot0.trigger(true)
	end
end

slot0.HandleSnapPageTrigger = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot5, slot6
	slot5 = slot4_1
	slot6 = slot4_1

	if slot3 == -1 then
		slot5 = nil
	end

	if slot3 == 1 then
		slot6 = nil
	end

	addSlip(SLIP_TYPE_HRZ, slot1, slot5, slot6)

	return function ()
		slot4_1()
	end
end

slot0.HandleBtnTrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot4
	slot4 = function()
		if IsNil(slot2_1) then
			return
		end

		triggerButton(slot2_1)
		slot3_1()
	end

	onButton(slot0, slot1, slot4, SFX_PANEL)

	return slot4
end

slot0.HandleBtnExTrigger = function(slot0, slot1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = function()
		if IsNil(slot2_1) then
			return
		end

		slot3_1()
		slot4_1()
	end

	onButton(slot0, slot1, slot5, SFX_PANEL)

	return slot5
end

slot0.HandleToggleTrigger = function(slot0, slot1, slot2_1, slot3, slot4_1)
	local slot5
	slot5 = function(slot0)
		if IsNil(slot2_1) then
			return
		end

		slot4_1()
		triggerToggle(slot2_1, slot0)
	end

	onToggle(slot0, slot1, slot5, SFX_PANEL)

	return slot5
end

slot0.HandleClickTrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot5, slot6, slot4_1
	slot4_1 = slot2_1:GetComponent(typeof(EventTriggerListener))

	slot5 = function(slot0, slot1)
		slot3_1()

		if not IsNil(slot2_1) then
			slot4_1:OnPointerUp(slot1)
		end
	end

	slot6 = slot1:GetComponent(typeof(EventTriggerListener))

	slot6:AddPointDownFunc(function (slot0, slot1)
		if not IsNil(slot2_1) then
			slot4_1:OnPointerDown(slot1)
		end
	end)
	slot6:AddPointUpFunc(slot5)

	return slot5
end

slot0.HandleEvtClickTrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot5, slot6, slot4_1
	slot4_1 = slot2_1:GetComponent(typeof(EventTriggerListener))

	slot5 = function(slot0, slot1)
		slot3_1()

		if not IsNil(slot2_1) then
			slot4_1:OnPointerUp(slot1)
		end
	end

	slot6 = slot1:GetComponent(typeof(EventTriggerListener))

	slot6:AddPointDownFunc(function (slot0, slot1)
		if not IsNil(slot2_1) then
			slot4_1:OnPointerClick(slot1)
		end
	end)
	slot6:AddPointUpFunc(slot5)

	return slot5
end

slot0.HandleStickTrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot4
	slot4 = function(slot0, slot1)
		if IsNil(slot2_1) then
			return
		end

		slot3_1()
	end

	GetOrAddComponent(slot1, typeof(EventTriggerListener)):AddPointDownFunc(slot4)

	return slot4
end

slot0.HandleShowUITrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot4
	slot4 = function(slot0, slot1)
		if IsNil(slot2_1) then
			return
		end

		slot3_1()
	end

	GetOrAddComponent(slot1, typeof(EventTriggerListener)):AddPointUpFunc(slot4)

	return slot4
end

slot0.Clear = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
