local slot0_0
slot0_0 = class("MaoxiV4PtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.battleBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))
	end, SFX_PANEL)
end

return slot0_0
