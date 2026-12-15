local slot0_0
slot0_0 = class("ShipMainMediator", import("...base.ContextMediator"))
slot0_0.ON_LOCK = "ShipMainMediator:ON_LOCK"
slot0_0.ON_TAG = "ShipMainMediator:ON_TAG"
slot0_0.ON_UPGRADE = "ShipMainMediator:ON_UPGRADE"
slot0_0.ON_MOD = "ShipMainMediator:ON_MOD"
slot0_0.ON_SKILL = "ShipMainMediator:ON_SKILL"
slot0_0.OPEN_INTENSIFY = "ShipMainMediator:OPEN_INTENSIFY"
slot0_0.CLOSE_INTENSIFY = "ShipMainMediator:CLOSE_INTENSIFY"
slot0_0.OPEN_EVALUATION = "ShipMainMediator:OPEN_EVALUATION"
slot0_0.CLOSE_UPGRADE = "ShipMainMediator:CLOSE_UPGRADE"
slot0_0.CHANGE_SKIN = "ShipMainMediator:CHANGE_SKIN"
slot0_0.BUY_ITEM = "ShipMainMediator:BUY_ITEM"
slot0_0.UNEQUIP_FROM_SHIP_ALL = "ShipMainMediator:UNEQUIP_FROM_SHIP_ALL"
slot0_0.UNEQUIP_FROM_SHIP = "ShipMainMediator:UNEQUIP_FROM_SHIP"
slot0_0.NEXTSHIP = "ShipMainMediator:NEXTSHIP"
slot0_0.ON_NEXTSHIP_PREPARE = "ShipMainMediator:ON_NEXTSHIP_PREPARE"
slot0_0.OPEN_ACTIVITY = "ShipMainMediator:OPEN_ACTIVITY"
slot0_0.PROPOSE = "ShipMainMediator:PROPOSE"
slot0_0.RENAME_SHIP = "ShipMainMediator:RENAME_SHIP"
slot0_0.OPEN_REMOULD = "ShipMainMediator:OPEN_REMOULD"
slot0_0.CLOSE_REMOULD = "ShipMainMediator:CLOSE_REMOULD"
slot0_0.ON_RECORD_EQUIPMENT = "ShipMainMediator:ON_RECORD_EQUIPMENT"
slot0_0.ON_SELECT_EQUIPMENT = "ShipMainMediator:ON_SELECT_EQUIPMENT"
slot0_0.ON_SELECT_EQUIPMENT_SKIN = "ShipMainMediator:ON_SELECT_EQUIPMENT_SKIN"
slot0_0.ON_SKIN_INFO = "ShipMainMediator:ON_SKIN_INFO"
slot0_0.ON_UPGRADE_MAX_LEVEL = "ShipMainMediator:ON_UPGRADE_MAX_LEVEL"
slot0_0.ON_TECHNOLOGY = "ShipMainMediator:ON_TECHNOLOGY"
slot0_0.OPEN_SHIPPROFILE = "ShipMainMediator:OPEN_SHIPPROFILE"
slot0_0.ON_META = "ShipMainMediator:ON_META"
slot0_0.ON_SEL_COMMANDER = "ShipMainMediator:ON_SEL_COMMANDER"
slot0_0.OPEN_EQUIP_UPGRADE = "ShipMainMediator:OPEN_EQUIP_UPGRADE"
slot0_0.BUY_ITEM_BY_ACT = "ShipMainMediator:BUY_ITEM_BY_ACT"
slot0_0.ON_ADD_SHIP_EXP = "ShipMainMediator:ON_ADD_SHIP_EXP"
slot0_0.OPEN_EQUIPMENT_INDEX = "ShipMainMediator:OPEN_EQUIPMENT_INDEX"
slot0_0.EQUIP_CHANGE_NOTICE = "ShipMainMediator:EQUIP_CHANGE_NOTICE"
slot0_0.ON_SELECT_SPWEAPON = "ShipMainMediator:ON_SELECT_SPWEAPON"
slot0_0.OPEN_EQUIP_CODE = "ShipMainMediator:OPEN_EQUIP_CODE"
slot0_0.OPEN_EQUIP_CODE_SHARE = "ShipMainMediator:OPEN_EQUIP_CODE_SHARE"
slot0_0.CHANGE_RANDOM_FLAG = "ShipMainMediator.CHANGE_RANDOM_FLAG"
slot0_0.OPEN_PHANTOM_LAYER = "ShipMainMediator.OPEN_PHANTOM_LAYER"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot0_1.bayProxy = getProxy(BayProxy)
	slot0_1.contextData.shipVOs = slot0_1.contextData.shipVOs or {}
	slot1 = _.detect(slot0_1.contextData.shipVOs, function (slot0)
		return slot0_1.contextData.shipId == slot0.id
	end)
	slot2 = slot0_1.bayProxy:getShipById(slot0_1.contextData.shipId)
	slot0_1.contextData.index = slot1 and table.indexof(slot0_1.contextData.shipVOs, slot1) or 1

	slot0_1.viewComponent:setShipList(slot0_1.contextData.shipVOs)
	slot0_1.viewComponent:setSkinList(getProxy(ShipSkinProxy):getSkinList())
	slot0_1.viewComponent:setShip(slot2)

	if slot0_1.contextData.selectContextData then
		slot0_1.contextData.selectContextData.infoShipId = slot0_1.contextData.shipId
	end

	slot0_1.showTrans = slot2:isRemoulded()
	slot3 = getProxy(PlayerProxy)
	slot5 = slot0_1.viewComponent

	slot5:setPlayer(slot3:getData())

	slot5 = getProxy(ContextProxy)

	slot0_1:bind(slot0_0.ON_ADD_SHIP_EXP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.USE_ADD_SHIPEXP_ITEM, {
			id = slot1,
			items = slot2
		})
	end)
	slot0_1:bind(slot0_0.BUY_ITEM_BY_ACT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SKIN_COUPON_SHOPPING, {
			shopId = slot1,
			cnt = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_SHIPPROFILE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIP_PROFILE, {
			showTrans = slot2,
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENT_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.EQUIP_CHANGE_NOTICE, function (slot0, slot1)
		slot0_1:sendNotification(slot1.notice, slot1.data)
	end)
	slot0_1:bind(slot0_0.ON_SKIN_INFO, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = EquipmentSkinLayer,
			mediator = EquipmentSkinMediator,
			data = {
				shipId = slot0_1.contextData.shipId,
				pos = slot1,
				mode = EquipmentSkinLayer.DISPLAY,
				skinId = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_RECORD_EQUIPMENT, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.RECORD_SHIP_EQUIPMENT, {
			shipId = slot1,
			index = slot2,
			type = slot3
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EVALUATION, function (slot0, slot1, slot2)
		if slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("npc_evaluation_tip"))

			return
		end

		slot0_1:sendNotification(GAME.FETCH_EVALUATION, slot1)
	end)
	slot0_1:bind(slot0_0.ON_SELECT_EQUIPMENT_SKIN, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
			equipmentVOs = slot0_0:getEquipmentSkins(slot0_1.viewComponent.shipVO, slot1),
			shipId = slot0_1.contextData.shipId,
			pos = slot1,
			warp = StoreHouseConst.WARP_TO_WEAPON,
			mode = StoreHouseConst.SKIN
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_EQUIPMENT, function (slot0, slot1_2)
		local slot2, slot4, slot6, slot5_2
		slot2 = getProxy(EquipmentProxy)
		slot4 = getProxy(BayProxy)
		slot5_2 = slot4:getShipById(slot0_1.contextData.shipId)
		slot6 = slot4:getEquipsInShips(function (slot0, slot1)
			return slot5_2.id ~= slot1 and not slot5_2:isForbiddenAtPos(slot0, slot1_2)
		end)

		for slot10, slot11 in ipairs(slot2:getEquipments(true)) do
			if not slot5_2:isForbiddenAtPos(slot11, slot1_2) then
				table.insert(slot6, slot11)
			end
		end

		_.each(slot6, function (slot0)
			if not slot5_2:canEquipAtPos(slot0, slot1_2) then
				slot0.mask = true
			end
		end)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
			lock = true,
			equipmentVOs = slot6,
			shipId = slot0_1.contextData.shipId,
			pos = slot1_2,
			warp = StoreHouseConst.WARP_TO_WEAPON,
			mode = StoreHouseConst.EQUIPMENT
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_SPWEAPON, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SPWEAPON_STOREHOUSE, {
			lock = true,
			shipId = slot0_1.contextData.shipId,
			warp = StoreHouseConst.WARP_TO_WEAPON,
			mode = StoreHouseConst.EQUIPMENT
		})
	end)
	slot0_1:bind(slot0_0.ON_UPGRADE, function (slot0, slot1)
		slot0_1:openUpgrade()
	end)
	slot0_1:bind(slot0_0.CLOSE_UPGRADE, function (slot0)
		slot0_1:closeUpgrade()
	end)
	slot0_1:bind(slot0_0.OPEN_INTENSIFY, function (slot0)
		slot0_1:openIntensify()
	end)
	slot0_1:bind(slot0_0.CLOSE_INTENSIFY, function (slot0)
		slot0_1:closeIntensify()
	end)
	slot0_1:bind(slot0_0.ON_LOCK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.UPDATE_LOCK, {
			ship_id_list = slot1,
			is_locked = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_TAG, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.UPDATE_PREFERENCE, {
			shipId = slot1,
			tag = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SKILL, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = SkillInfoLayer,
			data = {
				skillOnShip = slot2,
				skillId = slot1,
				shipId = slot0_1.contextData.shipId,
				index = slot3
			}
		}))
	end)
	slot0_1:bind(slot0_0.CHANGE_SKIN, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SET_SHIP_SKIN, {
			phantomId = 0,
			shipId = slot1,
			skinId = slot2
		})
	end)
	slot0_1:bind(slot0_0.BUY_ITEM, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SKIN_SHOPPIGN, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.UNEQUIP_FROM_SHIP_ALL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP_ALL, {
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.UNEQUIP_FROM_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, slot1)
	end)
	slot0_1:bind(slot0_0.NEXTSHIP, function (slot0, slot1)
		slot0_1:nextPage(slot1)
	end)
	slot0_1:bind(slot0_0.OPEN_ACTIVITY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_REMOULD, function (slot0)
		slot0_1:openRemould()
	end)
	slot0_1:bind(slot0_0.CLOSE_REMOULD, function (slot0)
		slot0_1:closeRemould()
	end)
	slot0_1:bind(slot0_0.PROPOSE, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = ProposeMediator,
			viewComponent = ProposeUI,
			data = {
				shipId = slot1,
				callback = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.RENAME_SHIP, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.RENAME_SHIP, {
			shipId = slot1,
			name = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SEL_COMMANDER, function (slot0)
		local slot1
		slot1 = getProxy(BayProxy):getShipById(slot0_1.contextData.shipId)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDPOST, {
			selectedMin = 1,
			selectedMax = 1,
			mode = CommanderCatScene.MODE_SELECT,
			onShip = function (slot0)
				if slot0.shipId == slot0_1.contextData.shipId then
					return false, i18n("commander_ship_already_equip")
				end

				return true
			end,
			onSelected = function (slot0)
				if #slot0 == 0 then
					slot0_1.contextData.unequipCommander = true
				else
					slot0_1.contextData.selectedId = slot0[1]
				end
			end,
			quitTeam = slot1:hasCommander()
		})
	end)
	slot0_1:bind(slot0_0.ON_UPGRADE_MAX_LEVEL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UPGRADE_MAX_LEVEL, {
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TECHNOLOGY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPBLUEPRINT, {
			shipId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIP_UPGRADE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = EquipUpgradeMediator,
			viewComponent = EquipUpgradeLayer,
			data = {
				shipId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_META, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER, {
			autoOpenShipConfigID = slot1.configId
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIP_CODE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EQUIP_CODE, {
			shipId = slot0_1.contextData.shipId,
			code = slot1.code
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIP_CODE_SHARE, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = EquipCodeShareMediator,
			viewComponent = EquipCodeShareLayer,
			data = {
				shipId = slot1,
				shipGroupId = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.CHANGE_RANDOM_FLAG, function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7
		slot3 = slot0_1
		slot4 = slot3
		slot3 = slot3.sendNotification
		slot5 = GAME.CHANGE_RANDOM_SHIPS
		slot6 = {}
		slot7 = slot2 and {
			slot1
		}
		slot6.addList = slot7 or {}
		slot7 = not slot2 and {
			slot1
		}
		slot6.deleteList = slot7 or {}

		slot3(slot4, slot5, slot6)
	end)
	slot0_1:bind(slot0_0.OPEN_PHANTOM_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = DockyardMediator,
			viewComponent = DockyardScene,
			data = {
				mode = DockyardScene.MODE_SHIP_PHANTOM,
				techVersion = slot1
			},
			onRemoved = function ()
				slot0_1.viewComponent:changePaintingSortLayer(true)
			end
		}))
		slot0_1.viewComponent:changePaintingSortLayer(false)
	end)

	if slot0_1.contextData.selectedId then
		slot0_1:sendNotification(GAME.COMMANDER_EQUIP_TO_SHIP, {
			shipId = slot0_1.contextData.shipId,
			commanderId = slot0_1.contextData.selectedId
		})

		slot0_1.contextData.selectedId = nil
	elseif slot0_1.contextData.unequipCommander then
		slot0_1.contextData.unequipCommander = nil

		slot0_1:sendNotification(GAME.COMMANDER_EQUIP_TO_SHIP, {
			commanderId = 0,
			shipId = slot0_1.contextData.shipId
		})
	end

	slot0_1.viewComponent:setMaxLevelHelpFlag(getProxy(SettingsProxy):getMaxLevelHelp())
end

slot0_0.getEquipmentSkins = function(slot0, slot1, slot2)
	local slot3, slot4, slot8
	if not slot1 then
		return {}
	end

	slot3 = slot1:getEquip(slot2)
	slot4 = slot3 and {
		slot3:getType()
	}
	slot4 = slot4 or slot1:getSkinTypes(slot2)
	slot8 = _.map(getProxy(EquipmentProxy):getSkinsByTypes(slot4), function (slot0)
		return {
			isSkin = true,
			id = slot0.id,
			count = slot0.count
		}
	end)
	slot9 = ipairs
	slot10 = _.map(getProxy(BayProxy):getEquipmentSkinInShips(slot1, slot4), function (slot0)
		return {
			isSkin = true,
			count = 1,
			id = slot0.id,
			shipId = slot0.shipId,
			shipPos = slot0.shipPos
		}
	end) or {}

	for slot12, slot13 in slot9(slot10) do
		table.insert(slot8, slot13)
	end

	return slot8
end

slot0_0.nextPage = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot11
	if #slot0.contextData.shipVOs == 0 then
		return
	end

	slot3 = 1
	slot4 = 1
	slot5 = 1

	if slot1 then
		slot3 = slot0.contextData.index + 1
		slot4 = #slot0.contextData.shipVOs
	else
		slot3 = slot0.contextData.index - 1
		slot5 = -1
	end

	slot6 = nil

	for slot10 = slot3, slot4, slot5 do
		slot11 = slot0.contextData.shipVOs[slot10]

		if slot11 then
			slot6 = slot0.bayProxy:getShipById(slot11.id)

			if slot6 then
				slot0.contextData.index = slot10
				slot0.contextData.shipId = slot6.id

				break
			end
		end
	end

	if slot6 == nil then
		if slot2 == nil then
			return
		end

		slot6 = slot0.bayProxy:getShipById(slot0.contextData.shipVOs[slot0.contextData.index].id)
		slot0.contextData.shipId = slot6.id
	end

	if slot6 then
		slot0.viewComponent:emit(slot0_0.ON_NEXTSHIP_PREPARE, slot6)
		slot0.viewComponent:setPreOrNext(slot1, slot6)

		slot0.viewComponent.fashionGroup = 0
		slot0.viewComponent.fashionSkinId = 0

		slot0.viewComponent:setShip(slot6)

		if slot0.contextData.selectContextData then
			slot0.contextData.selectContextData.infoShipId = slot6.id
		end

		slot0.viewComponent:updatePreferenceTag()
		slot0.viewComponent:displayShipWord("detail", true)
		slot0.viewComponent:closeRecordPanel()

		slot7 = ShipViewConst.currentPage

		if slot7 == ShipViewConst.PAGE.UPGRADE then
			slot0:closeUpgrade()
		elseif slot7 == ShipViewConst.PAGE.INTENSIFY and not slot0.intensifyContext then
			slot0:closeIntensify()
		elseif slot7 == ShipViewConst.PAGE.EQUIPMENT and slot0.contextData.isInEquipmentSkinPage and slot6:hasEquipEquipmentSkin() and not ShipStatus.ShipStatusCheck("onModify", slot6) then
			-- Nothing
		end

		if slot0.viewComponent:checkToggleActive(slot7) == false then
			slot7 = ShipViewConst.PAGE.DETAIL
		end

		slot0.viewComponent:gotoPage(slot7)
		slot0.viewComponent:switchToPage(slot7, true)
	end

	return slot6
end

slot0_0.openRemould = function(slot0)
	if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ShipRemouldMediator) then
		return
	end

	slot0:addSubLayers(Context.New({
		viewComponent = ShipRemouldLayer,
		mediator = ShipRemouldMediator,
		data = {
			shipId = slot0.contextData.shipId
		}
	}))
end

slot0_0.closeRemould = function(slot0)
	local slot3
	slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(ShipRemouldMediator)

	if slot3 then
		slot0:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot3
		})
	end
end

slot0_0.openUpgrade = function(slot0)
	if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ShipUpgradeMediator2) then
		return
	end

	slot0:addSubLayers(Context.New({
		mediator = ShipUpgradeMediator2,
		viewComponent = ShipUpgradeLayer2,
		data = {
			shipId = slot0.contextData.shipId,
			shipVOs = slot0.contextData.shipVOs,
			index = slot0.contextData.index
		}
	}))
