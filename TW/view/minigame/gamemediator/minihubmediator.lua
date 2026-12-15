local slot0_0
slot0_0 = class("MiniHubMediator", import("..BaseMiniGameMediator"))

slot0_0.register = function(slot0)
	slot0_0.super.register(slot0)
	slot0.viewComponent:SetExtraData({})
end

slot0_0.OnMiniGameOPeration = function(slot0, slot1, slot2)
	slot0:sendNotification(GAME.SEND_MINI_GAME_OP, {
		hubid = slot0.miniGameProxy:GetHubByGameId(slot0.miniGameId).id,
		cmd = slot1,
		args1 = slot2
	})
end

slot0_0.OnMiniGameSuccess = function(slot0, slot1)
	local slot2
	if slot0.gameRoomData then
		if slot0.gameRoonCoinCount and slot0.gameRoonCoinCount == 0 then
			return
		end

		slot0:sendNotification(GAME.GAME_ROOM_SUCCESS, {
			roomId = slot0.gameRoomData.id,
			times = slot0.gameRoonCoinCount or 1,
			score = slot1
		})
	else
		slot2 = slot0.miniGameProxy:GetHubByGameId(slot0.miniGameId)

		if slot2.count <= 0 then
			return
		end

		slot3 = nil

		slot0:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot2.id,
			cmd = MiniGameOPCommand.CMD_COMPLETE,
			args1 = slot1 and type(slot1) == "table" and slot1 or {
				slot1
			},
			id = slot0.miniGameId
		})
	end
end

slot0_0.OnMiniGameFailure = function(slot0, slot1)
end

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = {
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}

	table.insertto(slot1, slot0_0.super.listNotificationInterests(slot0))

	return slot1
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot0_0.super.handleNotification(slot0, slot1)

	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)

		if slot0.viewComponent.ShowTask then
			slot0.viewComponent:ShowTask()
		end
	elseif slot2 == GAME.SEND_MINI_GAME_OP_DONE and slot0.viewComponent.OnSendMiniGameOPDoneShrine then
		slot0.viewComponent:OnSendMiniGameOPDoneShrine()
	end
end

return slot0_0
