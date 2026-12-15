local slot0_0
slot0_0 = class("ActivityBossTotalRewardPanelMediator", import("view.base.ContextMediator"))
slot0_0.GET_NEW_SHIP = "ActivityBossTotalRewardPanelMediator:GET_NEW_SHIP"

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
