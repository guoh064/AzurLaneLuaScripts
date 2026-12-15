local slot0_0
slot0_0 = class("CommanderHomeMediator", import("...base.ContextMediator"))
slot0_0.ON_CLEAN = "CommanderHomeMediator:ON_CLEAN"
slot0_0.ON_FEED = "CommanderHomeMediator:ON_FEED"
slot0_0.ON_PLAY = "CommanderHomeMediator:ON_PLAY"
slot0_0.ON_SEL_COMMANDER = "CommanderHomeMediator:ON_SEL_COMMANDER"
slot0_0.ON_CHANGE_STYLE = "CommanderHomeMediator:ON_CHANGE_STYLE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CLEAN, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_CATTERY_OP, {
			op = 1
		})
	end)
	slot0_1:bind(slot0_0.ON_FEED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_CATTERY_OP, {
			op = 2
		})
	end)
	slot0_1:bind(slot0_0.ON_PLAY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_CATTERY_OP, {
			op = 3
		})
	end)
	slot0_1:bind(slot0_0.ON_SEL_COMMANDER, function (slot0, slot1, slot2, slot3, slot4)
		slot3 = defaultValue(slot3, true)

		slot0_1:sendNotification(GAME.PUT_COMMANDER_IN_CATTERY, {
			id = slot1,
			commanderId = slot2,
			tip = slot3,
			callback = slot4
		})
	end)
	slot0_1:bind(slot0_0.ON_CHANGE_STYLE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.COMMANDER_CHANGE_CATTERY_STYLE, {
			id = slot1,
			styleId = slot2
		})
	end)
	slot0_1.viewComponent:SetHome(getProxy(CommanderProxy):GetCommanderHome())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PUT_COMMANDER_IN_CATTERY_DONE,
		GAME.COMMANDER_CHANGE_CATTERY_STYLE_DONE,
		GAME.COMMANDER_CATTERY_OP_DONE,
		GAME.ZERO_HOUR_OP_DONE,
		GAME.CALC_CATTERY_EXP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.PUT_COMMANDER_IN_CATTERY_DONE then
		slot0_1.viewComponent:OnCatteryUpdate(slot3_1.id)
	elseif slot2 == GAME.COMMANDER_CHANGE_CATTERY_STYLE_DONE then
		slot0_1.viewComponent:OnCatteryStyleUpdate(slot3_1.id)
	elseif slot2 == GAME.COMMANDER_CATTERY_OP_DONE then
		slot0_1.viewComponent.forbiddenClose = true

		seriesAsync({
			function (slot0)
				slot0_1.viewComponent:OnCatteryOPDone()
				slot0_1.viewComponent:OnOpAnimtion(slot3_1.cmd, slot3_1.opCatteries, slot0)
			end,
			function (slot0)
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, slot0)

				slot0_1.viewComponent.forbiddenClose = false
			end,
			function (slot0)
				local slot1
				slot1 = slot3_1.cmd

				slot0_1.viewComponent:OnDisplayAwardDone(slot3_1)
			end
		})
	elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0_1.viewComponent:OnZeroHour()
	elseif slot2 == GAME.CALC_CATTERY_EXP_DONE then
		slot0_1.viewComponent:OnCommanderExpChange(slot3_1.commanderExps)
	end
end

return slot0_0
