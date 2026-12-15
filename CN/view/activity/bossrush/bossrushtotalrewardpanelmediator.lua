local slot0_0
slot0_0 = class("BossRushTotalRewardPanelMediator", import("view.activity.worldboss.ActivityBossTotalRewardPanelMediator"))
slot0_0.ON_WILL_EXIT = "BossRushTotalRewardPanelMediator:ON_WILL_EXIT"
slot0_0.GET_NEW_SHIP = "BossRushTotalRewardPanelMediator:GET_NEW_SHIP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GET_NEW_SHIP, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = NewShipMediator,
			viewComponent = NewShipLayer,
			data = {
				ship = slot1
			},
			onRemoved = slot2
		}))
	end)
	getProxy(SettingsProxy):ResetContinuousOperationAutoSub()
end

return slot0_0
