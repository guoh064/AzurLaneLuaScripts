slot0 = class("FrameReTemplatePage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot0.bar = slot0.bg:Find("frame/bar")
	slot0.step = slot0.bg:Find("frame/step")
	slot0.progress = slot0.bg:Find("frame/progress")
	slot0.frameGot = slot0.bg:Find("frame/got")
end

slot0.OnDataSetting = function(slot0)
	slot0.avatarConfig = pg.activity_event_avatarframe[slot0.activity:getConfig("config_id")]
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
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0.activity.data1
	slot2 = slot0.avatarConfig.target

	if slot2 < slot1 then
		slot1 = slot2 or slot1
	end

	slot3 = slot1 / slot2

	setText(slot0.step, slot3 >= 1 and setColorStr(slot1, COLOR_GREEN) or slot1)
	setText(slot0.progress, "/" .. slot2)
	setFillAmount(slot0.bar, slot3)

	slot4 = slot2 <= slot1
	slot5 = slot0.activity.data2 >= 1

	setActive(slot0.battleBtn, not slot4)
	setActive(slot0.getBtn, not slot5 and slot4)
	setActive(slot0.gotBtn, slot5)
	setActive(slot0.frameGot, slot5)
end

return slot0
