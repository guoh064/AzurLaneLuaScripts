local slot0, slot1_0
slot0 = class("StarSeaPtPage", import(".TemplatePage.PtTemplatePage"))
slot1_0 = "#CCB5FF"

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9_1
	slot1 = slot0_1.ptData:getTargetLevel()
	slot2 = slot0_1.activity:getConfig("config_client").story

	if checkExist(slot2, {
		slot1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot2[slot1][1])
	end

	if slot0_1.step then
		slot3, slot4, slot5 = slot0_1.ptData:GetLevelProgress()

		setText(slot0_1.step, setColorStr(slot3, slot1_0) .. "/" .. slot4)
	end

	slot3, slot4, slot5 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progress, (slot5 >= 1 and setColorStr(slot3, slot1_0) or slot3) .. "/" .. slot4)
	setSlider(slot0_1.slider, 0, 1, slot5)

	slot6 = slot0_1.ptData:CanGetAward()
	slot7 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot6 and slot7)
	setActive(slot0_1.getBtn, slot6)
	setActive(slot0_1.gotBtn, not slot7)

	slot9_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot9_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot9_1)
	end, SFX_PANEL)
end

return slot0
