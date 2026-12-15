local slot0_0
ResList = ResList or {}
ResList.ChapterPreCombatLayerResConst = {}
slot0_0 = ResList.ChapterPreCombatLayerResConst

slot0_0.GetConstResource = function()
	return {
		"energy",
		"shiptype",
		"weaponframes",
		"ui/iconcolorful",
		"ui/msgbox"
	}
end

slot0_0.GetShipResList = function(slot0)
	local slot1, slot2, slot3, slot9
	slot1 = {}

	if not slot0 then
		return slot1
	end

	slot2 = slot0:getPainting()

	if noEmptyStr(slot2) then
		table.insertto(slot1, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot2))
	end

	slot3 = slot0:getPrefab()

	if noEmptyStr(slot3) then
		table.insertto(slot1, ResPathSupport.GetSpineCharListByPrefabName(slot3))
	end

	if slot0.equipments then
		for slot7, slot8 in pairs(slot0:getAttachmentPrefab()) do
			slot9 = slot8.config[SpineRole.ORBIT_KEY_UI]

			if noEmptyStr(slot9) then
				table.insert(slot1, ResPathSupport.CombinePath("orbit", slot9))
			end
		end
	end

	return slot1
end

slot0_0.GetDropResList = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = {
		"weaponframes",
		"ui/iconcolorful"
	}

	Drop.Change(slot0)

	if slot0.type == DROP_TYPE_RESOURCE then
		table.insertto(slot1, slot0_0.GetDropResList({
			type = DROP_TYPE_ITEM,
			id = id2ItemId(slot0.id),
			count = slot0.count
		}))
	elseif slot0.type == DROP_TYPE_ITEM or slot0.type == DROP_TYPE_VITEM or slot0.type == DROP_TYPE_META_PT or slot0.type == DROP_TYPE_LOVE_LETTER then
		slot2 = slot0:getSubClass()
		slot3 = slot2.icon
		slot3 = slot3 or slot2:getConfig("icon")

		if slot2:getConfig("type") == Item.LOVE_LETTER_TYPE then
			slot4 = ShipGroup.getDefaultSkin(slot2.extra)

			if slot4 and noEmptyStr(slot4.painting) then
				table.insertto(slot1, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot4.painting))
			end

			slot3 = nil
		end

		if noEmptyStr(slot3) then
			table.insert(slot1, slot3)
		end
	elseif slot0.type == DROP_TYPE_EQUIP then
		table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Equipment.Equip, slot0:getSubClass():getConfig("icon")))
	elseif slot0.type == DROP_TYPE_SHIP or slot0.type == DROP_TYPE_OPERATION then
		table.insertto(slot1, slot0_0.GetShipResList(slot0.ship))
	elseif slot0.type == DROP_TYPE_SKIN or slot0.type == DROP_TYPE_SKIN_TIMELIMIT then
		table.insertto(slot1, slot0_0.GetShipResList(Ship.New({
			configId = tonumber(slot0:getConfig("ship_group") .. "1"),
			skin_id = slot0.id
		})))
	elseif slot0.type == DROP_TYPE_FURNITURE then
		table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.FurnitureIcon, slot0:getIcon()))
	elseif slot0.type == DROP_TYPE_STRATEGY then
		table.insert(slot1, ResPathSupport.CombinePath(slot0.isWorldBuff and "world/buff" or ResPathSupport.ConstPath.StrategyIcon, slot0:getIcon()))
	elseif slot0.type == DROP_TYPE_EQUIPMENT_SKIN then
		table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.Equipment.Equip, slot0:getConfig("icon")))
	elseif slot0.type == DROP_TYPE_SPWEAPON then
		table.insert(slot1, SpWeapon.New({
			id = slot0.id
		}):GetIconPath())
	else
		slot2 = slot0:getIcon()

		if noEmptyStr(slot2) then
			table.insert(slot1, slot2)
		end
	end

	return slot1
end

slot0_0.GetStageDropResList = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot8, slot9, slot10
	slot1 = {}
	slot2 = pg.expedition_data_template[slot0]

	if not slot2 then
		return slot1
	end

	slot3 = Clone(slot2.award_display)
	slot4 = checkExist(pg.expedition_activity_template[slot0], {
		"pt_drop_display"
	})

	if slot4 and type(slot4) == "table" then
		slot5 = getProxy(ActivityProxy)

		for slot9 = #slot4, 1, -1 do
			slot10 = slot5:getActivityById(slot4[slot9][1])

			if slot10 and not slot10:isEnd() then
				table.insert(slot3, 1, {
					2,
					id2ItemId(slot4[slot9][2])
				})
			end
		end
	end

	slot8 = 6

	for slot8 = 1, math.min(#slot3, slot8) do
		slot9 = slot3[slot8]

		table.insertto(slot1, slot0_0.GetDropResList({
			type = slot9[1],
			id = slot9[2],
			count = slot9[3]
		}))
	end

	return slot1
end

slot0_0.GetBattleFleetResList = function(slot0)
	local slot2, slot1_1
	slot1_1 = {}

	slot2 = function(slot0)
		for slot4, slot5 in ipairs(slot0) do
			table.insertto(slot1_1, slot0_0.GetShipResList(slot5))
		end
	end

	slot2(slot0:getShipsByTeam(TeamType.Main, true))
	slot2(slot0:getShipsByTeam(TeamType.Vanguard, true))

	return slot1_1
end

slot0_0.GetStrategyResList = function(slot0)
	local slot1, slot3, slot4, slot5
	slot1 = {}
	slot3 = _.detect(slot0:getStrategies(), function (slot0)
		return slot0.id == ChapterConst.StrategyRepair
	end)

	if slot3 then
		slot4 = pg.strategy_data_template[slot3.id]

		if slot4 and noEmptyStr(slot4.icon) then
			table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.StrategyIcon, slot4.icon))
		end
	end

	slot5 = pg.strategy_data_template[slot0:getFormationStg()]

	if slot5 and noEmptyStr(slot5.icon) then
		table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.StrategyIcon, slot5.icon))
	end

	return slot1
end

slot0_0.GetExtraCostBuffResList = function(slot0)
	local slot1, slot2, slot3, slot9
	slot1 = {}
	slot2, slot3 = slot0:GetExtraCostRate()

	for slot7, slot8 in ipairs(slot3) do
		if slot8.benefit_type == Chapter.OPERATION_BUFF_TYPE_DESC then
			slot9 = ActivityBuff.GetBenefitCondition(slot8.benefit_condition)

			if slot9[1] == "item" then
				table.insertto(slot1, slot0_0.GetDropResList({
					count = 1,
					type = DROP_TYPE_ITEM,
					id = slot9[2]
				}))
			end
		end
	end

	return slot1
end

slot0_0.GetResource = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0.fleet

	table.insertto(slot1, slot0_0.GetStageDropResList(slot0:getStageId(slot2.line.row, slot2.line.column)))
	table.insertto(slot1, slot0_0.GetBattleFleetResList(slot2))
	table.insertto(slot1, slot0_0.GetStrategyResList(slot2))
	table.insertto(slot1, slot0_0.GetExtraCostBuffResList(slot0))

	return slot1
end

return slot0_0
