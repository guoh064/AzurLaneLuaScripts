local slot0_0
slot0_0 = class("OtherWorldTempleMediator", import("..base.ContextMediator"))
slot0_0.OPEN_TERMINAL = "OPEN_TERMINAL"
slot0_0.SHOW_CHAR_AWARDS = "SHOW_CHAR_AWARDS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_TERMINAL, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = OtherworldTerminalMediator,
			viewComponent = OtherworldTerminalLayer
		}))
	end)
	slot0_1:bind(slot0_0.SHOW_CHAR_AWARDS, function (slot0, slot1, slot2)
		slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot2)
	end)
end

slot0_0.onUIAvalible = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_OPERATION_DONE,
		ActivityProxy.ACTIVITY_LOTTERY_SHOW_AWARDS,
		GAME.ZERO_HOUR_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		if slot3_1 == ActivityConst.OTHER_WORLD_TERMINAL_LOTTERY_ID then
			slot0.viewComponent:updateActivity()
			slot0.viewComponent:displayTempleCharAward()
		end
	elseif slot2 == ActivityProxy.ACTIVITY_LOTTERY_SHOW_AWARDS then
		slot4 = slot0.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
			if slot3_1.callback then
				slot3_1.callback()
			end
		end)
	elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
		-- Nothing
	end
end

return slot0_0
