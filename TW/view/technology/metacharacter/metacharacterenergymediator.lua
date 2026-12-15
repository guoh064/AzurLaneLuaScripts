local slot0_0
slot0_0 = class("MetaCharacterEnergyMediator", import("...base.ContextMediator"))
slot0_0.ON_ACTIVATION = "MetaCharacterEnergyMediator:ON_ACTIVATION"
slot0_0.ON_PREVIEW = "MetaCharacterEnergyMediator:ON_PREVIEW"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_ACTIVATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ENERGY_META_ACTIVATION, {
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_PREVIEW, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = ShipPreviewLayer,
			mediator = ShipPreviewMediator,
			data = {
				equipSkinId = 0,
				shipVO = slot1,
				weaponIds = slot2
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ENERGY_META_ACTIVATION_DONE,
		BayProxy.SHIP_UPDATED,
		BagProxy.ITEM_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.ENERGY_META_ACTIVATION_DONE then
		slot0:addSubLayers(Context.New({
			viewComponent = ShipBreakResultLayer,
			mediator = ShipBreakResultMediator,
			data = {
				newShip = slot3.newShip,
				oldShip = slot3.oldShip
			}
		}))
		slot0.viewComponent:updateData()
		slot0.viewComponent:updateNamePanel()
		slot0.viewComponent:updateAttrPanel()
		slot0.viewComponent:updateMaterialPanel()
		slot0.viewComponent:initPreviewPanel()
	end
end

return slot0_0
