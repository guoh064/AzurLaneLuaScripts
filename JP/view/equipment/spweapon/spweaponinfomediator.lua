local slot0_0
slot0_0 = class("SpWeaponInfoMediator", import("view.base.ContextMediator"))
slot0_0.ON_DESTROY = "SpWeaponInfoMediator:ON_DESTROY"
slot0_0.ON_EQUIP = "SpWeaponInfoMediator:ON_EQUIP"
slot0_0.ON_INTENSIFY = "SpWeaponInfoMediator.ON_INTENSIFY"
slot0_0.ON_CHANGE = "SpWeaponInfoMediator.ON_CHANGE"
slot0_0.ON_UNEQUIP = "SpWeaponInfoMediator:ON_UNEQUIP"
slot0_0.ON_MOVE = "SpWeaponInfoMediator:ON_MOVE"
slot0_0.ON_MODIFY = "SpWeaponInfoMediator:ON_MODIFY"
slot0_0.ON_SKIP_UNIQUE_SHIPS = "SpWeaponInfoMediator:ON_SKIP_UNIQUE_SHIPS"

slot0_0.register = function(slot0)
	local slot6
	slot0:BindEvent()

	if getProxy(ContextProxy):getCurrentContext().scene == SCENE.SPWEAPON_STOREHOUSE then
		slot0.viewComponent.fromEquipmentView = true
	end

	slot4 = getProxy(BayProxy):getShipById()
	slot5 = unpack
	slot6 = slot0.contextData.shipVO and {
		slot0.contextData.shipVO:GetSpWeapon(),
		slot0.contextData.shipVO
	}
	slot5, slot6 = slot5(slot6 or {
		EquipmentProxy.StaticGetSpWeapon(slot0.contextData.shipId, slot0.contextData.spWeaponUid)
	})

	if slot0.contextData.spWeaponConfigId then
		slot5 = SpWeapon.New({
			id = slot0.contextData.spWeaponConfigId
		})
	end

	slot7, slot8 = EquipmentProxy.StaticGetSpWeapon(slot0.contextData.oldShipId, slot0.contextData.oldSpWeaponUid)

	slot0.viewComponent:setShip(slot6, slot8)
	slot0.viewComponent:setEquipment(slot5, slot7)
	slot0.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_EQUIP, function (slot0)
		if slot0_1.contextData.oldShipId then
			slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_FROM_SHIP, {
				spWeaponUid = slot0_1.contextData.oldSpWeaponUid,
				oldShipId = slot0_1.contextData.oldShipId,
				shipId = slot0_1.contextData.shipId
			})
		else
			slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP, {
				spWeaponUid = slot0_1.contextData.oldSpWeaponUid,
				shipId = slot0_1.contextData.shipId
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP, function (slot0)
		slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP, {
			shipId = slot0_1.contextData.shipId
		})
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
	end)
	slot0_1:bind(slot0_0.ON_MODIFY, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = SpWeaponModifyMediator,
			viewComponent = SpWeaponModifyLayer,
			data = {
				spWeaponUid = slot0_1.contextData.spWeaponUid,
				shipId = slot0_1.contextData.shipId
			}
		}), true)
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
	end)
	slot0_1:bind(slot0_0.ON_INTENSIFY, function (slot0)
		local slot2, slot3, slot4
		slot2 = getProxy(BayProxy):getShipById(slot0_1.contextData.shipId)

		if slot2 then
			slot3, slot4 = ShipStatus.ShipStatusCheck("onModify", slot2)

			if not slot3 then
				pg.TipsMgr.GetInstance():ShowTips(slot4)

				return
			end
		end

		slot3 = slot0_1

		slot3:addSubLayers(Context.New({
			mediator = SpWeaponUpgradeMediator,
			viewComponent = SpWeaponUpgradeLayer,
			data = {
				spWeaponUid = slot0_1.contextData.spWeaponUid,
				shipId = slot0_1.contextData.shipId
			}
		}), true, function ()
			slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		end)
	end)
	slot0_1:bind(slot0_0.ON_CHANGE, function (slot0)
		local slot3, slot4
		slot3, slot4 = ShipStatus.ShipStatusCheck("onModify", getProxy(BayProxy):getShipById(slot0_1.contextData.shipId))

		if not slot3 then
			pg.TipsMgr.GetInstance():ShowTips(slot4)

			return
		end

		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SPWEAPON_STOREHOUSE, {
			lock = true,
			shipId = slot0_1.contextData.shipId,
			warp = StoreHouseConst.WARP_TO_WEAPON,
			mode = StoreHouseConst.EQUIPMENT
		})
	end)
	slot0_1:bind(slot0_0.ON_MOVE, function (slot0, slot1)
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			page = 2,
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SKIP_UNIQUE_SHIPS, function (slot0, slot1)
		local slot2, slot3
		slot2 = getProxy(ContextProxy):getCurrentContext()
		slot3 = pg.MsgboxMgr.GetInstance()

		if slot3.enable then
			slot3:hide()
		end

		if slot2 and slot2.scene == SCENE.EQUIPSCENE then
			slot2.data.warp = StoreHouseConst.WARP_TO_WEAPON
			slot2.data.mode = StoreHouseConst.SPWEAPON
			slot2.cleanChild = true
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			shipVOs = slot1.shipVOs,
			mode = DockyardScene.MODE_OVERVIEW
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EQUIP_SPWEAPON_TO_SHIP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.EQUIP_SPWEAPON_TO_SHIP_DONE then
		slot0.viewComponent:emit(BaseUI.ON_CLOSE)
	end
end

return slot0_0
