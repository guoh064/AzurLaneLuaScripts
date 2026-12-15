slot0 = class("FeastPtCard")
slot1 = 0
slot2 = 1
slot3 = 2

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.binder = slot2
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.indexTxt = slot0._tf:Find("Text"):GetComponent(typeof(Text))
	slot0.lockBtn = slot0._tf:Find("btns/lock")
	slot0.getBtn = slot0._tf:Find("btns/get")
	slot0.gotBtn = slot0._tf:Find("btns/got")
	slot0.award = slot0._tf:Find("award")

	setText(slot0.getBtn:Find("Text"), i18n("feast_task_pt_get"))
	setText(slot0.gotBtn:Find("Text"), i18n("feast_task_pt_got"))
end

slot0.Flush = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot0_1.indexTxt.text = i18n("feast_task_pt_level", slot2_1)
	slot3_1 = slot1_1:GetDrop(slot2_1)

	updateDrop(slot0_1.award, slot3_1)
	onButton(slot0_1.binder, slot0_1.award, function ()
		slot0_1.binder:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot4_1 = slot1_1:GetDroptItemState(slot2_1)

	setActive(slot0_1.lockBtn, slot4_1 == ActivityPtData.STATE_LOCK)
	setActive(slot0_1.getBtn, slot4_1 == ActivityPtData.STATE_CAN_GET)
	setActive(slot0_1.gotBtn, slot4_1 == ActivityPtData.STATE_GOT)
	onButton(slot0_1.binder, slot0_1._tf, function ()
		local slot0
		if slot4_1 == ActivityPtData.STATE_CAN_GET then
			slot0 = slot1_1:GetPtTarget(slot2_1)

			slot0_1.binder:emit(FeastMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot1_1:GetId(),
				arg1 = slot0
			})
		end
	end, SFX_PANEL)
end

slot0.Dispose = function(slot0)
end

return slot0
