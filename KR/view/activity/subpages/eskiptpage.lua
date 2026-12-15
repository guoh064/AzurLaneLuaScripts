local slot0_0
slot0_0 = class("EskiPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.progresses = slot0.bg:Find("progresses")
	slot0.progress_r = slot0.progresses:Find("progress_r")
	slot0.progress_l = slot0.progresses:Find("progress_l")
	slot0.buildBtn = slot0.bg:Find("build_btn")
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot13_1
	slot1 = slot0_1.ptData:getTargetLevel()
	slot2 = slot0_1.activity:getConfig("config_client").story

	if checkExist(slot2, {
		slot1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot2[slot1][1])
	end

	slot3, slot4, slot5 = slot0_1.ptData:GetLevelProgress()
	slot6, slot7, slot8 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.step, slot3 .. "/" .. slot4)
	setText(slot0_1.progress_r, (slot8 >= 1 and setColorStr(slot6, COLOR_GREEN) or slot6) .. "/" .. slot7)
	setSlider(slot0_1.slider, 0, 1, slot8)

	slot10 = slot0_1.ptData:CanGetAward()
	slot11 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot10 and slot11)
	setActive(slot0_1.getBtn, slot10)
	setActive(slot0_1.gotBtn, not slot11)

	slot13_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot13_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot13_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buildBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			projectName = BuildShipScene.PROJECTS.LIGHT
		})
	end, SFX_PANEL)
end

return slot0_0
