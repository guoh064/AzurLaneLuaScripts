local slot0_0
slot0_0 = class("HMSHardyTaskPage", import(".TemplatePage.PassChaptersTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.notGetBtn = slot0.bg:Find("not_get_btn")
	slot0.goHuntBtn = slot0.bg:Find("gohunt_btn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.goHuntBtn, function ()
		slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, pg.activity_const.HMS_Hunter_PT_ID.act_id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.notGetBtn, function ()
		slot0_1:emit(ActivityMediator.BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buildBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = BuildShipScene.PROJECTS.LIGHT
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1 = slot0_1.taskVO
	slot1 = slot1:getConfig("award_display")[1]
	slot2_1 = {
		type = slot1[1],
		id = slot1[2],
		count = slot1[3]
	}

	updateDrop(slot0_1.awardTF, slot2_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_PANEL)

	if slot0_1.step then
		setText(slot0_1.step, slot0_1.taskIndex)
	end

	slot3 = slot0_1.taskVO:getProgress()
	slot4 = slot0_1.taskVO:getConfig("target_num")

	setText(slot0_1.desc, slot0_1.taskVO:getConfig("desc"))
	setText(slot0_1.progress, slot3 .. "/" .. slot4)
	setSlider(slot0_1.slider, 0, slot4, slot3)

	slot5 = slot0_1.taskVO:getTaskStatus()

	setActive(slot0_1.notGetBtn, slot5 == 0)
	setActive(slot0_1.getBtn, slot5 == 1)
	setActive(slot0_1.gotBtn, slot5 == 2)
end

return slot0_0
