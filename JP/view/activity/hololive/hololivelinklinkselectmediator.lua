local slot0_0
slot0_0 = class("HoloLiveLinkLinkSelectMediator", import("view.base.ContextMediator"))
slot0_0.HUB_ID = 3

slot0_0.register = function(slot0)
	slot0:BindEvent()
	slot0:requestDataFromServer()
end

slot0_0.requestDataFromServer = function(slot0)
	local slot1
	slot1 = pg.ConnectionMgr.GetInstance()

	slot1:Send(26101, {
		type = MiniGameRequestCommand.REQUEST_HUB_DATA
	}, 26102, function (slot0)
		local slot1
		slot1 = getProxy(MiniGameProxy)

		for slot5, slot6 in ipairs(slot0.hubs) do
			if slot6.id == slot0_0.HUB_ID then
				slot1:UpdataHubData(slot6)
			end
		end
	end)
end

slot0_0.BindEvent = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		MiniGameProxy.ON_HUB_DATA_UPDATE,
		GAME.SEND_MINI_GAME_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == MiniGameProxy.ON_HUB_DATA_UPDATE then
		if slot3_1.id == HoloLiveLinkLinkSelectScene.HOLOLIVE_LINKGAME_HUB_ID then
			slot0_1.viewComponent:updateData()
			slot0_1.viewComponent:updateUI()
		end
	elseif slot2 == GAME.SEND_MINI_GAME_OP_DONE and slot3_1.cmd == MiniGameOPCommand.CMD_ULTIMATE then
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
				slot0_1.viewComponent:updateData()
				slot0_1.viewComponent:updateUI()
			end
		})
	end
end

return slot0_0
