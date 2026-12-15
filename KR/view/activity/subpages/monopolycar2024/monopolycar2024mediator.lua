local slot0_0
slot0_0 = class("MonopolyCar2024Mediator", import("view.base.ContextMediator"))
slot0_0.ON_START = "MonopolyCar2024Mediator:ON_START"
slot0_0.ON_MOVE = "MonopolyCar2024Mediator:ON_MOVE"
slot0_0.ON_PICK = "MonopolyCar2024Mediator:ON_PICK"
slot0_0.ON_DIALOGUE = "MonopolyCar2024Mediator:ON_DIALOGUE"
slot0_0.ON_AUTO = "MonopolyCar2024Mediator:ON_AUTO"
slot0_0.ON_TRIGGER = "MonopolyCar2024Mediator:ON_TRIGGER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TRIGGER, function (slot0, slot1, slot2)
		if not slot0_1.viewComponent.gameUI then
			return
		end

		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			cmd = ActivityConst.MONOPOLY_OP_TRIGGER,
			autoFlag = slot0_1.viewComponent.gameUI.autoFlag,
			awardCollector = slot0_1.viewComponent.gameUI.awardCollector,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		if not slot0_1.viewComponent.gameUI then
			return
		end

		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			autoFlag = slot0_1.viewComponent.gameUI.autoFlag,
			awardCollector = slot0_1.viewComponent.gameUI.awardCollector,
			cmd = ActivityConst.MONOPOLY_OP_AUTO
		})
	end)
	slot0_1:bind(slot0_0.ON_PICK, function (slot0, slot1, slot2, slot3)
		if not slot0_1.viewComponent.gameUI then
			return
		end

		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			arg1 = slot2,
			autoFlag = slot0_1.viewComponent.gameUI.autoFlag,
			awardCollector = slot0_1.viewComponent.gameUI.awardCollector,
			cmd = ActivityConst.MONOPOLY_OP_PICK,
			callback = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1, slot2)
		if not slot0_1.viewComponent.gameUI then
			return
		end

		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			autoFlag = slot0_1.viewComponent.gameUI.autoFlag,
			awardCollector = slot0_1.viewComponent.gameUI.awardCollector,
			cmd = ActivityConst.MONOPOLY_OP_THROW,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_MOVE, function (slot0, slot1, slot2)
		if not slot0_1.viewComponent.gameUI then
			return
		end

		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			autoFlag = slot0_1.viewComponent.gameUI.autoFlag,
			awardCollector = slot0_1.viewComponent.gameUI.awardCollector,
			cmd = ActivityConst.MONOPOLY_OP_MOVE,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_DIALOGUE, function (slot0, slot1, slot2)
		if not slot0_1.viewComponent.gameUI then
			return
		end

		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1,
			autoFlag = slot0_1.viewComponent.gameUI.autoFlag,
			awardCollector = slot0_1.viewComponent.gameUI.awardCollector,
			cmd = ActivityConst.MONOPOLY_OP_DIALOGUE,
			arg1 = slot2
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.STORY_UPDATE_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_MONOPOLY then
			slot0.viewComponent:UpdateGame(slot3)
		end
	elseif slot2 == GAME.STORY_UPDATE_DONE then
		slot4 = slot0.viewComponent

		slot4:UpdateStory()

		slot4 = slot0.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3.awards, function ()
		end)
	end
end

return slot0_0
