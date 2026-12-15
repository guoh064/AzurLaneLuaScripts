local slot0_0
slot0_0 = class("CombatLoadMediator", import("..base.ContextMediator"))
slot0_0.FINISH = "CombatLoadMediator:FINISH"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.FINISH, function (slot0, slot1)
		slot0_1.contextData.loadObs = slot1
		slot0_1.contextData.prePause = slot0_1._prePauseBattle

		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.BATTLE, slot0_1.contextData)
	end)
end

slot0_0.remove = function(slot0)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.PAUSE_BATTLE,
		GAME.STOP_BATTLE_LOADING
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.PAUSE_BATTLE then
		slot0._prePauseBattle = true
	elseif slot2 == GAME.STOP_BATTLE_LOADING then
		ys.Battle.BattleResourceManager.GetInstance():Clear()
	end
end

return slot0_0