end

slot0_0.closeUpgrade = function(slot0)
	local slot2
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(ShipUpgradeMediator2)

	if slot2 then
		slot0:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot2
		})
	end
end

slot0_0.openIntensify = function(slot0_1)
	if slot0_1.intensifyContext ~= nil then
		slot0_1.intensifyContext.data.shipId = slot0_1.contextData.shipId

		return
	end

	if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ShipModMediator) then
		return
	end

	slot0_1.intensifyContext = Context.New({
		mediator = ShipModMediator,
		viewComponent = ShipModLayer,
		data = {
			shipId = slot0_1.contextData.shipId
		}
	})

	slot0_1:addSubLayers(slot0_1.intensifyContext, false, function ()
		slot0_1.intensifyContext = nil
	end)
end

slot0_0.closeIntensify = function(slot0)
	local slot3
	slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(ShipModMediator)

	if slot3 then
		slot0:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot3
		})
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.DESTROY_SHIP_DONE,
		BayProxy.SHIP_UPDATED,
		GAME.UPDATE_LOCK_DONE,
		GAME.UPDATE_PREFERENCE_DONE,
		PlayerProxy.UPDATED,
		GAME.FETCH_EVALUATION_DONE,
		GAME.MOD_SHIP_DONE,
		ShipSkinProxy.SHIP_SKINS_UPDATE,
		ShipUpgradeMediator2.NEXTSHIP,
		ShipModMediator.LOADEND,
		GAME.RENAME_SHIP_DONE,
		GAME.RECORD_SHIP_EQUIPMENT_DONE,
		GAME.SKIN_SHOPPIGN_DONE,
		GAME.UPGRADE_MAX_LEVEL_DONE,
		GAME.SKIN_COUPON_SHOPPING_DONE,
		GAME.HIDE_Ship_MAIN_SCENE_WORD,
		GAME.PROPOSE_SHIP_DONE,
		GAME.USE_ADD_SHIPEXP_ITEM_DONE,
		GAME.CHANGE_SKIN_UPDATE,
		EquipmentProxy.EQUIPMENT_UPDATED,
		GAME.WILL_LOGOUT,
		PaintingGroupConst.NotifyPaintingDownloadFinish,
		GAME.CHANGE_RANDOM_SHIPS_DONE,
		GAME.OPEN_SKIN_COUPON_MULTI_MSG_BOX
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == BayProxy.SHIP_UPDATED then
		if slot3_1.id == slot0_1.contextData.shipId then
			slot0_1.showTrans = slot3_1:isRemoulded()

			slot0_1.viewComponent:setShip(slot3_1)
		end
	elseif slot2 == GAME.CHANGE_RANDOM_SHIPS_DONE then
		slot0_1.viewComponent:setShip(slot0_1.bayProxy:getShipById(slot0_1.contextData.shipId))
	elseif slot2 == GAME.CHANGE_SKIN_UPDATE then
		slot4, slot5 = ShipPhantom.UnpackMark(slot3_1)

		if slot4 == slot0_1.contextData.shipId then
			slot6 = slot0_1.bayProxy:getShipById(slot4)
			slot0_1.showTrans = slot6:isRemoulded()

			slot0_1.viewComponent:setShip(slot6)
		end
	elseif slot2 == GAME.DESTROY_SHIP_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_shipInfoMediator_destory"))
		slot0_1.viewComponent.event:emit(BaseUI.ON_CLOSE)
	elseif slot2 == GAME.UPDATE_LOCK_DONE then
		if slot3_1.id == slot0_1.contextData.shipId then
			slot0_1.viewComponent:updateLock()
		end
	elseif slot2 == GAME.UPDATE_PREFERENCE_DONE then
		if slot3_1.id == slot0_1.contextData.shipId then
			slot0_1.viewComponent:updatePreferenceTag()
		end
	elseif slot2 == GAME.MOD_SHIP_DONE then
		slot0_1.viewComponent:displayShipWord("upgrade", true)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
	elseif slot2 == GAME.FETCH_EVALUATION_DONE then
		slot0_1:addSubLayers(Context.New({
			mediator = ShipEvaluationMediator,
			viewComponent = ShipEvaluationLayer,
			data = {
				groupId = slot3_1,
				showTrans = slot0_1.showTrans
			}
		}))
	elseif slot2 == ShipSkinProxy.SHIP_SKINS_UPDATE then
		slot0_1.viewComponent:setSkinList(getProxy(ShipSkinProxy):getSkinList())

		slot0_1.viewComponent.fashionGroup = 0

		slot0_1.viewComponent.shipFashionView:UpdateFashion(true)
	elseif slot2 == ShipUpgradeMediator2.NEXTSHIP then
		slot4 = slot0_1:nextPage(slot3_1, 3)
	elseif slot2 == ShipModMediator.LOADEND then
		slot0_1.viewComponent:setModPanel(slot3_1)
	elseif slot2 == GAME.RENAME_SHIP_DONE then
		slot0_1.viewComponent:DisplayRenamePanel(false)
	elseif slot2 == GAME.RECORD_SHIP_EQUIPMENT_DONE then
		if slot3_1.shipId == slot0_1.contextData.shipId and slot3_1.type == 1 then
			slot0_1.viewComponent:updateRecordEquipments(slot3_1.index)
		end
	elseif slot2 == GAME.SKIN_SHOPPIGN_DONE or slot2 == GAME.SKIN_COUPON_SHOPPING_DONE then
		slot4 = ShopConst.GetShopConfig(slot3_1.id)

		if slot4 and slot4.genre == ShopArgs.SkinShop then
			slot0_1.viewComponent:StopPreVoice()
			slot0_1:addSubLayers(Context.New({
				mediator = NewSkinMediator,
				viewComponent = NewSkinLayer,
				data = {
					skinId = slot4.effect_args[1]
				}
			}))
		end
	elseif slot2 == GAME.UPGRADE_MAX_LEVEL_DONE then
		slot0_1:sendNotification(PlayerResUI.CHANGE_TOUCH_ABLE, false)

		slot0_1.maxLevelCallback = slot3_1.callback
		slot4 = slot0_1.viewComponent

		slot4:doUpgradeMaxLeveAnim(slot3_1.oldShip, slot3_1.newShip, function ()
			if slot0_1.maxLevelCallback then
				slot0_1.maxLevelCallback()

				slot0_1.maxLevelCallback = nil
			end

			slot0_1:sendNotification(PlayerResUI.CHANGE_TOUCH_ABLE, true)
			slot0_1.viewComponent:showAwakenCompleteAni(i18n("upgrade_to_next_maxlevel_succeed", slot3_1.newShip:getMaxLevel()))
		end)
	elseif slot2 == GAME.HIDE_Ship_MAIN_SCENE_WORD then
		slot0_1.viewComponent:hideShipWord()
	elseif slot2 == GAME.PROPOSE_SHIP_DONE then
		slot4 = slot0_1.viewComponent.shipFashionView

		if slot4 and slot4:GetLoaded() then
			slot4:UpdateAllFashion(true)
		end
	elseif slot2 == GAME.USE_ADD_SHIPEXP_ITEM_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_shipModLayer_modSuccess"))
		slot0_1.viewComponent:RefreshShipExpItemUsagePage()
	elseif slot2 == EquipmentProxy.EQUIPMENT_UPDATED then
		slot0_1.viewComponent:equipmentChange()
	elseif slot2 == GAME.WILL_LOGOUT then
		slot0_1.viewComponent:OnWillLogout()
	elseif slot2 == PaintingGroupConst.NotifyPaintingDownloadFinish then
		slot0_1.viewComponent:updateFashionTag()
	elseif slot2 == GAME.OPEN_SKIN_COUPON_MULTI_MSG_BOX then
		slot0_1.viewComponent.shipFashionView:OnOpenSkinCouponMultiMsgBox(slot3_1)
	end
end

slot0_0.remove = function(slot0)
	if slot0.maxLevelCallback then
		slot0.maxLevelCallback()

		slot0.maxLevelCallback = nil

		slot0:sendNotification(PlayerResUI.CHANGE_TOUCH_ABLE, true)
	end
end

return slot0_0
