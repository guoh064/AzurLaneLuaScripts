local slot0_0
slot0_0 = class("YingxiV3FrameRePage", import(".TemplatePage.NewFrameTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.battleBtn = slot0.bg:Find("btn/battle_btn")
	slot0.getBtn = slot0.bg:Find("btn/get_btn")
	slot0.gotBtn = slot0.bg:Find("btn/got_btn")
	slot0.bar = slot0.bg:Find("barContent/bar")
	slot0.cur = slot0.bg:Find("progress/cur")
	slot0.target = slot0.bg:Find("progress/target")
	slot0.gotTag = slot0.bg:Find("tag/got")
	slot0.getTag = slot0.bg:Find("tag/get")
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_PANEL)

	slot0_1.inPhase2 = slot0_1.timeStamp and pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.timeStamp > 0
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setActive(slot0.getTag, slot0.inPhase2 and not (slot0.activity.data2 >= 1) and slot0.avatarConfig.target <= slot0.activity.data1)
end

return slot0_0
