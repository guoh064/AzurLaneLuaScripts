local slot0_0
slot0_0 = class("EquipmentSkinMediator", import("..base.ContextMediator"))
slot0_0.ON_EQUIP = "EquipmentSkinMediator:ON_EQUIP"
slot0_0.ON_UNEQUIP = "EquipmentSkinMediator:ON_UNEQUIP"
slot0_0.ON_SELECT = "EquipmentSkinMediator:ON_SELECT"
slot0_0.ON_PREVIEW = "EquipmentSkinMediator:ON_PREVIEW"
slot0_0.ON_EQUIP_FORM_SHIP = "EquipmentSkinMediator:ON_EQUIP_FORM_SHIP"

slot0_0.register = function(slot0_1)
	local slot2
	slot0_1:bind(slot0_0.ON_EQUIP, function (slot0)
		slot0_1:sendNotification(EquipmentMediator.NO_UPDATE)
		slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP, {
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos,
			equipmentSkinId = slot0_1.contextData.skinId
		})
	end)
	slot0_1:bind(slot0_0.ON_EQUIP_FORM_SHIP, function (slot0)
		local slot2, slot3, slot4
		if not slot0_1.contextData.oldShipInfo then
			return
		end

		slot2, slot3 = ShipStatus.ShipStatusCheck("onModify", getProxy(BayProxy):getShipById(slot0_1.contextData.oldShipInfo.id))

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(slot3)

			return
		end

		slot4 = slot0_1.contextData.oldShipInfo

		assert(slot4.id, "old ship id is nil")
		assert(slot4.pos, "old ship pos is nil")
		assert(slot0_1.contextData.shipId, "new ship id nil")
		assert(slot0_1.contextData.pos, "new ship id nil")
		slot0_1:sendNotification(EquipmentMediator.NO_UPDATE)
		slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_FROM_SHIP, {
			oldShipId = slot4.id,
			oldShipPos = slot4.pos,
			newShipId = slot0_1.contextData.shipId,
			newShipPos = slot0_1.contextData.pos
		})
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP, function (slot0)
		slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP, {
			equipmentSkinId = 0,
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos
		})
	end)

	if slot0_1.contextData.shipId then
		local slot1_1
		slot1_1 = getProxy(BayProxy)
		slot1_1 = slot1_1:getShipById(slot0_1.contextData.shipId)
		slot2 = slot0_1.viewComponent

		slot2:setShip(slot1_1)
		slot0_1:bind(slot0_0.ON_SELECT, function (slot0, slot1)
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
				equipmentVOs = ShipMainMediator:getEquipmentSkins(slot1_1, slot1),
				shipId = slot0_1.contextData.shipId,
				pos = slot1,
				warp = StoreHouseConst.WARP_TO_WEAPON,
				mode = StoreHouseConst.SKIN
			})
		end)
	end

	slot0_1:bind(slot0_0.ON_PREVIEW, function (slot0, slot1)
		local slot2, slot3, slot4
		slot2 = pg.equip_skin_template[slot1]
		slot3 = Ship.New({
			id = slot2.ship_config_id,
			configId = slot2.ship_config_id,
			skin_id = slot2.ship_skin_id
		})
		slot4 = {}

		slot0_1:addSubLayers(Context.New({
			viewComponent = EquipmentSkinPreviewWindow,
			mediator = ShipPreviewMediator,
			data = (slot2.ship_skin_id == 0 or {
				equipSkinId = 0,
				shipVO = slot3,
				weaponIds = {}
			}) and {
				shipVO = slot3,
				weaponIds = Clone(slot2.weapon_ids),
				equipSkinId = slot1
			}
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
