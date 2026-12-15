local slot0_0
slot0_0 = class("SkinAtlasMediator", import("...base.ContextMediator"))
slot0_0.OPEN_INDEX = "SkinAtlasMediator:OPEN_INDEX"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = SkinAtlasIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		SetShipSkinCommand.SKIN_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == SetShipSkinCommand.SKIN_UPDATED then
		slot0.viewComponent:UpdateSkinCards()
	end
end

return slot0_0
