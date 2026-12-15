slot0 = class("ContinuousOperationWindowMediator", import("view.base.ContextMediator"))

slot0.register = function(slot0_1)
	slot0_1:bind(PreCombatMediator.CONTINUOUS_OPERATION, function (slot0)
		getProxy(SettingsProxy):setActBossExchangeTicketTip(slot0_1.contextData.useTicket and 1 or 0)
		slot0_1:sendNotification(GAME.AUTO_BOT, {
			isActiveBot = false,
			system = SYSTEM_ACT_BOSS
		})
		getProxy(SettingsProxy):RecordContinuousOperationAutoSubStatus(ys.Battle.BattleState.IsAutoSubActive(SYSTEM_ACT_BOSS))
		slot0_1:sendNotification(GAME.AUTO_SUB, {
			isActiveSub = false,
			system = SYSTEM_ACT_BOSS
		})
		slot0_1:sendNotification(PreCombatMediator.CONTINUOUS_OPERATION, {
			mainFleetId = slot0_1.contextData.mainFleetId,
			battleTimes = math.min(slot0_1.contextData.battleTimes, 15)
		})
	end)
	slot0_1.viewComponent:SetActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2))
end

slot0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		PlayerProxy.UPDATED
	}
end

slot0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 then
			slot0.viewComponent:SetActivity(slot3)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:UpdateContent()
	end
end

slot0.remove = function(slot0)
end

return slot0
