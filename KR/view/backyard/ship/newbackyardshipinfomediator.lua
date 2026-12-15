local slot0_0
slot0_0 = class("NewBackYardShipInfoMediator", import("...base.ContextMediator"))
slot0_0.EXTEND = "NewBackYardShipInfoMediator:EXTEND"
slot0_0.OPEN_CHUANWU = "NewBackYardShipInfoMediator:OPEN_CHUANWU"
slot0_0.UPDATE_SHIPS = "NewBackYardShipInfoMediator:UPDATE_SHIPS"
slot0_0.LOOG_PRESS_SHIP = "NewBackYardShipInfoMediator:LOOG_PRESS_SHIP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.EXTEND, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, {
			count = 1,
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.LOOG_PRESS_SHIP, function (slot0, slot1, slot2)
		slot0_1.contextData.type = slot1

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot2.id
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2)
		slot0_1.contextData.type = slot1

		slot0_1:OnSelShips(slot1, slot2)
	end)
end

slot0_0.OnSelShips = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot6, slot7, slot5_1
	slot3 = getProxy(DormProxy):getRawData()
	slot4, slot5_1, slot6 = slot0_1:GetSelectedShips(slot3, slot1_1, slot2_1)
	slot7 = {
		callbackQuit = true,
		selectedMax = slot0_1:GetMaxSel(slot3, slot1_1),
		quitTeam = slot2_1 ~= nil,
		ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
			isActivityNpc = true
		}),
		selectedIds = slot6,
		preView = slot0_1.viewComponent.__cname,
		hideTagFlags = ShipStatus.TAG_HIDE_BACKYARD,
		blockTagFlags = ShipStatus.TAG_BLOCK_BACKYARD,
		onShip = function (slot0, slot1, slot2)
			return slot0_1:OnShip(slot5_1, slot0, slot1, slot2)
		end,
		onSelected = function (slot0, slot1_2)
			slot0_1:OnSelected(slot1_1, slot2_1, slot0, function ()
				slot0_1:sendNotification(slot0_0.UPDATE_SHIPS)
				slot1_2()
			end)
		end,
		priorEquipUpShipIDList = {}
	}

	for slot11, slot12 in pairs(slot4) do
		table.insert(slot7.priorEquipUpShipIDList, slot12)
	end

	for slot11, slot12 in pairs(slot5_1) do
		table.insert(slot7.priorEquipUpShipIDList, slot12)
	end

	slot7.leftTopWithFrameInfo = i18n("backyard_longpress_ship_tip")
	slot7.isLayer = true
	slot7.energyDisplay = true

	slot0_1:addSubLayers(Context.New({
		viewComponent = DockyardScene,
		mediator = DockyardMediator,
		data = slot7
	}))
end

slot0_0.GetMaxSel = function(slot0, slot1, slot2)
	slot3 = 0

	if slot2 == DormShip.FLOOR_1 then
		slot3 = slot1.exp_pos
	elseif slot2 == DormShip.FLOOR_2 then
		slot3 = slot1.rest_pos
	end

	return slot3
end

slot0_0.GetSelectedShips = function(slot0, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot13
	slot4 = slot3 and slot3.id or -1
	slot5 = {}
	slot6 = {}
	slot7 = {}

	for slot11, slot12 in ipairs(slot1:GetShips()) do
		slot13 = getProxy(BayProxy):RawGetShipById(slot12.id)

		if slot12:IsSameFloor(slot2) then
			table.insert(slot5, slot13.id)

			if slot13.id ~= slot4 then
				table.insert(slot7, slot13.id)
			end
		else
			table.insert(slot6, slot13.id)
		end
	end

	return slot5, slot6, slot7
end

slot0_0.OnShip = function(slot0, slot1, slot2, slot3_1, slot4)
	local slot5, slot6
	if slot0.contextData.MaxRsetPos < #slot4 then
		return false, i18n("backyard_no_pos_for_ship")
	end

	if table.contains(slot1, slot2.id) then
		return false, i18n("backyard_backyardShipInfoMediator_shipState_rest")
	end

	slot5, slot6 = ShipStatus.ShipStatusCheck("inBackyard", slot2, function (slot0)
		slot3_1()
	end)

	return slot5, slot6
end

slot0_0.OnSelected = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot5, slot6
	slot5 = getProxy(DormProxy):getRawData():GetDicBayShipOnFloor(slot1)

	pg.UIMgr.GetInstance():LoadingOn()

	if slot3 == nil or #slot3 == 0 then
		if slot2 then
			local slot10_1
			slot10_1 = slot2.id

			slot0_1:sendNotification(GAME.EXIT_SHIP, {
				shipId = slot10_1,
				callback = slot4_1
			})
		else
			slot4_1()
		end

		pg.UIMgr.GetInstance():LoadingOff()

		return
	end

	slot6 = {}

	for slot10_1, slot11 in pairs(slot5) do
		if not table.contains(slot3, slot10_1) then
			table.insert(slot6, function (slot0)
				slot0_1:sendNotification(GAME.EXIT_SHIP, {
					shipId = slot10_1,
					callback = slot0
				})
			end)
		end
	end

	slot0_1.contextData.shipIdToAdd = {}

	for slot10, slot11_1 in ipairs(slot3) do
		if not slot5[slot11_1] then
			table.insert(slot0_1.contextData.shipIdToAdd, {
				slot11_1,
				slot1
			})
		end
	end

	if slot0_1.contextData.shipIdToAdd and #slot0_1.contextData.shipIdToAdd > 0 then
		for slot10, slot11_1 in ipairs(slot0_1.contextData.shipIdToAdd) do
			table.insert(slot6, function (slot0)
				slot0_1:sendNotification(GAME.ADD_SHIP, {
					id = slot11_1[1],
					type = slot11_1[2],
					callBack = slot0
				})
			end)
		end
	end

	if #slot6 > 0 then
		seriesAsync(slot6, function ()
			slot0_1.contextData.shipIdToAdd = nil

			pg.UIMgr.GetInstance():LoadingOff()
			slot4_1()
		end)
	else
		pg.UIMgr.GetInstance():LoadingOff()
		slot4_1()
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EXTEND_BACKYARD_DONE,
		slot0_0.UPDATE_SHIPS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.EXTEND_BACKYARD_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardShipInfoMediator_ok_unlock"))
		slot0.viewComponent:UpdateSlots()
	elseif slot2 == slot0_0.UPDATE_SHIPS then
		slot0.viewComponent:UpdateSlots()
	end
end

return slot0_0
