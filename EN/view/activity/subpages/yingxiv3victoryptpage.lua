local slot0_0
slot0_0 = class("YingxiV3VictoryPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetLevelProgress()
	slot4, slot5, slot6 = slot0.ptData:GetResProgress()

	setText(slot0.step, slot1)
	setText(slot0.progress, (slot6 >= 1 and setColorStr(slot4, COLOR_GREEN) or setColorStr(slot4, "#e7dfc7")) .. "/" .. slot5)
end

return slot0_0
