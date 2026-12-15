local slot0_0
slot0_0 = class("FranceIconTaskRePage", import("...base.BaseActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.slider = slot0.bg:Find("slider")
	slot0.step = slot0.bg:Find("step")
	slot0.progress = slot0.bg:Find("progress")
	slot0.displayBtn = slot0.bg:Find("display_btn")
	slot0.awardTF = slot0.bg:Find("award")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
end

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
	slot0_1.switchBtn = slot0_1._tf:Find("AD/switcher/switch_btn")
	slot0_1.bar = slot0_1._tf:Find("AD/switcher/phase2/Image/barContent/bar")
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

	slot1 = pg.activity_event_avatarframe[slot0_1.activity:getConfig("config_id")].start_time
	slot0_1.inTime = pg.TimeMgr.GetInstance():GetServerTime() - pg.TimeMgr.GetInstance():Table2ServerTime({
		year = slot1[1][1],
		month = slot1[1][2],
		day = slot1[1][3],
		hour = slot1[2][1],
		min = slot1[2][2],
		sec = slot1[2][3]
	}) > 0

	setActive(slot0_1.battleBtn, isActive(slot0_1.battleBtn) and slot0_1.inTime)

	if slot0_1.inTime then
		triggerToggle(slot0_1.switchBtn, true)
	end
end

slot0_0.Switch = function(slot0_1, slot1)
	local slot6, slot7, slot2_1, slot5_1
	slot0_1.isSwitching = true
	slot2_1 = GetOrAddComponent(slot0_1.phases[1], typeof(CanvasGroup))
	slot5_1 = slot0_1.phases[2]

	slot5_1:SetAsLastSibling()

	slot6 = slot0_1.phases[1]

	setActive(slot6:Find("Image"), false)

	slot5_1 = LeanTween.moveLocal(go(slot0_1.phases[1]), slot0_1.phases[2].localPosition, 0.4)

	slot5_1:setOnComplete(System.Action(function ()
		setActive(slot0_1.phases[1]:Find("label"), true)
	end))

	slot5_1 = LeanTween.value(go(slot0_1.phases[1]), 0, 1, 0.4)

	slot5_1:setOnUpdate(System.Action_float(function (slot0)
		slot2_1.alpha = slot0
	end))

	slot6 = slot0_1.phases[2]

	setActive(slot6:Find("Image"), true)

	slot5_1 = GetOrAddComponent(slot0_1.phases[2], typeof(CanvasGroup))
	slot6 = LeanTween.value(go(slot0_1.phases[2]), 0, 1, 0.4)

	slot6:setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
	end))

	slot7 = slot0_1.phases[2]

	setActive(slot7:Find("label"), false)

	slot6 = LeanTween.moveLocal(go(slot0_1.phases[2]), slot0_1.phases[1].localPosition, 0.4)

	slot6:setOnComplete(System.Action(function ()
		local slot2
		slot0_1.isSwitching = nil
		slot2 = slot0_1.phases[2]
		slot0_1.phases[2] = slot0_1.phases[1]
		slot0_1.phases[1] = slot2
	end))
	slot0_1:UpdateAwardGot()
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_PANEL)
end

slot0_0.UpdateAwardGot = function(slot0)
	setActive(slot0._tf:Find("AD/switcher/phase2/got"), slot0.activity.data2 >= 1)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot2, slot3, slot5, slot6, slot9
	slot1 = slot0.activity

	setActive(slot0.battleBtn, isActive(slot0.battleBtn) and slot0.inTime)
	slot0:UpdateAwardGot()

	slot2 = slot0.activity.data1
	slot3 = pg.activity_event_avatarframe[slot0.activity:getConfig("config_id")].target

	if slot3 < slot2 then
		slot2 = slot3
	end

	setText(slot0.step, slot2 / slot3 >= 1 and setColorStr(slot2, "#487CFFFF") or slot2)
	setText(slot0.progress, "/" .. slot3)
	setFillAmount(slot0.bar, slot2 / slot3)

	slot5 = slot3 <= slot2
	slot6 = slot0.activity.data2 >= 1
	slot9 = not slot6 and not slot5 and slot0.inTime

	setActive(slot0.battleBtn, slot9)
	setActive(slot0.getBtn, slot5 and not slot6)
	setActive(slot0.gotBtn, slot6)
end

return slot0_0
