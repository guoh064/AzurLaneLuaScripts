local slot0_0
slot0_0 = class("OutPostPtPage", import(".MaoziPtPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.getBtn1 = slot0._tf:Find("AD/switcher/phase2/get_btn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot2, slot4, slot3_1, slot5_1
	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.displayBtn, true)

	slot1 = slot0_1.displayBtn:Find("Image1")
	slot2 = slot0_1.displayBtn:Find("Image2")
	slot3_1, slot4 = slot0_1:GetActTask()

	if slot3_1 then
		slot5_1 = slot3_1:isReceive()
		slot5_1 = slot5_1 and slot4
	end

	setActive(slot1, not slot5_1)
	setActive(slot2, slot5_1)

	if slot3_1 and not slot3_1:isReceive() then
		blinkAni(go(slot1), 0.8, -1, 0.3)
	else
		LeanTween.cancel(go(slot1))
	end

	onButton(slot0_1, slot0_1.displayBtn, function ()
		if slot3_1 and slot3_1:isReceive() and not slot5_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("undermist_tip"))

			return
		end

		if slot3_1 and not slot5_1 then
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
				page = "activity",
				targetId = slot3_1.id
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn1, function ()
		triggerButton(slot0_1.getBtn)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setActive(slot0.getBtn1, slot0.ptData:CanGetAward())
end

slot0_0.GetActTask = function(slot0)
	local slot1, slot2, slot3, slot10, slot11
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.OUTPOST_TASK)

	if not slot1 or slot1:isEnd() then
		return
	end

	slot2 = _.flatten(slot1:getConfig("config_data"))
	slot3 = getProxy(TaskProxy)
	slot4 = nil
	slot5 = false

	for slot9 = #slot2, 1, -1 do
		slot10 = slot2[slot9]
		slot11 = slot3:getTaskById(slot10)
		slot11 = slot11 or slot3:getFinishTaskById(slot10)

		if slot11 then
			slot4 = slot11

			if slot9 == #slot2 then
				slot5 = true
			end

			break
		end
	end

	return slot4, slot5
end

return slot0_0
