local slot0_0
slot0_0 = class("NewProbabilitySkinShopMediator", import(".NewSkinShopMediator"))
slot0_0.OPEN_CHARGE_BIRTHDAY = "NewProbabilitySkinShopMediator:OPEN_CHARGE_BIRTHDAY"
slot0_0.CHARGE = "NewProbabilitySkinShopMediator:CHARGE"
slot0_0.OPEN_CHARGE_ITEM_PANEL = "NewProbabilitySkinShopMediator:OPEN_CHARGE_ITEM_PANEL"

slot0_0.register = function(slot0_1)
	slot0_0.super.register(slot0_1)
	slot0_1:bind(slot0_0.OPEN_CHARGE_BIRTHDAY, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeBirthdayMediator,
			viewComponent = ChargeBirthdayLayer,
			data = {}
		}))
	end)
	slot0_1:bind(slot0_0.CHARGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHARGE_ITEM_PANEL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeItemPanelMediator,
			viewComponent = ChargeItemPanelLayer,
			data = {
				panelConfig = slot1
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = slot0_0.super.listNotificationInterests(slot0)

	table.insert(slot1, GAME.CHARGE_SUCCESS)

	return slot1
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3
	slot0_0.super.handleNotification(slot0, slot1)

	slot3 = slot1:getBody()

	if slot1:getName() == GAME.CHARGE_SUCCESS then
		slot0.viewComponent:OnChargeSuccess(slot3.shopId)
	end
end

return slot0_0
