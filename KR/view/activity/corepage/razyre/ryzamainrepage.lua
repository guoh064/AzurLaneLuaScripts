local slot0_0
slot0_0 = class("RyzaMainRePage", import("view.activity.CorePage.CorePreviewTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1 = slot0_1.btnList
	slot0_1.gameBtn = slot1:Find("activity")
	slot1 = slot0_1.btnList
	slot0_1.fightBtn = slot1:Find("fight")
	slot1 = slot0_1.btnList
	slot0_1.shopBtn = slot1:Find("shop")

	onButton(slot0_1, slot0_1.gameBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 43)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.fightBtn, function ()
		slot0_1:emit(ActivityMediator.SKIP_ACTIVITY_MAP, 50042)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
			actId = 50052,
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end, SFX_PANEL)
end

return slot0_0
