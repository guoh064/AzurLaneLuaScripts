local slot0_0
slot0_0 = class("MonopolyWorldScene", import("..base.BaseUI"))
slot0_0.ON_START = "MonopolyGame:ON_START"
slot0_0.ON_MOVE = "MonopolyGame:ON_MOVE"
slot0_0.ON_TRIGGER = "MonopolyGame:ON_TRIGGER"
slot0_0.ON_AWARD = "MonopolyGame:ON_AWARD"
slot0_0.ON_CLOSE = "MonopolyGame:ON_CLOSE"

slot0_0.getUIName = function(slot0)
	return "MonopolyWorldUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

	slot0_1:bind(MonopolyWorldScene.ON_START, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			cmd = ActivityConst.MONOPOLY_OP_THROW,
			callback = slot2
		})
	end)
	slot0_1:bind(MonopolyWorldScene.ON_MOVE, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			cmd = ActivityConst.MONOPOLY_OP_MOVE,
			callback = slot2
		})
	end)
	slot0_1:bind(MonopolyWorldScene.ON_TRIGGER, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			cmd = ActivityConst.MONOPOLY_OP_TRIGGER,
			callback = slot2
		})
	end)
	slot0_1:bind(MonopolyWorldScene.ON_AWARD, function (slot0)
		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot0_1.activity.id,
			cmd = ActivityConst.MONOPOLY_OP_AWARD
		})
	end)

	slot0_1.gameUI = MonopolyWorldGame.New(slot0_1, findTF(slot0_1._tf, "AD"), slot0_1.event)

	slot0_1.gameUI:firstUpdata(slot0_1.activity)
end

slot0_0.willExit = function(slot0)
	if slot0.gameUI then
		slot0.gameUI:dispose()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.gameUI.inAnimatedFlag then
		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

return slot0_0
