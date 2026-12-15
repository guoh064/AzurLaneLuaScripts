local slot0_0
slot0_0 = class("MabuerheideshengdanPermanentPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

return slot0_0
