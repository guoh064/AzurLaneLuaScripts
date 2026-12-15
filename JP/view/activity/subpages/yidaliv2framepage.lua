local slot0_0
slot0_0 = class("YidaliV2framePage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.displayBtn, false)
	setActive(slot0_1.awardTF, false)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end, SFX_PANEL)

	slot0_1.step = slot0_1._tf:Find("AD/switcher/phase2/Image/step")
	slot0_1.progress = slot0_1._tf:Find("AD/switcher/phase2/Image/progress")
	slot0_1.switchBtn = slot0_1._tf:Find("AD/switch_btn")
	slot1 = slot0_1._tf
	slot0_1.bar = slot1:Find("AD/switcher/phase2/Image/barContent/bar")
	slot0_1.phases = {
		slot0_1._tf:Find("AD/switcher/phase1"),
		slot0_1._tf:Find("AD/switcher/phase2")
	}
	slot0_1.inPhase2 = false

	onToggle(slot0_1, slot0_1.switchBtn, function (slot0)
		if slot0_1.isSwitching then
			return
		end

		slot0_1.inPhase2 = slot0

		slot0_1:Switch(slot0)
	end, SFX_PANEL)

	if pg.TimeMgr.GetInstance():inTime(slot0_1.activity:getConfig("config_client")) then
		triggerToggle(slot0_1.switchBtn, true)
	end
end

slot0_0.Switch = function(slot0, slot1)
	local slot8, slot2_1, slot5_1
	slot0.isSwitching = true
	slot2_1 = GetOrAddComponent(slot0.phases[1], typeof(CanvasGroup))

	slot0.phases[2]:SetAsLastSibling()
	setActive(slot0.phases[1]:Find("Image"), false)
	setLocalPosition(go(slot0.phases[1]), slot0.phases[2].localPosition)
	setActive(slot0.phases[1]:Find("label"), true)
	LeanTween.value(go(slot0.phases[1]), 0, 1, 0.4):setOnUpdate(System.Action_float(function (slot0)
		slot2_1.alpha = slot0
	end))
	setActive(slot0.phases[2]:Find("Image"), true)

	slot5_1 = GetOrAddComponent(slot0.phases[2], typeof(CanvasGroup))

	LeanTween.value(go(slot0.phases[2]), 0, 1, 0.4):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
	end))
	setActive(slot0.phases[2]:Find("label"), false)
	setLocalPosition(go(slot0.phases[2]), slot0.phases[1].localPosition)

	slot0.isSwitching = nil
	slot8 = slot0.phases[2]
	slot0.phases[2] = slot0.phases[1]
	slot0.phases[1] = slot8

	slot0:UpdateAwardGot()
end

slot0_0.UpdateAwardGot = function(slot0)
	slot2 = not slot0.ptData:CanGetNextAward() and slot0.inPhase2

	setActive(slot0.bg:Find("switcher/phase2/got"), slot2)
	setActive(slot0.step, not slot2)
	setActive(slot0.progress, not slot2)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot3, slot4, slot5, slot6
	slot0_0.super.OnUpdateFlush(slot0)

	slot3 = pg.TimeMgr.GetInstance():inTime(slot0.activity:getConfig("config_client"))

	setActive(slot0.battleBtn, isActive(slot0.battleBtn) and slot3)
	slot0:UpdateAwardGot()

	slot4, slot5, slot6 = slot0.ptData:GetResProgress()

	setText(slot0.step, slot6 >= 1 and setColorStr(slot4, COLOR_GREEN) or slot4)
	setText(slot0.progress, "/" .. slot5)
	setFillAmount(slot0.bar, slot4 / slot5)
end

return slot0_0
