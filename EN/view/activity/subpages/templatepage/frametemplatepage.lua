slot0 = class("FrameTemplatePage", import("view.base.BaseActivityPage"))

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
	slot0.step = slot0._tf:Find("AD/switcher/phase2/Image/step")
	slot0.progress = slot0._tf:Find("AD/switcher/phase2/Image/progress")
end

slot0.OnDataSetting = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0.OnFirstFlush = function(slot0_1)
	local slot2
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3
		slot0 = {}
		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getData()

		if slot1.type == DROP_TYPE_RESOURCE and slot1.id == PlayerConst.ResGold and slot3:GoldMax(slot1.count) then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("gold_max_tip_title") .. i18n("award_max_warning"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})
		end)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.switchBtn, function (slot0)
		if slot0_1.isSwitching then
			return
		end

		slot0_1.inPhase2 = slot0

		slot0_1:Switch(slot0)
	end, SFX_PANEL)

	slot2 = pg.TimeMgr.GetInstance():inTime(slot0_1.activity:getConfig("config_client"))

	setActive(slot0_1.battleBtn, slot2)

	slot0_1.inPhase2 = slot2

	if slot2 then
		triggerToggle(slot0_1.switchBtn, true)
	end
end

slot0.OnUpdateFlush = function(slot0)
	local slot2
	slot2 = slot0.ptData:CanGetNextAward()

	setActive(slot0.getBtn, slot0.ptData:CanGetAward())
	setActive(slot0.gotBtn, not slot2)

	slot3, slot4, slot5 = slot0.ptData:GetResProgress()

	setText(slot0.step, slot5 >= 1 and setColorStr(slot3, COLOR_GREEN) or slot3)
	setText(slot0.progress, "/" .. slot4)
	setFillAmount(slot0.bar, slot3 / slot4)
	slot0:UpdateAwardGot()
end

slot0.Switch = function(slot0_1, slot1)
	local slot2_1, slot5_1
	slot0_1.isSwitching = true
	slot2_1 = GetOrAddComponent(slot0_1.phases[1], typeof(CanvasGroup))

	slot0_1.phases[2]:SetAsLastSibling()
	setActive(slot0_1.phases[1]:Find("Image"), false)
	LeanTween.moveLocal(go(slot0_1.phases[1]), slot0_1.phases[2].localPosition, 0.4):setOnComplete(System.Action(function ()
		setActive(slot0_1.phases[1]:Find("label"), true)
	end))
	LeanTween.value(go(slot0_1.phases[1]), 0, 1, 0.4):setOnUpdate(System.Action_float(function (slot0)
		slot2_1.alpha = slot0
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

slot0.UpdateAwardGot = function(slot0)
	slot2 = not slot0.ptData:CanGetNextAward() and slot0.inPhase2

	setActive(slot0.bg:Find("switcher/phase2/got"), slot2)

	if slot2 then
		setActive(slot0.battleBtn, false)
	end
end

slot0.OnDestroy = function(slot0)
end

return slot0
