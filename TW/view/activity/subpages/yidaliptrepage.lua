local slot0_0
slot0_0 = class("YidaliPTRePage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.progresses = slot0.bg:Find("progresses")
	slot0.progress_r = slot0.progresses:Find("progress_r")
	slot0.progress_l = slot0.progresses:Find("progress_l")
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12_1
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
	setText(slot0_1.progress_l, slot8 >= 1 and setColorStr(slot6, COLOR_GREEN) or slot6)
	setText(slot0_1.progress_r, "/" .. slot7)
	setSlider(slot0_1.slider, 0, 1, slot8)

	slot9 = slot0_1.ptData:CanGetAward()
	slot10 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot9 and slot10)
	setActive(slot0_1.getBtn, slot9)
	setActive(slot0_1.gotBtn, not slot10)

	slot12_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot12_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot12_1)
	end, SFX_PANEL)
end

return slot0_0
