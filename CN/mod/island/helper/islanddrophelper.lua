local slot0_0
slot0_0 = class("IslandDropHelper")

slot0_0.AddItems = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot29, slot30
	slot2 = slot0.drop_list or {}
	slot3 = {}
	slot4 = {}
	slot5 = {}
	slot6 = {}
	slot7 = {}
	slot8 = {}
	slot9 = {}
	slot10 = {}
	slot11 = {}
	slot12 = {}
	slot13 = {}
	slot14 = {}
	slot15 = {}
	slot16 = {}

	for slot20, slot21 in ipairs(slot2) do
		if slot21.type == DROP_TYPE_ISLAND_ITEM then
			table.insert(slot3, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_OVERFLOWITEM then
			table.insert(slot4, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_ABILITY then
			table.insert(slot5, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_INVITATION then
			table.insert(slot7, slot21)
		elseif slot21.type == VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT then
			if slot21.count > 0 then
				table.insert(slot16, slot21)
			end
		elseif slot21.type == DROP_TYPE_ISLAND_FURNITURE then
			table.insert(slot8, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_DRESS then
			table.insert(slot9, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_SKIN then
			table.insert(slot10, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_ACTION then
			table.insert(slot11, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_CARD_DIY then
			table.insert(slot12, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_SPEEDUP_TICKET then
			table.insert(slot13, slot21)
		elseif slot21.type == DROP_TYPE_TIMESTAMP then
			table.insert(slot14, slot21)
		elseif slot21.type == DROP_TYPE_ISLAND_COLLECTION then
			table.insert(slot15, slot21)
		else
			table.insert(slot6, slot21)
		end
	end

	slot18 = slot0_0.AddIslandItems(slot3)
	slot19 = slot0_0.AddIslandOverFlowItems(slot4)
	slot20 = slot0_0.AddIslandAbility(slot5)
	slot21 = slot0_0.AddPlayerItems(slot6)
	slot22 = slot0_0.AddShipInvitations(slot7)
	slot23 = slot0_0.AddVirtualDrops(slot16)
	slot24 = slot0_0.AddIslandFurnitureDrops(slot8)
	slot25 = slot0_0.AddIslandDressDrops(slot9)
	slot26 = slot0_0.AddIslandSkinDrops(slot10)
	slot27 = slot0_0.AddIslandActionDrops(slot11)
	slot28 = slot0_0.AddIslandCardDiyDrops(slot12)
	slot29 = slot0_0.AddIslandTicketDrops(slot13, slot0_0.GetIslandTimestamps(slot14))
	slot30 = slot0_0.AddIslandCollectDrops(slot15)

	if #slot22 > 0 then
		for slot34, slot35 in ipairs(slot22) do
			table.insert(slot18, slot35)
		end
	end

	if #slot23 > 0 then
		for slot34, slot35 in ipairs(slot23) do
			table.insert(slot18, slot35)
		end
	end

	if #slot24 > 0 then
		for slot34, slot35 in ipairs(slot24) do
			table.insert(slot18, slot35)
		end
	end

	if #slot25 > 0 then
		for slot34, slot35 in ipairs(slot25) do
			if pg.island_dress_template[slot35.id].is_hide ~= 1 then
				table.insert(slot18, slot35)
			end
		end
	end

	if #slot26 > 0 then
		for slot34, slot35 in ipairs(slot26) do
			table.insert(slot18, slot35)
		end
	end

	if #slot27 > 0 then
		for slot34, slot35 in ipairs(slot27) do
			table.insert(slot18, slot35)
		end
	end

	if #slot28 > 0 then
		for slot34, slot35 in ipairs(slot28) do
			table.insert(slot18, slot35)
		end
	end

	if #slot29 > 0 then
		for slot34, slot35 in ipairs(slot29) do
			table.insert(slot18, slot35)
		end
	end

	if #slot30 > 0 then
		for slot34, slot35 in ipairs(slot30) do
			table.insert(slot18, slot35)
		end
	end

	if slot1 and slot1 > 0 then
		slot0_0.AddIslandExp(slot1)
	end

	return {
		awards = slot18,
		overflowAwards = slot19,
		abilitys = slot20,
		exp = slot1,
		drops = slot21
	}
end

slot0_0.GetIslandTimestamps = function(slot0)
	local slot2, slot9
	slot1 = pg.island_drop_time_set
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot8 = slot1[slot7.id]
		slot9 = slot8.drop_type
		slot10 = slot8.link_id
		slot11 = slot7.number

		if not slot2[slot9] then
			slot2[slot9] = {}
		end

		slot2[slot9][slot10] = slot11
	end

	return slot2
end

slot0_0.AddIslandExp = function(slot0)
	getProxy(IslandProxy):GetIsland():AddExp(slot0)
end

slot0_0.AddIslandItems = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddItem(IslandItem.New(slot7))
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_ITEM,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

slot0_0.AddIslandOverFlowItems = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddOverFlowItem(IslandItem.New(slot7))
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_ITEM,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

slot0_0.AddIslandAbility = function(slot0)
	local slot1, slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetAblityAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		if not slot1:HasAbility(slot7.id) then
			slot1:AddAblity(slot7.id)
			slot0_0.HandleIslandShopAbility(slot7.id)
			slot0_0.HandleIslandAbilityByType(slot7.id)
			table.insert(slot2, Drop.New({
				count = 1,
				type = DROP_TYPE_ISLAND_ABILITY,
				id = slot7.id
			}))
		end
	end

	return slot2
end

slot0_0.HandleIslandShopAbility = function(slot0)
	local slot1, slot2, slot3
	slot1 = IslandAblityAgency.GetEffect(slot0)

	if IslandAblityAgency.IsShopTypeNormal(slot0) then
		slot2 = pg.island_shop_normal_template[slot1]

		if slot2 then
			slot3 = slot2.unlock == "" and {}
			slot3 = slot3 or slot2.unlock
			slot4 = true

			for slot8, slot9 in ipairs(slot3) do
				if not getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot9) then
					slot4 = false

					break
				end
			end

			if slot4 then
				getProxy(IslandProxy):GetIsland():GetShopAgency():RefreshShopData(slot1)
			end
		end
	elseif IslandAblityAgency.IsShopTypeTemporary(slot0) then
		getProxy(IslandProxy):GetIsland():GetShopAgency():RefreshShopData(slot1)
	end
end

slot0_0.HandleIslandAbilityByType = function(slot0_1)
	local slot4, slot1_1, slot2_1
	slot1_1 = getProxy(IslandProxy)
	slot1_1 = slot1_1:GetIsland()
	slot2_1 = IslandAblityAgency.GetEffect(slot0_1)
	slot4 = IslandAblityAgency.GetAblityType(slot0_1)

	switch(slot4, {
		[IslandAblityAgency.TYPE_SLOT] = function ()
			slot1_1:GetBuildingAgency():InitSlotDataByAbility(slot0_1)
		end,
		[IslandAblityAgency.TYPE_RESTAURANT] = function ()
			slot1_1:GetManageAgency():UnlockNewRestaurant(slot2_1)
		end,
		[IslandAblityAgency.TYPE_ASSISTANT] = function ()
			slot1_1:GetManageAgency():UnlockNewAssistant(slot2_1)
		end,
		[IslandAblityAgency.TYPE_ANIMAL] = function ()
			slot1_1:GetBuildingAgency():InitBuildAnimalDataByAbility(slot2_1)
		end,
		[IslandAblityAgency.TYPE_RECOVER_CAMP] = function ()
			local slot1, slot4
			slot1 = slot1_1:GetBuildingAgency():GetBuilding(IslandProductConst.FellingPlaceId):GetBuildingCollectData()
			slot4 = pg.TimeMgr.GetInstance():GetZeroTimeStamp(pg.TimeMgr.GetInstance():GetServerTime()) + slot2_1

			if slot4 < slot1:GetNextRecoverTimes() then
				slot1:UpdateCollectRefreshtTime(slot4)
			end
		end,
		[IslandAblityAgency.TYPE_RECOVER_ORE] = function ()
			local slot1, slot4
			slot1 = slot1_1:GetBuildingAgency():GetBuilding(IslandProductConst.MinePlaceId):GetBuildingCollectData()
			slot4 = pg.TimeMgr.GetInstance():GetZeroTimeStamp(pg.TimeMgr.GetInstance():GetServerTime()) + slot2_1

			if slot4 < slot1:GetNextRecoverTimes() then
				slot1:UpdateCollectRefreshtTime(slot4)
			end
		end,
		[IslandAblityAgency.TYPE_FISHING_ROD] = function ()
			slot1_1:GetFishingAgency():UpdateFishRodId(slot2_1)
		end
	})
end

slot0_0.AddPlayerItems = function(slot0)
	return PlayerConst.addTranDrop(slot0)
end

slot0_0.AddShipInvitations = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddInvite(slot7.id)
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_INVITATION,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

slot0_0.AddVirtualDrops = function(slot0)
	local slot1_1
	slot1_1 = {}

	for slot5, slot6_1 in ipairs(slot0) do
		switch(slot6_1.type, {
			[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function ()
				local slot0
				slot0 = Drop.New({
					type = slot6_1.type,
					id = slot6_1.id,
					count = slot6_1.number or slot6_1.num or slot6_1.count
				})

				table.insert(slot1_1, slot0)
				getProxy(IslandProxy):GetIsland():GetSeasonAgency():AddPt(slot0.count)
			end
		})
	end

	return slot1_1
end

slot0_0.AddIslandFurnitureDrops = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetAgoraAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot8 = IslandFurniture.New({
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		})

		slot8:SetTime(pg.TimeMgr:GetInstance():GetServerTime())
		slot1:AddFurniture(slot8)
		IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.FURNITURE)
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_FURNITURE,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

slot0_0.AddIslandDressDrops = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = getProxy(IslandProxy):GetIsland()

	for slot6, slot7 in ipairs(slot0) do
		slot8 = pg.island_dress_template[slot7.id]

		if slot8.belongto == 1 then
			slot2:GetDressUpAgency():AddDressByDressId(slot7.id)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.COMMANDER_DRESS)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.COMMANDER_DRESS_ID)
			IslandAchievementHelper.UpdateRecordWithAdd(IslandAchievementType.COMMANDER_DRESS_TYPE, slot8.type, 1)
		else
			slot9 = slot2:GetCharacterAgency()

			slot9:AddDressItem(slot7.id, slot7.number, true)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.SHIP_DRESS_ID)

			if not slot9:ExistDressId(slot7.id) then
				IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.SHIP_DRESS)
				IslandAchievementHelper.UpdateRecordWithAdd(IslandAchievementType.SHIP_DRESS_TYPE, slot8.type, 1)
			end
		end

		table.insert(slot1, Drop.New({
			type = DROP_TYPE_ISLAND_DRESS,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandGetDress(slot8.belongto, slot7.id))
	end

	return slot1
end

slot0_0.AddIslandSkinDrops = function(slot0)
	local slot3
	slot2 = getProxy(IslandProxy):GetIsland():GetCharacterAgency()
	slot3 = {}

	for slot7, slot8 in ipairs(slot0) do
		slot2:AddSkin(slot8.id)
		table.insert(slot3, Drop.New({
			type = DROP_TYPE_ISLAND_SKIN,
			id = slot8.id,
			count = slot8.number or slot8.num or slot8.count
		}))
	end

	if #slot0 > 0 then
		IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.SHIP_SKIN)
		IslandAchievementHelper.UpdateRecordWithAdd(IslandAchievementType.SHIP_SKIN, 0, #slot0)
	end

	return slot3
end

slot0_0.AddIslandActionDrops = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetActionAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddAction(slot7.id)
		IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.ACTION)
		IslandAchievementHelper.UpdateRecordWithAdd(IslandTaskTargetType.ACTION, 0, 1)
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_ACTION,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

slot0_0.AddIslandCardDiyDrops = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetCardDiyAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddCardDiy(slot7)
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_CARD_DIY,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

slot0_0.AddIslandTicketDrops = function(slot0, slot1)
	local slot3, slot11
	slot2 = getProxy(IslandProxy):GetIsland():GetTicketAgency()
	slot3 = {}

	for slot7, slot8 in ipairs(slot0) do
		slot11 = slot8.number
		slot11 = slot11 or slot8.num or slot8.count

		slot2:AddTicket(slot8.id, IslandTicket.GetEndTimeById(slot8.id, slot1[DROP_TYPE_ISLAND_SPEEDUP_TICKET][slot8.id]), slot11)
		table.insert(slot3, Drop.New({
			type = DROP_TYPE_ISLAND_SPEEDUP_TICKET,
			id = slot8.id,
			count = slot11
		}))
	end

	return slot3
end

slot0_0.AddIslandCollectDrops = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetWildCollectAgency()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddFinishCollectData(slot7.id)
		table.insert(slot2, Drop.New({
			type = DROP_TYPE_ISLAND_COLLECTION,
			id = slot7.id,
			count = slot7.number or slot7.num or slot7.count
		}))
	end

	return slot2
end

return slot0_0
