local slot0_0
slot0_0 = class("LeMarsReOilPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.progress, (slot3 >= 1 and setColorStr(slot1, "#1EA2ACFF") or slot1) .. "/" .. slot2)
end

return slot0_0
