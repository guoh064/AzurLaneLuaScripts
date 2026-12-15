local slot0_0
slot0_0 = class("TowerClimbingMediator", import("...base.ContextMediator"))
slot0_0.ON_FINISH = "TowerClimbingMediator:ON_FINISH"
slot0_0.ON_MODIFY_DATA = "TowerClimbingMediator:ON_MODIFY_DATA"
slot0_0.ON_COLLECTION = "TowerClimbingMediator:ON_COLLECTION"
slot0_0.ON_RECORD_MAP_SCORE = "TowerClimbingMediator:ON_RECORD_MAP_SCORE"

slot0_0.register = function(slot0_1)
	local slot1
	slot0_1:bind(slot0_0.ON_RECORD_MAP_SCORE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = 9,
			cmd = MiniGameOPCommand.CMD_SPECIAL_GAME,
			args1 = {
				MiniGameDataCreator.TowerClimbingGameID,
				4,
				slot2,
				slot1
			}
		})
	end)
	slot0_1:bind(slot0_0.ON_COLLECTION, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = TowerClimbingCollectionLayer,
			mediator = TowerClimbingCollectionMediator
		}))
	end)
	slot0_1:bind(slot0_0.ON_FINISH, function (slot0, slot1, slot2, slot3)
		if slot3 < slot1 then
			slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = 9,
				cmd = MiniGameOPCommand.CMD_SPECIAL_GAME,
				args1 = {
					MiniGameDataCreator.TowerClimbingGameID,
					3,
					slot1,
					slot2
				}
			})
		end

		if getProxy(MiniGameProxy):GetHubByGameId(MiniGameDataCreator.TowerClimbingGameID).count <= 0 then
			return
		end

		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = 9,
			cmd = MiniGameOPCommand.CMD_COMPLETE,
			args1 = {},
			id = MiniGameDataCreator.TowerClimbingGameID
		})
	end)
	slot0_1:bind(slot0_0.ON_MODIFY_DATA, function (slot0, slot1)
		slot0_1:sendNotification(GAME.MODIFY_MINI_GAME_DATA, {
			id = MiniGameDataCreator.TowerClimbingGameID,
			map = slot1
		})
	end)

	slot1 = getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.TowerClimbingGameID)

	if slot1 and not slot1:GetRuntimeData("isInited") then
		slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = 9,
			cmd = MiniGameOPCommand.CMD_SPECIAL_GAME,
			args1 = {
				MiniGameDataCreator.TowerClimbingGameID,
				1
			}
		})
	else
		slot0_1.viewComponent:Start()
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SEND_MINI_GAME_OP_DONE,
		GAME.REMOVE_LAYERS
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
			end
		})
		slot0_1.viewComponent:OnSendMiniGameOPDone(slot3_1)
	elseif slot2 == GAME.REMOVE_LAYERS and slot3_1.context.mediator == TowerClimbingCollectionMediator then
		slot0_1.viewComponent:UpdateTip()
	end
end

return slot0_0
