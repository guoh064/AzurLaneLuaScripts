local slot0_0
slot0_0 = class("SpWeaponStoreHouseMediator", import("view.base.ContextMediator"))
slot0_0.ON_COMPOSITE = "SpWeaponStoreHouseMediator:ON_COMPOSITE"
slot0_0.ON_UNEQUIP = "SpWeaponStoreHouseMediator:ON_UNEQUIP"
slot0_0.OPEN_EQUIPMENT_INDEX = "OPEN_EQUIPMENT_INDEX"

slot0_0.register = function(slot0)
	local slot2_1, slot3_1
	slot0:BindEvent()

	slot2_1 = getProxy(BayProxy):getShipById(slot0.contextData.shipId)

	slot0.viewComponent:setShip(slot2_1)

	if slot2_1 and slot0.contextData.mode == StoreHouseConst.EQUIPMENT then
		slot0.contextData.qiutBtn = slot2_1:GetSpWeapon()
	end

	slot3_1 = {}

	_.each(SpWeapon.bindConfigTable().all, function (slot0)
		local slot1
		slot1 = SpWeapon.New({
			id = slot0
		})

		if slot1:IsCraftable() and (not slot2_1 or not slot2_1:IsSpWeaponForbidden(slot1)) then
			table.insert(slot3_1, slot1)
		end
	end)
	slot0.viewComponent:SetCraftList(slot3_1)
	slot0:UpdateSpWeapons()
	slot0.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.UpdateSpWeapons = function(slot0)
	local slot1, slot2
	slot1 = getProxy(BayProxy):RawGetShipById(slot0.contextData.shipId)
	slot2 = getProxy(BayProxy):GetSpWeaponsInShips(slot1)

	for slot7, slot8 in ipairs(_.values(getProxy(EquipmentProxy):GetSpWeapons())) do
		if not slot1 or not slot1:IsSpWeaponForbidden(slot8) then
			table.insert(slot2, slot8)
		end
	end

	slot0.viewComponent:setEquipments(slot2)
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_UNEQUIP, function (slot0)
		slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP, {
			shipId = slot0_1.contextData.shipId
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENT_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.ON_COMPOSITE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = SpWeaponUpgradeMediator,
			viewComponent = SpWeaponUpgradeLayer,
			data = {
				spWeaponConfigId = slot1,
				shipId = slot0_1.contextData.shipId
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		BayProxy.SHIP_UPDATED,
		GAME.EQUIP_SPWEAPON_TO_SHIP_DONE,
		EquipmentProxy.SPWEAPONS_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == BayProxy.SHIP_UPDATED then
		if slot3.id == slot0.contextData.shipId then
			slot0.viewComponent:setShip(slot3)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot3)
	elseif slot2 == GAME.EQUIP_SPWEAPON_TO_SHIP_DONE then
		slot0.viewComponent:emit(BaseUI.ON_BACK)
	elseif slot2 == EquipmentProxy.SPWEAPONS_UPDATED then
		slot0:UpdateSpWeapons()
		slot0.viewComponent:setEquipmentUpdate()
	end
end

return slot0_0
