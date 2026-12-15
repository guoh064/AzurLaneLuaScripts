local slot0_0
slot0_0 = class("AllBuffDetailMediator", import("..base.ContextMediator"))
slot0_0.OPEN_SET_VALUE_LAYER = "AllBuffDetailMediator:OPEN_SET_VALUE_LAYER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_SET_VALUE_LAYER, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = TechnologyTreeSetAttrMediator,
			viewComponent = TechnologyTreeSetAttrLayer,
			data = {},
			onRemoved = function ()
				slot0_1.viewComponent:updateDetail()
			end
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
