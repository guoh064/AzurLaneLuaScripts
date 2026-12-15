local slot0_0
slot0_0 = class("EquipmentMediator", import("..base.ContextMediator"))
slot0_0.ON_DESTROY = "EquipmentMediator:ON_DESTROY"
slot0_0.ON_UNEQUIP_EQUIPMENT = "EquipmentMediator:ON_UNEQUIP_EQUIPMENT"
slot0_0.OPEN_DESIGN = "EquipmentMediator:OPEN_DESIGN"
slot0_0.CLOSE_DESIGN_LAYER = "EquipmentMediator:CLOSE_DESIGN_LAYER"
slot0_0.OPEN_SPWEAPON_DESIGN = "EquipmentMediator:OPEN_SPWEAPON_DESIGN"
slot0_0.CLOSE_SPWEAPON_DESIGN_LAYER = "EquipmentMediator:CLOSE_SPWEAPON_DESIGN_LAYER"
slot0_0.BATCHDESTROY_MODE = "EquipmentMediator:BATCHDESTROY_MODE"
slot0_0.SWITCH_TO_SPWEAPON_PAGE = "EquipmentMediator:SWITCH_TO_SPWEAPON_PAGE"
slot0_0.ON_EQUIPMENT_SKIN_INFO = "EquipmentMediator:ON_EQUIPMENT_SKIN_INFO"
slot0_0.ON_UNEQUIP_EQUIPMENT_SKIN = "EquipmentMediator:ON_UNEQUIP_EQUIPMENT_SKIN"
slot0_0.ON_USE_ITEM = "EquipmentMediator:ON_USE_ITEM"
slot0_0.NO_UPDATE = "EquipmentMediator:NO_UPDATE"
slot0_0.ITEM_GO_SCENE = "item go scene"
slot0_0.ITEM_ADD_LAYER = "EquipmentMediator.ITEM_ADD_LAYER"
slot0_0.OPEN_EQUIPSKIN_INDEX_LAYER = "EquipmentMediator:OPEN_EQUIPSKIN_INDEX_LAYER"
slot0_0.OPEN_EQUIPMENT_INDEX = "OPEN_EQUIPMENT_INDEX"
slot0_0.DESIGN_FILTER_CHANGED = "EquipmentMediator:DESIGN_FILTER_CHANGED"
slot0_0.ON_CLICK_EASTER_EGG = "EquipmentMediator::ON_CLICK_EASTER_EGG"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3
	if not slot0_1.contextData.warp then
		slot0_1.contextData.warp = getProxy(SettingsProxy):getEquipSceneIndex()
	end

	slot0_1:bind(slot0_0.DESIGN_FILTER_CHANGED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TOGGLE_ALL_DESIGN_EQUIPMENT, slot1)
	end)
	slot0_1:bind(slot0_0.ITEM_GO_SCENE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
	end)
	slot0_1:bind(slot0_0.ITEM_ADD_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(slot1)
	end)
	slot0_1:bind(slot0_0.ON_USE_ITEM, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.USE_ITEM, {
			id = slot1,
			count = slot2,
			arg = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_DESTROY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.DESTROY_EQUIPMENTS, {
			equipments = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP_EQUIPMENT, function (slot0)
		slot0_1.canUpdate = false

		slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, {
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos
		})
	end)
	slot0_1:bind(slot0_0.OPEN_DESIGN, function (slot0)
		if getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(EquipmentDesignMediator) then
			return
		end

		slot0_1:addSubLayers(Context.New({
			viewComponent = EquipmentDesignLayer,
			mediator = EquipmentDesignMediator,
			data = {
				groupName = slot0_1.viewComponent:getGroupName(),
				isShowAllDesign = slot0_1.viewComponent.isShowAllDesign
			}
		}))
	end)
	slot0_1:bind(slot0_0.CLOSE_DESIGN_LAYER, function (slot0)
		local slot3
		slot3 = getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(EquipmentDesignMediator)

		if slot3 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot3
			})
		end
	end)
	slot0_1:bind(slot0_0.OPEN_SPWEAPON_DESIGN, function (slot0)
		if getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(SpWeaponDesignMediator) then
			return
		end

		slot0_1:addSubLayers(Context.New({
			viewComponent = SpWeaponDesignLayer,
			mediator = SpWeaponDesignMediator,
			data = {
				groupName = slot0_1.viewComponent:getGroupName()
			}
		}))
	end)
	slot0_1:bind(slot0_0.CLOSE_SPWEAPON_DESIGN_LAYER, function (slot0)
		local slot3
		slot3 = getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(SpWeaponDesignMediator)

		if slot3 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot3
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_EQUIPMENT_SKIN_INFO, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = EquipmentSkinMediator,
			viewComponent = EquipmentSkinLayer,
			data = {
				skinId = slot1,
				shipId = slot0_1.contextData.shipId,
				mode = slot0_1.contextData.shipId and EquipmentSkinLayer.REPLACE or EquipmentSkinLayer.DISPLAY,
				oldShipInfo = slot3,
				pos = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP_EQUIPMENT_SKIN, function (slot0)
		slot0_1.canUpdate = false

		slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP, {
			equipmentSkinId = 0,
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPSKIN_INDEX_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = IndexMediator,
			viewComponent = IndexLayer,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENT_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(EasterEggView.ON_CLICK_EASTER_EGG, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PUZZLE_PIECE_OP, slot1)
	end)

	slot0_1.canUpdate = true
	slot1 = getProxy(BayProxy)
	slot2 = slot1:getShipById(slot0_1.contextData.shipId)

	slot0_1.viewComponent:setShip(slot2)

	if slot2 then
		if slot0_1.contextData.mode == StoreHouseConst.EQUIPMENT then
			slot0_1.contextData.qiutBtn = defaultValue(slot2:getEquip(slot0_1.contextData.pos), nil)
		elseif slot0_1.contextData.mode == StoreHouseConst.SKIN then
			slot0_1.contextData.qiutBtn = slot2:getEquipSkin(slot0_1.contextData.pos) ~= 0
		end
	end

	slot0_1.equipmentProxy = getProxy(EquipmentProxy)
	slot3 = nil

	if slot0_1.contextData.equipmentVOs then
		slot3 = slot0_1.contextData.equipmentVOs
	else
		slot3 = slot0_1.equipmentProxy:getEquipments(true)

		for slot7, slot8 in ipairs(slot1:getEquipsInShips()) do
			table.insert(slot3, slot8)
		end

		for slot7, slot8 in pairs(slot0_1.equipmentProxy:getEquipmentSkins()) do
			table.insert(slot3, {
				isSkin = true,
				id = slot8.id,
				count = slot8.count
			})
		end

		for slot7, slot8 in pairs(slot1:getEquipmentSkinInShips()) do
			table.insert(slot3, {
				isSkin = true,
				count = 1,
				id = slot8.id,
				shipId = slot8.shipId,
				shipPos = slot8.shipPos
			})
		end
	end

	slot0_1.viewComponent:setEquipments(slot3)
	slot0_1.viewComponent:setCapacity(slot0_1.equipmentProxy:getCapacity())
	slot0_1:UpdateSpWeapons()
	slot0_1.viewComponent:setItems(getProxy(BagProxy):getItemsByExclude())
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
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

	slot0.viewComponent:SetSpWeapons(slot2)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		EquipmentProxy.EQUIPMENT_UPDATED,
		BayProxy.SHIP_EQUIPMENT_ADDED,
		BayProxy.SHIP_EQUIPMENT_REMOVED,
		BayProxy.SHIP_UPDATED,
		PlayerProxy.UPDATED,
		GAME.USE_ITEM_DONE,
		GAME.DESTROY_EQUIPMENTS_DONE,
		BagProxy.ITEM_UPDATED,
		slot0_0.BATCHDESTROY_MODE,
		slot0_0.SWITCH_TO_SPWEAPON_PAGE,
		GAME.EQUIP_TO_SHIP_DONE,
		GAME.REVERT_EQUIPMENT_DONE,
		EquipmentProxy.EQUIPMENT_SKIN_UPDATED,
		GAME.UNEQUIP_FROM_SHIP_DONE,
		GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP_DONE,
		GAME.EQUIP_EQUIPMENTSKIN_FROM_SHIP_DONE,
		slot0_0.NO_UPDATE,
		GAME.FRAG_SELL_DONE,
		GAME.TRANSFORM_EQUIPMENT_AWARD_FINISHED,
		EquipmentProxy.SPWEAPONS_UPDATED,
		GAME.LOVE_ITEM_MAIL_REPAIR_DONE,
		GAME.SELL_ITEM_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == EquipmentProxy.EQUIPMENT_UPDATED then
		slot0_1.viewComponent:setCapacity(slot0_1.equipmentProxy:getCapacity())
		slot0_1.viewComponent:setEquipment(slot3_1)

		if slot0_1.canUpdate then
			slot0_1.viewComponent:setEquipmentUpdate()
		end
	elseif slot2 == BayProxy.SHIP_EQUIPMENT_ADDED then
		slot0_1.viewComponent:addShipEquipment(slot3_1)

		if slot0_1.canUpdate then
			slot0_1.viewComponent:setEquipmentUpdate()
		end
	elseif slot2 == BayProxy.SHIP_EQUIPMENT_REMOVED then
		slot0_1.viewComponent:removeShipEquipment(slot3_1)

		if slot0_1.canUpdate then
			slot0_1.viewComponent:setEquipmentUpdate()
		end
	elseif slot2 == EquipmentProxy.EQUIPMENT_SKIN_UPDATED then
		slot0_1.viewComponent:setCapacity(slot0_1.equipmentProxy:getCapacity())
		slot0_1.viewComponent:setEquipmentSkin(slot3_1)

		if slot0_1.canUpdate then
			slot0_1.viewComponent:setEquipmentSkinUpdate()
		end
	elseif slot2 == BayProxy.SHIP_UPDATED then
		if slot3_1.id == slot0_1.contextData.shipId then
			slot0_1.viewComponent:setShip(slot3_1)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:setPlayer(slot3_1)
	elseif slot2 == GAME.USE_ITEM_DONE then
		if #slot3_1.drops > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_WORLD_ACHIEVE, {
				animation = true,
				items = slot3_1.drops,
				removeFunc = function ()
					local slot0
					if slot3_1.isEquipBox then
						slot0 = underscore.map(slot3_1.drops, function (slot0)
							return Equipment.New({
								id = slot0.id,
								count = slot0.count
							})
						end)

						slot0_1:addSubLayers(Context.New({
							viewComponent = ResolveEquipmentLayer,
							mediator = ResolveEquipmentMediator,
							data = {
								Equipments = slot0
							}
						}))
					end
				end
			})
		end
	elseif slot2 == GAME.FRAG_SELL_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
	elseif slot2 == GAME.DESTROY_EQUIPMENTS_DONE then
		slot0_1.canUpdate = true

		slot0_1.viewComponent:setEquipmentUpdate()

		if #slot3_1 > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
				items = slot3_1
			})
		end
	elseif slot2 == BagProxy.ITEM_UPDATED then
		if slot0_1.canUpdate then
			slot0_1.viewComponent:setItems(getProxy(BagProxy):getItemsByExclude())
		end
	elseif slot2 == slot0_0.BATCHDESTROY_MODE then
		slot0_1.viewComponent:SwitchToDestroy()
	elseif slot2 == slot0_0.SWITCH_TO_SPWEAPON_PAGE then
		slot0_1.viewComponent:SwitchToSpWeaponStoreHouse()
	elseif slot2 == GAME.REVERT_EQUIPMENT_DONE then
		if #slot3_1.awards > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
				items = slot3_1.awards
			})
		end
	elseif slot2 == GAME.EQUIP_TO_SHIP_DONE or slot2 == GAME.UNEQUIP_FROM_SHIP_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_BACK)
	elseif slot2 == GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP_DONE or slot2 == GAME.EQUIP_EQUIPMENTSKIN_FROM_SHIP_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_BACK)
	elseif slot2 == slot0_0.NO_UPDATE then
		slot0_1.canUpdate = false
	elseif slot2 == GAME.TRANSFORM_EQUIPMENT_AWARD_FINISHED then
		slot0_1:getViewComponent():Scroll2Equip(slot3_1.newEquip)
	elseif slot2 == EquipmentProxy.SPWEAPONS_UPDATED then
		slot0_1:UpdateSpWeapons()
		slot0_1.viewComponent:SetSpWeaponUpdate()
	elseif slot2 == GAME.LOVE_ITEM_MAIL_REPAIR_DONE then
		if #slot3_1.awards > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
				items = slot3_1.awards
			})
		end
	elseif slot2 == GAME.SELL_ITEM_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards)
	end
end

slot0_0.remove = function(slot0)
	getProxy(SettingsProxy):setEquipSceneIndex(slot0.contextData.warp)
end

return slot0_0
