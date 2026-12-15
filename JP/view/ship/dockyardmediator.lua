local slot0_0
slot0_0 = class("DockyardMediator", import("..base.ContextMediator"))
slot0_0.ON_DESTROY_SHIPS = "DockyardMediator:ON_DESTROY_SHIPS"
slot0_0.ON_SHIP_DETAIL = "DockyardMediator:ON_SHIP_DETAIL"
slot0_0.ON_SHIP_REPAIR = "DockyardMediator:ON_SHIP_REPAIR"
slot0_0.OPEN_DOCKYARD_INDEX = "DockyardMediator:OPEN_DOCKYARD_INDEX"
slot0_0.CHANGE_SKIN = "DockyardMediator.CHANGE_SKIN"
slot0_0.CHANGE_RANDOM_FLAG = "DockyardMediator.CHANGE_RANDOM_FLAG"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = getProxy(BayProxy)

	if slot0_1.contextData.shipVOs then
		slot0_1.shipsById = {}

		for slot5, slot6 in ipairs(slot0_1.contextData.shipVOs) do
			slot0_1.shipsById[slot6.id] = slot6
		end
	elseif slot0_1.contextData.mode == DockyardScene.MODE_WORLD then
		slot0_1.shipsById = {}

		for slot5, slot6 in ipairs(nowWorld():GetShipVOs()) do
			slot0_1.shipsById[slot6.id] = slot6
		end
	else
		slot0_1.shipsById = {}

		for slot5, slot6 in pairs(slot1.data) do
			slot0_1.shipsById[slot5] = slot6
		end
	end

	if slot0_1.contextData.mode == DockyardScene.MODE_MOD then
		slot0_1.viewComponent:setModShip(slot0_1.shipsById[slot0_1.contextData.ignoredIds[1]]:clone())
	end

	slot0_1.fleetProxy = getProxy(FleetProxy)
	slot0_1.fleetShipIds = slot0_1.fleetProxy:getAllShipIds()

	if slot0_1.contextData.ignoredIds then
		for slot5, slot6 in ipairs(slot0_1.contextData.ignoredIds) do
			slot0_1.shipsById[slot6] = nil
		end
	end

	slot2 = slot0_1.viewComponent

	slot2:setShips(slot0_1.shipsById)

	slot2 = slot0_1.viewComponent

	slot2:setShipsCount(slot1:getShipCount())

	slot2 = getProxy(PlayerProxy)
	slot4 = slot0_1.viewComponent

	slot4:setPlayer(slot2:getData())
	slot0_1:bind(slot0_0.ON_DESTROY_SHIPS, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.DESTROY_SHIPS, {
			destroyEquipment = slot2,
			shipIds = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SHIP_DETAIL, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.id,
			shipVOs = slot2,
			selectContextData = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_SHIP_REPAIR, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.WORLD_SHIP_REPAIR, {
			shipIds = slot1,
			totalCost = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_DOCKYARD_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.CHANGE_SKIN, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = SwitchSkinMediator,
			viewComponent = SwitchSkinLayer,
			data = {
				shipVO = slot1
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
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.DESTROY_SHIP_DONE,
		FleetProxy.FLEET_UPDATED,
		GAME.EXIT_SHIP_DONE,
		GAME.UPDATE_EXERCISE_FLEET_DONE,
		GAME.CANCEL_LEARN_TACTICS_DONE,
		PlayerProxy.UPDATED,
		GAME.WORLD_SHIP_REPAIR_DONE,
		GAME.UPDATE_LOCK_DONE,
		GAME.WORLD_FLEET_REDEPLOY_DONE,
		SetShipSkinCommand.SKIN_UPDATED,
		GAME.CHANGE_SKIN_UPDATE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.DESTROY_SHIP_DONE then
		if not pg.m02:hasMediator(ShipMainMediator.__cname) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_dockyardMediator_destroy"))
		end

		for slot7, slot8 in ipairs(slot3_1.destroiedShipIds) do
			slot0_1.viewComponent:removeShip(slot8)
		end

		slot0_1.viewComponent:updateShipCount()
		slot0_1.viewComponent:setShipsCount(getProxy(BayProxy):getShipCount())
		slot0_1.viewComponent:updateBarInfo()
		slot0_1.viewComponent:updateSelected()
		slot0_1.viewComponent:updateDestroyRes()
		slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
			items = slot3_1.bonus,
			title = AwardInfoLayer.TITLE.ITEM,
			removeFunc = function ()
				local slot0
				if table.getCount(slot3_1.equipments) > 0 then
					slot0 = {}

					for slot4, slot5 in pairs(slot3_1.equipments) do
						table.insert(slot0, slot5)
					end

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
		slot0_1.viewComponent:closeDestroyPanel()
	elseif slot2 == FleetProxy.FLEET_UPDATED then
		slot4 = slot0_1.fleetShipIds
		slot0_1.fleetShipIds = slot0_1.fleetProxy:getAllShipIds()
		slot5 = {}

		for slot9, slot10 in ipairs(slot4) do
			slot5[slot10] = 1
		end

		for slot9, slot10 in ipairs(slot0_1.fleetShipIds) do
			if slot5[slot10] == 1 then
				slot5[slot10] = 2
			else
				slot5[slot10] = 3
			end
		end

		for slot9, slot10 in ipairs(slot4) do
			if slot5[slot10] == 1 then
				slot5[slot10] = 0
			end
		end

		for slot9, slot10 in pairs(slot5) do
			if slot10 == 0 then
				slot0_1:setShipFlag(slot9, "inFleet", false)
			elseif slot10 == 3 then
				slot0_1:setShipFlag(slot9, "inFleet", true)
			end

			slot0_1.viewComponent:updateShipStatusById(slot9)
		end
	elseif slot2 == GAME.EXIT_SHIP_DONE then
		slot0_1:setShipFlag(slot3_1.id, "inBackyard", false)
		slot0_1.viewComponent:updateShipStatusById(slot3_1.id)
	elseif slot2 == GAME.UPDATE_LOCK_DONE then
		slot0_1.shipsById[slot3_1.id].lockState = slot3_1.lockState

		slot0_1.viewComponent:updateShipStatusById(slot3_1.id)
	elseif slot2 == GAME.CANCEL_LEARN_TACTICS_DONE then
		slot0_1:setShipFlag(slot3_1.shipId, "inTactics", false)
		slot0_1.viewComponent:updateShipStatusById(slot3_1.shipId)
	elseif slot2 == GAME.UPDATE_EXERCISE_FLEET_DONE then
		slot5 = slot3_1.newFleet

		for slot9, slot10 in ipairs(slot3_1.oldFleet.ships) do
			slot0_1:setShipFlag(slot10, "inExercise", false)
			slot0_1.viewComponent:updateShipStatusById(slot10)
		end

		for slot9, slot10 in ipairs(slot5.ships) do
			slot0_1:setShipFlag(slot10, "inExercise", true)
			slot0_1.viewComponent:updateShipStatusById(slot10)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:setPlayer(slot3_1)
	elseif slot2 == GAME.WORLD_SHIP_REPAIR_DONE then
		_.each(slot3_1.shipIds, function (slot0)
			slot0_1.viewComponent:updateShipStatusById(slot0)
		end)
	elseif slot2 == GAME.WORLD_FLEET_REDEPLOY_DONE then
		slot0_1.viewComponent:emit(BaseUI.ON_BACK)
	elseif slot2 == SetShipSkinCommand.SKIN_UPDATED then
		if slot0_1.shipsById[slot3_1.ship.id] then
			slot0_1.shipsById[slot3_1.ship.id] = getProxy(BayProxy):RawGetShipById(slot3_1.ship.id)
		end

		slot0_1.viewComponent:OnShipSkinChanged(slot3_1.ship:GetShipPhantomMark())
	elseif slot2 == GAME.CHANGE_SKIN_UPDATE then
		slot4 = slot3_1
		slot5, slot6 = ShipPhantom.UnpackMark(slot4)

		if slot0_1.shipsById[slot5] then
			slot0_1.shipsById[slot5] = getProxy(BayProxy):RawGetShipById(slot5)
		end

		slot0_1.viewComponent:OnShipSkinChanged(slot4)
	end
end

slot0_0.setShipFlag = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0.shipsById[slot1]

	if slot4 then
		slot4[slot2] = slot3
	end
end

return slot0_0
