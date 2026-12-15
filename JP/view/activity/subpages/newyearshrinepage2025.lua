local slot0_0
slot0_0 = class("NewYearShrinePage2025", import(".NewYearShrinePage"))
slot0_0.GO_MINI_GAME_ID = 71

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot0_0.GO_MINI_GAME_ID, {})
	end, SFX_PANEL)
end

return slot0_0
