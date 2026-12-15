local slot0_0
slot0_0 = class("DeXiQianShaoPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_1.awardTF = slot0_1.bg:Find("switcher/phase2/Image/award")

	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.displayBtn, false)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end, SFX_PANEL)

	slot0_1.step = slot0_1._tf:Find("AD/switcher/phase2/Image/step")
	slot0_1.progress = slot0_1._tf:Find("AD/switcher/phase2/Image/progress")
	slot0_1.switchBtn = slot0_1._tf:Find("AD/switcher/switch_btn")
	slot1 = slot0_1._tf
	slot0_1.bar = slot1:Find("AD/switcher/phase2/Image/bar")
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

slot0_0.Switch = function(slot0_1, slot1)
	local slot2_1, slot5_1
	slot0_1.isSwitching = true
	slot2_1 = GetOrAddComponent(slot0_1.phases[1], typeof(CanvasGroup))

	slot0_1.phases[2]:SetAsLastSibling()
	LeanTween.moveLocal(go(slot0_1.phases[1]), slot0_1.phases[2].localPosition, 0.4):setOnComplete(System.Action(function ()
		setActive(slot0_1.phases[1]:Find("label"), true)
	end))
	LeanTween.value(go(slot0_1.phases[1]), 1, 0, 0.4):setOnUpdate(System.Action_float(function (slot0)
		slot2_1.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		slot2_1.alpha = 1

		setActive(slot0_1.phases[1]:Find("Image"), false)
	end))
	setActive(slot0_1.phases[2]:Find("Image"), true)

	slot5_1 = GetOrAddComponent(slot0_1.phases[2], typeof(CanvasGroup))

	LeanTween.value(go(slot0_1.phases[2]), 0, 1, 0.4):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
	end))
	setActive(slot0_1.phases[2]:Find("label"), false)
	LeanTween.moveLocal(go(slot0_1.phases[2]), slot0_1.phases[1].localPosition, 0.4):setOnComplete(System.Action(function ()
		local slot2
		slot0_1.isSwitching = nil
		slot2 = slot0_1.phases[2]
		slot0_1.phases[2] = slot0_1.phases[1]
		slot0_1.phases[1] = slot2
	end))
	slot0_1:UpdateAwardGot()
end

slot0_0.UpdateAwardGot = function(slot0)
	slot2 = slot0.ptData:CanGetAward()
	slot3 = not slot0.ptData:CanGetNextAward() and slot0.inPhase2

	setActive(slot0.bg:Find("switcher/phase2/got"), slot3)

	if slot3 or slot2 then
		setActive(slot0.battleBtn, false)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot4, slot5, slot6
	slot0_0.super.OnUpdateFlush(slot0)
	setActive(slot0.battleBtn, pg.TimeMgr.GetInstance():inTime(slot0.activity:getConfig("config_client")))
	slot0:UpdateAwardGot()

	slot4, slot5, slot6 = slot0.ptData:GetResProgress()

	setText(slot0.step, slot6 >= 1 and setColorStr(slot4, "#487CFFFF") or slot4)
	setText(slot0.progress, "/" .. slot5)
	setFillAmount(slot0.bar, slot4 / slot5)
end

return slot0_0
