local slot0_0
slot0_0 = class("ActivityBossBuffSelectMediator", import("view.base.ContextMediator"))
slot0_0.ON_START = "ActivityBossBuffSelectMediator:ON_START"
slot0_0.SHOW_REWARDS = "ActivityBossBuffSelectMediator:SHOW_REWARDS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1)
		getProxy(ActivityProxy):GetActivityBossRuntime(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2).id).buffIds = _.map(slot1, function (slot0)
			return slot0:GetConfigID()
		end)

		slot0_1:sendNotification(slot0_0.ON_START)
		slot0_1.viewComponent:closeView()
	end)
	slot0_1:bind(slot0_0.SHOW_REWARDS, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = ActivityBossScoreAwardMediator,
			viewComponent = ActivityBossScoreAwardLayer,
			data = {
				awards = slot1,
				targets = slot2,
				score = slot3
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == nil then
		-- Nothing
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
