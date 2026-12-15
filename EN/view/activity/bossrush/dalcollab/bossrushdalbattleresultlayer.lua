local slot0_0
slot0_0 = class("BossRushDALBattleResultLayer", import("..BossRushBattleResultLayer"))

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3
	slot0_0.super.didEnter(slot0_1)

	slot2 = slot0_1.rightBottomPanel

	removeOnButton(slot2:Find("confirmBtn"))

	slot3 = slot0_1.rightBottomPanel

	onButton(slot0_1, slot3:Find("confirmBtn"), function ()
		slot0_1:emit(BossRushDALBattleResultMediator.ON_SETTLE)
	end, SFX_PANEL)
end

return slot0_0
