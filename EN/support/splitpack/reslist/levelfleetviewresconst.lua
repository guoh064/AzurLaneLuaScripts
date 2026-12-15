local slot0_0
ResList = ResList or {}
ResList.LevelFleetViewResConst = {}
slot0_0 = ResList.LevelFleetViewResConst

slot0_0.GetResource = function(slot0)
	local slot1
	slot1 = {}

	table.insertto(slot1, slot0_0.GetShipResList(slot0))
	table.insertto(slot1, slot0_0.GetCommanderResList(slot0))
	table.insertto(slot1, slot0_0.GetTicketResList(slot0))

	return slot1
end

slot0_0.GetShipResList = function(slot0_1)
	local slot1_1
	slot1_1 = {}

	if slot0_1.mode == 1 and slot0_1.fleets then
		_.each(slot0_1.fleets, function (slot0)
			slot0_0.InsertFleetShipResList(slot0_1, slot1_1, slot0)
		end)
	elseif slot0_1.mode == 2 then
		_.each(slot0_1.eliteFleetList or {}, function (slot0)
			slot0_0.InsertShipIdsResList(slot0_1, slot1_1, slot0)
		end)
		slot0_0.InsertShipIdsResList(slot0_1, slot1_1, slot0_1.supportFleet)
	end

	return slot1_1
end

slot0_0.InsertFleetShipResList = function(slot0, slot1, slot2)
	local slot3
	if not slot2 then
		return
	end

	slot3 = {}

	table.insertto(slot3, slot2.mainShips or {})
	table.insertto(slot3, slot2.vanguardShips or {})
	table.insertto(slot3, slot2.subShips or {})
	slot0_0.InsertShipIdsResList(slot0, slot1, slot3)
end

slot0_0.InsertShipIdsResList = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = getProxy(BayProxy)

	_.each(slot2 or {}, function (slot0)
		slot0_0.InsertShipResList(slot1_1, slot0_1.shipVOs and slot0_1.shipVOs[slot0] or slot3_1:getShipById(slot0))
	end)
end

slot0_0.InsertShipResList = function(slot0, slot1)
	if not slot1 then
		return
	end

	table.insertto(slot0, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot1:getPainting()))
	table.insertto(slot0, ResPathSupport.GetSpineQIconListByPrefabName(slot1:getPrefab()))
end

slot0_0.GetCommanderResList = function(slot0)
	local slot1_1
	slot1_1 = {}

	if slot0.mode == 1 and slot0.fleets then
		_.each(slot0.fleets, function (slot0)
			if slot0 then
				_.each(slot0:getCommanders(), function (slot0)
					slot0_0.InsertCommanderResList(slot1_1, slot0)
				end)
			end
		end)
	elseif slot0.mode == 2 then
		_.each(slot0.eliteCommanderList or {}, function (slot0)
			_.each(slot0, function (slot0)
				slot0_0.InsertCommanderResList(slot1_1, getProxy(CommanderProxy):getCommanderById(slot0))
			end)
		end)
	end

	return slot1_1
end

slot0_0.InsertCommanderResList = function(slot0, slot1)
	local slot2
	if not slot1 then
		return
	end

	slot2 = slot1:getPainting()

	if noEmptyStr(slot2) then
		table.insert(slot0, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Commander.CommanderHrz, slot2))
	end
end

slot0_0.GetTicketResList = function(slot0_1)
	local slot1_1
	slot1_1 = {}

	_.each(slot0_1.chapter and slot0_1:getLegalSPBuffList() or {}, function (slot0)
		local slot2
		slot2 = ActivityBuff.GetBenefitCondition(pg.benefit_buff_template[slot0].benefit_condition)

		if slot2[1] == "item" then
			slot0_0.InsertTicketResList(slot0_1, slot1_1, slot2[2])
		end
	end)

	return slot1_1
end

slot0_0.InsertTicketResList = function(slot0, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = nil
	slot2_1 = tonumber(slot2_1)

	_.each(slot0.spOPTicketItems or {}, function (slot0)
		if slot2_1 == slot0.configId then
			slot3_1 = slot0
		end
	end)

	if slot3_1 then
		slot4 = slot3_1:getConfig("icon")

		if noEmptyStr(slot4) then
			table.insert(slot1, slot4)
		end
	elseif slot2_1 then
		slot4 = Drop.New({
			type = DROP_TYPE_ITEM,
			id = slot2_1
		}):getIcon()

		if noEmptyStr(slot4) then
			table.insert(slot1, slot4)
		end
	end
end

return slot0_0
