local slot0_0
slot0_0 = class("NewYearFestivalMediator", import("..TemplateMV.BackHillMediatorTemplate"))
slot0_0.MINIGAME_OPERATION = "MINIGAME_OPERATION"
slot0_0.ON_OPEN_PILE_SIGNED = "ON_OPEN_PILE_SIGNED"

slot0_0.BindEvent = function(slot0_1)
	slot0_0.super.BindEvent(slot0_1)
	slot0_1:bind(slot0_0.ON_OPEN_PILE_SIGNED, function ()
		slot0_1:addSubLayers(Context.New({
			viewComponent = PileGameSignedLayer,
			mediator = PileGameSignedMediator
		}))
	end)
	slot0_1:bind(slot0_0.MINIGAME_OPERATION, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1,
			cmd = slot2,
			args1 = slot3
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SEND_MINI_GAME_OP_DONE,
		ActivityProxy.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.SEND_MINI_GAME_OP_DONE then
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot3_1.awards

				if #slot1 > 0 then
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot1, slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1.viewComponent:UpdateView()
			end
		})
		slot0_1:OnSendMiniGameOPDone(slot3_1)
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot0_1.viewComponent:UpdateView()
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	slot2 = slot1.argList
	slot4 = slot2[2]

	if slot2[1] == 3 and slot4 == 1 then
		slot0.viewComponent:UpdateView()
	end
end

return slot0_0
