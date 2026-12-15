local slot0_0
slot0_0 = class("SenrankaguraTrainMediator", import("..base.ContextMediator"))
slot0_0.LEVEL_UP = "level up"
slot0_0.GET_REWARD = "get reward"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.LEVEL_UP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SENRANKAGURA_TRAIN_ACT_OP, slot1)
	end)
	slot0_1:bind(slot0_0.GET_REWARD, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SENRANKAGURA_TRAIN_ACT_OP, slot1)
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.SENRANKAGURA_TRAIN_ACT_OP_DONE] = function (slot0, slot1)
			slot0.viewComponent:LevelUp(slot1:getBody())
		end
	}
end

return slot0_0
