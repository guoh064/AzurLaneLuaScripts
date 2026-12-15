local slot0_0
slot0_0 = class("TowerClimbingCollectionMediator", import("...base.ContextMediator"))
slot0_0.ON_GET = "TowerClimbingCollectionMediator:ON_GET"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_GET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = 9,
			cmd = MiniGameOPCommand.CMD_SPECIAL_GAME,
			args1 = {
				MiniGameDataCreator.TowerClimbingGameID,
				2,
				slot1
			}
		})
	end)
	slot0_1.viewComponent:SetData(getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.TowerClimbingGameID):clone())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SEND_MINI_GAME_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.SEND_MINI_GAME_OP_DONE and slot3.hubid == 9 and slot3.cmd == MiniGameOPCommand.CMD_SPECIAL_GAME and slot3.argList[1] == MiniGameDataCreator.TowerClimbingGameID and slot3.argList[2] == 2 then
		slot0.viewComponent:SetData(getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.TowerClimbingGameID))
		slot0.viewComponent:OpenBook(slot3.argList[3])
		slot0.viewComponent:UpdateTip()
	end
end

return slot0_0
