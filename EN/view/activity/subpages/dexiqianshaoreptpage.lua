slot0 = class("DeXiQianShaoRePtPage", import(".TemplatePage.NewFrameTemplatePage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot1 = slot0._tf
	slot0.switchBtn = slot1:Find("AD/switcher/switch_btn")
	slot0.phases = {
		slot0._tf:Find("AD/switcher/phase1"),
		slot0._tf:Find("AD/switcher/phase2")
	}
	slot0.bar = slot0._tf:Find("AD/switcher/phase2/Image/bar")
	slot0.cur = slot0._tf:Find("AD/switcher/phase2/Image/step")
	slot0.target = slot0._tf:Find("AD/switcher/phase2/Image/progress")
	slot0.gotTag = slot0._tf:Find("AD/switcher/phase2/got")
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

	slot0_1.inPhase2 = slot0_1.timeStamp and pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.timeStamp > 0

	triggerToggle(slot0_1.switchBtn, slot0_1.inPhase2)

	if not IsNil(slot0_1.gotTag:Find("Text")) then
		setText(slot0_1.gotTag:Find("Text"), i18n("avatarframe_got"))
	end
end

return slot0
