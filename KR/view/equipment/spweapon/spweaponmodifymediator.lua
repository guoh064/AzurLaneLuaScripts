local slot0_0
slot0_0 = class("SpWeaponModifyMediator", ContextMediator)
slot0_0.ON_REFORGE = "ON_REFORGE"
slot0_0.ON_CONFIRM_REFORGE = "ON_CONFIRM_REFORGE"

slot0_0.register = function(slot0)
	slot0:BindEvent()

	slot1, slot2 = EquipmentProxy.StaticGetSpWeapon(slot0.contextData.shipId, slot0.contextData.spWeaponUid)

	slot0.viewComponent:SetSpweaponVO(slot1)
	slot0.viewComponent:SetItems(getProxy(BagProxy):getRawData())
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_REFORGE, function (slot0)
		slot0_1:sendNotification(GAME.REFORGE_SPWEAPON, {
			shipId = slot0_1.contextData.shipId,
			uid = slot0_1.contextData.spWeaponUid
		})
	end)
	slot0_1:bind(slot0_0.ON_CONFIRM_REFORGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CONFIRM_REFORGE_SPWEAPON, {
			shipId = slot0_1.contextData.shipId,
			uid = slot0_1.contextData.spWeaponUid,
			op = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.REFORGE_SPWEAPON_DONE,
		GAME.CONFIRM_REFORGE_SPWEAPON_DONE,
		BagProxy.ITEM_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.REFORGE_SPWEAPON_DONE then
		slot0.viewComponent:SetSpweaponVO(slot3)
		slot0.viewComponent:ResetMaterialMask()
		slot0.viewComponent:UpdateView()
	elseif slot2 == GAME.CONFIRM_REFORGE_SPWEAPON_DONE then
		slot0.viewComponent:SetSpweaponVO(slot3)
		slot0.viewComponent:UpdateView()
	elseif slot2 == BagProxy.ITEM_UPDATED then
		slot0.viewComponent:SetItems(getProxy(BagProxy):getRawData())
	end
end

return slot0_0
