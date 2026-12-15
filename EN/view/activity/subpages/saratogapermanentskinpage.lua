local slot0_0
slot0_0 = class("SaratogaPermanentSkinPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)

	slot1, slot2, slot3 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progress, setColorStr(slot1, "#FF8DB5") .. "/" .. slot2)
	setText(slot0_1.bg:Find("Text"), i18n("activity_kill"))
end

return slot0_0
