local slot0_0
slot0_0 = class("ShenshengxvmuPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.displayBtn, false)
	setActive(slot0_1.awardTF, false)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot3, slot5, slot6, slot7
	slot0_0.super.OnUpdateFlush(slot0)

	slot3 = pg.TimeMgr.GetInstance():inTime(slot0.activity:getConfig("config_client"))

	setActive(slot0.battleBtn, isActive(slot0.battleBtn) and slot3)
	setActive(slot0.bg:Find("got"), not slot0.ptData:CanGetNextAward())

	slot5, slot6, slot7 = slot0.ptData:GetResProgress()

	setText(slot0.step, slot7 >= 1 and setColorStr(slot5, COLOR_GREEN) or slot5)
	setText(slot0.progress, "/" .. slot6)
end

return slot0_0
