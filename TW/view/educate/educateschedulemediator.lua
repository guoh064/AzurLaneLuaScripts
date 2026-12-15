local slot0_0
slot0_0 = class("EducateScheduleMediator", import(".base.EducateContextMediator"))
slot0_0.GET_PLANS = "GET_PLANS"
slot0_0.OPEN_FILTER_LAYER = "OPEN_FILTER_LAYER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GET_PLANS, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EDUCATE_GET_PLANS, {
			plans = EducatePlanProxy.GridData2ProtData(slot1.gridData),
			isSkip = slot1.isSkip,
			isSkipEvent = slot1.isSkipEvent,
			callback = function ()
			end
		})
	end)
	slot0_1:bind(slot0_0.OPEN_FILTER_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = EducateScheduleFilterLayer,
			mediator = EducateScheduleFilterMediator,
			data = slot1
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EDUCATE_REFRESH_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.EDUCATE_REFRESH_DONE then
		slot0.viewComponent:emit(EducateBaseUI.EDUCATE_CHANGE_SCENE, SCENE.EDUCATE)
	end
end

return slot0_0
