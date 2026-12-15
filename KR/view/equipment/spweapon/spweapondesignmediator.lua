local slot0_0
slot0_0 = class("SpWeaponDesignMediator", import("view.base.ContextMediator"))
slot0_0.ON_COMPOSITE = "SpWeaponDesignMediator:ON_COMPOSITE"
slot0_0.OPEN_EQUIPMENTDESIGN_INDEX = "SpWeaponDesignMediator:OPEN_EQUIPMENTDESIGN_INDEX"

slot0_0.register = function(slot0)
	local slot1, slot5, slot2_1
	slot0:BindEvent()
	slot0.viewComponent:setItems(getProxy(BagProxy):getRawData())

	slot1 = getProxy(EquipmentProxy)
	slot2_1 = {}

	_.each(SpWeapon.bindConfigTable().all, function (slot0)
		local slot1
		slot1 = SpWeapon.New({
			id = slot0
		})

		if slot1:IsCraftable() then
			table.insert(slot2_1, slot1)
		end
	end)
	slot0.viewComponent:SetCraftList(slot2_1)
	slot0.viewComponent:setPlayer(getProxy(PlayerProxy):getRawData())

	slot5 = slot0:getFacade():retrieveMediator(EquipmentMediator.__cname):getViewComponent()

	slot0.viewComponent:SetParentTF(slot5._tf)
	slot0.viewComponent:SetTopContainer(slot5.topPanel)
	slot0.viewComponent:SetTopItems(slot5.topItems)
	slot0:UpdateSpWeapons()
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_COMPOSITE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = SpWeaponUpgradeMediator,
			viewComponent = SpWeaponUpgradeLayer,
			data = {
				spWeaponConfigId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENTDESIGN_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
end

slot0_0.UpdateSpWeapons = function(slot0)
	local slot1
	slot1 = getProxy(BayProxy):GetSpWeaponsInShips()

	for slot6, slot7 in ipairs(_.values(getProxy(EquipmentProxy):GetSpWeapons())) do
		table.insert(slot1, slot7)
	end

	slot0.viewComponent:SetSpWeapons(slot1)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		BagProxy.ITEM_UPDATED,
		PlayerProxy.UPDATED,
		GAME.COMPOSITE_SPWEAPON_DONE,
		GAME.EQUIP_SPWEAPON_TO_SHIP_DONE,
		EquipmentProxy.SPWEAPONS_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == BagProxy.ITEM_UPDATED then
		slot0.viewComponent:setItems(getProxy(BagProxy):getRawData())
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(getProxy(PlayerProxy):getRawData())
	elseif slot2 == GAME.COMPOSITE_SPWEAPON_DONE then
		slot5 = getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(SpWeaponUpgradeMediator)

		if slot5 then
			slot0:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot5
			})
		end
	elseif slot2 == GAME.EQUIP_SPWEAPON_TO_SHIP_DONE or slot2 == EquipmentProxy.SPWEAPONS_UPDATED then
		slot0:UpdateSpWeapons()
		slot0.viewComponent:filter()
	end
end

return slot0_0
