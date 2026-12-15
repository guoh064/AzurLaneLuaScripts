slot0 = class("CoreNewFrameTemplatePage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot1 = slot0._tf
	slot0.switchBtn = slot1:Find("AD/switch_btn")
	slot0.phases = {
		slot0._tf:Find("AD/switcher/phase1"),
		slot0._tf:Find("AD/switcher/phase2")
	}
	slot0.bar = slot0._tf:Find("AD/switcher/phase2/Image/barContent/bar")
	slot0.cur = slot0._tf:Find("AD/switcher/phase2/Image/step")
	slot0.target = slot0._tf:Find("AD/switcher/phase2/Image/progress")
	slot0.gotTag = slot0._tf:Find("AD/switcher/phase2/Image/got")
end

slot0.OnDataSetting = function(slot0)
	local slot1
	slot0.avatarConfig = pg.activity_event_avatarframe[slot0.activity:getConfig("config_id")]
	slot1 = slot0.avatarConfig.start_time

	if slot1 == "stop" then
		slot0.timeStamp = nil
	else
		slot0.timeStamp = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1)
	end
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.switchBtn, function (slot0)
		if slot0_1.isSwitching then
			return
		end

		slot0_1:Switch(slot0)
	end, SFX_PANEL)
	slot0_1:CheckSwitch2Phase2()

	if not IsNil(slot0_1.gotTag:Find("Text")) then
		setText(slot0_1.gotTag:Find("Text"), i18n("avatarframe_got"))
	end
end

slot0.CheckSwitch2Phase2 = function(slot0)
	slot0.inPhase2 = slot0.timeStamp and pg.TimeMgr.GetInstance():GetServerTime() - slot0.timeStamp > 0

	triggerToggle(slot0.switchBtn, slot0.inPhase2)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0.activity.data1
	slot2 = slot0.avatarConfig.target

	if slot2 < slot1 then
		slot1 = slot2 or slot1
	end

	slot3 = slot1 / slot2

	setText(slot0.cur, slot3 >= 1 and slot1 or slot1)
	setText(slot0.target, "/" .. slot2)
	setFillAmount(slot0.bar, slot3)

	slot4 = slot2 <= slot1
	slot5 = slot0.activity.data2 >= 1

	setActive(slot0.battleBtn, slot0.inPhase2 and not slot4)
	setActive(slot0.getBtn, slot0.inPhase2 and not slot5 and slot4)
	setActive(slot0.gotBtn, slot0.inPhase2 and slot5)
	setActive(slot0.gotTag, slot0.inPhase2 and slot5)
	setActive(slot0.cur, not slot5)
	setActive(slot0.target, not slot5)
end

slot0.Switch = function(slot0_1, slot1)
	local slot3, slot8, slot2_1, slot4_1, slot7_1
	slot0_1.isSwitching = true

	setToggleEnabled(slot0_1.switchBtn, false)

	slot2_1, slot3 = nil

	if slot1 then
		slot3 = slot0_1.phases[2]
		slot2_1 = slot0_1.phases[1]
	else
		slot3 = slot0_1.phases[1]
		slot2_1 = slot0_1.phases[2]
	end

	slot4_1 = GetOrAddComponent(slot2_1, typeof(CanvasGroup))

	slot3:SetAsLastSibling()
	setActive(slot2_1:Find("Image"), false)

	slot7_1 = LeanTween.moveLocal(go(slot2_1), slot3.localPosition, 0.4)

	slot7_1:setOnComplete(System.Action(function ()
		setActive(slot2_1:Find("label"), true)
	end))

	slot7_1 = LeanTween.value(go(slot2_1), 0, 1, 0.4)

	slot7_1:setOnUpdate(System.Action_float(function (slot0)
		slot4_1.alpha = slot0
	end))
	setActive(slot3:Find("Image"), true)

	slot7_1 = GetOrAddComponent(slot3, typeof(CanvasGroup))
	slot8 = LeanTween.value(go(slot3), 0, 1, 0.4)

	slot8:setOnUpdate(System.Action_float(function (slot0)
		slot7_1.alpha = slot0
	end))
	setActive(slot3:Find("label"), false)

	slot8 = LeanTween.moveLocal(go(slot3), slot2_1.localPosition, 0.4)

	slot8:setOnComplete(System.Action(function ()
		slot0_1.isSwitching = nil

		setToggleEnabled(slot0_1.switchBtn, true)
	end))
end

return slot0
