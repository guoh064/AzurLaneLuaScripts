local slot1, slot0_0
slot0_0 = class("ShipIndexConst")
slot0_0.SortRarity = bit.lshift(1, 0)
slot0_0.SortLevel = bit.lshift(1, 1)
slot0_0.SortPower = bit.lshift(1, 2)
slot0_0.SortAchivedTime = bit.lshift(1, 3)
slot0_0.SortIntimacy = bit.lshift(1, 4)
slot0_0.SortEnergy = bit.lshift(1, 13)
slot0_0.SortProperty_Cannon = bit.lshift(1, 5)
slot0_0.SortProperty_Air = bit.lshift(1, 6)
slot0_0.SortProperty_Dodge = bit.lshift(1, 7)
slot0_0.SortProperty_AntiAircraft = bit.lshift(1, 8)
slot0_0.SortProperty_Torpedo = bit.lshift(1, 9)
slot0_0.SortProperty_Reload = bit.lshift(1, 10)
slot0_0.SortProperty_Durability = bit.lshift(1, 11)
slot0_0.SortProperty_Antisub = bit.lshift(1, 12)
slot0_0.SortPropertyIndexs = {
	slot0_0.SortProperty_Cannon,
	slot0_0.SortProperty_Air,
	slot0_0.SortProperty_Dodge,
	slot0_0.SortProperty_AntiAircraft,
	slot0_0.SortProperty_Torpedo,
	slot0_0.SortProperty_Reload,
	slot0_0.SortProperty_Durability,
	slot0_0.SortProperty_Antisub
}
slot0_0.RoleProgressBar = {
	slot0_0.SortUnlockable,
	slot0_0.SortGotLock,
	slot0_0.SortNotGet
}
slot0_0.SortPropertyAll = IndexConst.BitAll(slot0_0.SortPropertyIndexs)

table.insert(slot0_0.SortPropertyIndexs, 1, slot0_0.SortPropertyAll)

slot0_0.SortIndexs = {
	slot0_0.SortRarity,
	slot0_0.SortLevel,
	slot0_0.SortPower,
	slot0_0.SortAchivedTime,
	slot0_0.SortIntimacy,
	slot0_0.SortEnergy
}
slot0_0.SortDefault = bit.lshift(1, 0)
slot0_0.SortProgressBar = bit.lshift(1, 1)
slot0_0.SortRoleStory = {
	slot0_0.SortDefault,
	slot0_0.SortProgressBar
}

slot0_0.getSortFuncAndName = function(slot0, slot1_1)
	for slot5 = 1, #ShipIndexCfg.sort do
		if bit.band(bit.lshift(1, slot5 - 1), slot0) > 0 then
			return underscore.map(ShipIndexCfg.sort[slot5].sortFuncs, function (slot0_2)
				return function (slot0)
					return (slot1_1 and -1 or 1) * slot0_2(slot0)
				end
			end), ShipIndexCfg.sort[slot5].name
		end
	end
end

slot0_0.getSortName = function(slot0)
	for slot4 = 1, #ShipIndexConst.SortRoleStory do
		if bit.band(bit.lshift(1, slot4 - 1), slot0) > 0 then
			return slot4
		end
	end
end

slot0_0.SortRoleStoryName = {
	"memory_filter_option_1",
	"memory_filter_option_2"
}
slot0_0.SortNames = {
	"word_rarity",
	"word_lv",
	"word_synthesize_power",
	"word_achieved_item",
	"attribute_intimacy",
	"sort_energy"
}
slot0_0.SortPropertyNames = {
	"sort_attribute",
	"word_attr_cannon",
	"word_attr_air",
	"word_attr_dodge",
	"word_attr_antiaircraft",
	"word_attr_torpedo",
	"word_attr_reload",
	"word_attr_durability",
	"word_attr_antisub"
}

slot0_0.sortByCombatPower = function()
	return {
		function (slot0)
			return -slot0:getShipCombatPower()
		end,
		function (slot0)
			return slot0.configId
		end
	}
end

slot0_0.sortByField = function(slot0_1)
	return {
		function (slot0)
			return -slot0[slot0_1]
		end,
		function (slot0)
			return -slot0:getRarity()
		end,
		function (slot0)
			return slot0.configId
		end
	}
end

slot0_0.sortByProperty = function(slot0_1)
	return {
		function (slot0)
			return -slot0:getShipProperties()[slot0_1]
		end,
		function (slot0)
			return slot0.configId
		end
	}
end

slot0_0.sortByCfg = function(slot0_1)
	return {
		function (slot0)
			return -(slot0_1 == "rarity" and slot0:getRarity() or slot0:getConfig(slot0_1))
		end,
		function (slot0)
			return slot0.configId
		end
	}
end

slot0_0.sortByIntimacy = function()
	return {
		function (slot0)
			return -slot0.intimacy
		end,
		function (slot0)
			return slot0.propose and 0 or 1
		end,
		function (slot0)
			return slot0.configId
		end,
		function (slot0)
			return -slot0.level
		end
	}
end

slot0_0.sortByEnergy = function()
	return {
		function (slot0)
			return -slot0:getEnergy()
		end,
		function (slot0)
			return slot0.configId
		end
	}
end

slot0_0.TypeFront = bit.lshift(1, 0)
slot0_0.TypeBack = bit.lshift(1, 1)
slot0_0.TypeQuZhu = bit.lshift(1, 2)
slot0_0.TypeQingXun = bit.lshift(1, 3)
slot0_0.TypeZhongXun = bit.lshift(1, 4)
slot0_0.TypeZhanLie = bit.lshift(1, 5)
slot0_0.TypeHangMu = bit.lshift(1, 6)
slot0_0.TypeWeiXiu = bit.lshift(1, 7)
slot0_0.TypeQianTing = bit.lshift(1, 8)
slot0_0.TypeOther = bit.lshift(1, 9)
slot0_0.TypeIndexs = {
	slot0_0.TypeFront,
	slot0_0.TypeBack,
	slot0_0.TypeQuZhu,
	slot0_0.TypeQingXun,
	slot0_0.TypeZhongXun,
	slot0_0.TypeZhanLie,
	slot0_0.TypeHangMu,
	slot0_0.TypeWeiXiu,
	slot0_0.TypeQianTing,
	slot0_0.TypeOther
}
slot0_0.TypeAll = IndexConst.BitAll(slot0_0.TypeIndexs)

table.insert(slot0_0.TypeIndexs, 1, slot0_0.TypeAll)

slot0_0.TypeNames = {
	"index_all",
	"index_fleetfront",
	"index_fleetrear",
	"index_shipType_quZhu",
	"index_shipType_qinXun",
	"index_shipType_zhongXun",
	"index_shipType_zhanLie",
	"index_shipType_hangMu",
	"index_shipType_weiXiu",
	"index_shipType_qianTing",
	"index_other"
}

slot0_0.filterByType = function(slot0, slot1)
	local slot7, slot8
	if not slot1 or slot1 == slot0_0.TypeAll then
		return true
	end

	for slot5 = 2, #ShipIndexCfg.type do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 then
			slot7 = ShipIndexCfg.type[slot5].types

			if slot5 < 4 then
				slot8 = ShipIndexCfg.type[slot5].shipTypes

				if table.contains(slot7, slot0:getShipType()) then
					return true
				end

				if table.contains(slot7, slot0:getTeamType()) then
					return true
				end
			elseif table.contains(slot7, slot0:getShipType()) then
				return true
			end
		end
	end

	return false
end

slot0_0.SortUnlockable = bit.lshift(1, 0)
slot0_0.SortGotLock = bit.lshift(1, 1)
slot0_0.SortNotGet = bit.lshift(1, 2)
slot0_0.RoleProgress = {
	slot0_0.SortUnlockable,
	slot0_0.SortGotLock,
	slot0_0.SortNotGet
}
slot0_0.All = IndexConst.BitAll(slot0_0.RoleProgress)

table.insert(slot0_0.RoleProgress, 1, slot0_0.All)

slot0_0.RoleProgressName = {
	"memory_filter_option_3",
	"memory_filter_option_4",
	"memory_filter_option_5",
	"memory_filter_option_6"
}

slot0_0.filterRoleProgressBar = function(slot0, slot1)
	local slot2, slot8, slot14
	if not slot1 or slot1 == slot0_0.ProgressAll then
		return true
	end

	slot2 = getProxy(CollectionProxy):getShipGroup(slot0.ship_group)

	for slot6 = 2, #RoleIndexCfg.progress do
		if bit.band(bit.lshift(1, slot6 - 2), slot1) > 0 then
			slot8 = RoleIndexCfg.progress[slot6].types

			if #slot8 == 0 then
				return true
			end

			for slot12, slot13 in ipairs(slot8) do
				if slot13 == 1 then
					slot14 = pg.memory_template[slot0.memories[1]].story

					if slot2 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot14) and slot0.id ~= 501 then
						return true
					end
				elseif slot13 == 2 then
					if pg.NewStoryMgr.GetInstance():IsPlayed(pg.memory_template[slot0.memories[1]].story) then
						return true
					end
				elseif slot13 == 3 and not slot2 then
					return true
				end
			end
		end
	end

	return false
end

slot1 = {
	"CampUS",
	"CampEN",
	"CampJP",
	"CampDE",
	"CampCN",
	"CampITA",
	"CampSN",
	"CampFF",
	"CampMNF",
	"CampNL",
	"CampLDP",
	"CampMETA",
	"CampMot",
	"CampOther"
}

if LOCK_NATION_HNLMS then
	table.removebyvalue(slot1, "CampNL")
end

slot0_0.CampIndexs = {}

for slot5, slot6 in ipairs(slot1) do
	slot0_0[slot6] = bit.lshift(1, slot5 - 1)

	table.insert(slot0_0.CampIndexs, slot0_0[slot6])
end

slot0_0.CampAll = IndexConst.BitAll(slot0_0.CampIndexs)

table.insert(slot0_0.CampIndexs, 1, slot0_0.CampAll)

slot0_0.CampNames = {
	"word_shipNation_all",
	"word_shipNation_baiYing",
	"word_shipNation_huangJia",
	"word_shipNation_chongYing",
	"word_shipNation_tieXue",
	"word_shipNation_dongHuang",
	"word_shipNation_saDing",
	"word_shipNation_beiLian",
	"word_shipNation_ziyou",
	"word_shipNation_weixi",
	"word_shipNation_yujinwangguo",
	"word_shipNation_jinghuanlianmeng",
	"word_shipNation_meta_index",
	"word_shipNation_mot",
	"word_shipNation_other"
}

if LOCK_NATION_HNLMS then
	table.removebyvalue(slot0_0.CampNames, "word_shipNation_yujinwangguo")
end

slot0_0.filterByCamp = function(slot0, slot1)
	local slot2
	if not slot1 or slot1 == slot0_0.CampAll then
		return true
	end

	slot2 = underscore.to_array(ShipIndexCfg.camp)

	if LOCK_NATION_HNLMS then
		slot2 = underscore.filter(slot2, function (slot0)
			return #slot0.types ~= 1 or slot0.types[1] ~= Nation.NL
		end)
	end

	for slot6 = 2, #slot2 do
		if bit.band(bit.lshift(1, slot6 - 2), slot1) > 0 then
			for slot12, slot13 in ipairs(slot2[slot6].types) do
				if slot13 == Nation.LINK then
					if Nation.LINK <= slot0:getNation() then
						return true
					end
				elseif slot13 == slot0:getNation() then
					return true
				end
			end
		end
	end

	return false
end

slot0_0.RolefilterByCamp = function(slot0, slot1)
	local slot2
	if not slot1 or slot1 == slot0_0.CampAll then
		return true
	end

	slot2 = underscore.to_array(ShipIndexCfg.camp)

	if LOCK_NATION_HNLMS then
		slot2 = underscore.filter(slot2, function (slot0)
			return #slot0.types ~= 1 or slot0.types[1] ~= Nation.NL
		end)
	end

	for slot6 = 2, #slot2 do
		if bit.band(bit.lshift(1, slot6 - 2), slot1) > 0 then
			for slot12, slot13 in ipairs(slot2[slot6].types) do
				if slot13 == Nation.LINK then
					if Nation.LINK <= slot0.nationality then
						return true
					end
				elseif slot13 == slot0.nationality then
					return true
				end
			end
		end
	end

	return false
end

slot0_0.Rarity1 = bit.lshift(1, 0)
slot0_0.Rarity2 = bit.lshift(1, 1)
slot0_0.Rarity3 = bit.lshift(1, 2)
slot0_0.Rarity4 = bit.lshift(1, 3)
slot0_0.Rarity5 = bit.lshift(1, 4)
slot0_0.RarityIndexs = {
	slot0_0.Rarity1,
	slot0_0.Rarity2,
	slot0_0.Rarity3,
	slot0_0.Rarity4,
	slot0_0.Rarity5
}
slot0_0.RarityAll = IndexConst.BitAll(slot0_0.RarityIndexs)

table.insert(slot0_0.RarityIndexs, 1, slot0_0.RarityAll)

slot0_0.RarityNames = {
	"index_all",
	"index_rare2",
	"index_rare3",
	"index_rare4",
	"index_rare5",
	"index_rare6"
}

slot0_0.filterByRarity = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.RarityAll then
		return true
	end

	for slot5 = 2, #ShipIndexCfg.rarity do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 and table.contains(ShipIndexCfg.rarity[slot5].types, slot0:getRarity()) then
			return true
		end
	end

	return false
end

slot0_0.MetaRarityIndexs = {
	slot0_0.RarityAll,
	slot0_0.Rarity3,
	slot0_0.Rarity4
}
slot0_0.MetaRarityNames = {
	"index_all",
	"index_rare4",
	"index_rare5"
}
slot0_0.MetaExtraRepair = bit.lshift(1, 0)
slot0_0.MetaExtraTactics = bit.lshift(1, 1)
slot0_0.MetaExtraEnergy = bit.lshift(1, 2)
slot0_0.MetaExtraIndexs = {
	slot0_0.MetaExtraRepair,
	slot0_0.MetaExtraTactics,
	slot0_0.MetaExtraEnergy
}
slot0_0.MetaExtraAll = IndexConst.BitAll(slot0_0.MetaExtraIndexs)

table.insert(slot0_0.MetaExtraIndexs, 1, slot0_0.MetaExtraAll)

slot0_0.MetaExtraNames = {
	"index_no_limit",
	"index_meta_repair",
	"index_meta_tactics",
	"index_meta_energy"
}
slot0_0.ExtraSkin = bit.lshift(1, 0)
slot0_0.ExtraRemould = bit.lshift(1, 1)
slot0_0.Extrastrengthen = bit.lshift(1, 2)
slot0_0.ExtraUpgrade = bit.lshift(1, 3)
slot0_0.ExtraNotMaxLv = bit.lshift(1, 4)
slot0_0.ExtraAwakening = bit.lshift(1, 5)
slot0_0.ExtraAwakening2 = bit.lshift(1, 6)
slot0_0.ExtraSpecial = bit.lshift(1, 7)
slot0_0.ExtraProposeSkin = bit.lshift(1, 8)

if not LOCK_SP_WEAPON then
	slot0_0.ExtraUniqueSpWeapon = bit.lshift(1, 9)
	slot0_0.DRESSED = bit.lshift(1, 10)
	slot0_0.ExtraMarry = bit.lshift(1, 11)
else
	slot0_0.DRESSED = bit.lshift(1, 9)
	slot0_0.ExtraMarry = bit.lshift(1, 10)
end

slot0_0.ExtraIndexs = {
	slot0_0.ExtraSkin,
	slot0_0.ExtraRemould,
	slot0_0.Extrastrengthen,
	slot0_0.ExtraUpgrade,
	slot0_0.ExtraNotMaxLv,
	slot0_0.ExtraAwakening,
	slot0_0.ExtraAwakening2,
	slot0_0.ExtraSpecial,
	slot0_0.ExtraProposeSkin
}

if not LOCK_SP_WEAPON then
	table.insert(slot0_0.ExtraIndexs, slot0_0.ExtraUniqueSpWeapon)
end

table.insert(slot0_0.ExtraIndexs, slot0_0.DRESSED)
table.insert(slot0_0.ExtraIndexs, slot0_0.ExtraMarry)

slot0_0.ExtraAll = IndexConst.BitAll(slot0_0.ExtraIndexs)

table.insert(slot0_0.ExtraIndexs, 1, slot0_0.ExtraAll)

slot0_0.ExtraNames = {
	"index_no_limit",
	"index_skin",
	"index_reform_cw",
	"index_strengthen",
	"index_upgrade",
	"index_not_lvmax",
	"index_awakening",
	"index_awakening2",
	"index_special",
	"index_propose_skin"
}

if not LOCK_SP_WEAPON then
	slot0_0.ExtraNames[11] = "index_spweapon"
end

table.insert(slot0_0.ExtraNames, "index_dressed")
table.insert(slot0_0.ExtraNames, "index_marry")

slot0_0.filterByExtra = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.ExtraAll then
		return true
	end

	if slot1 == slot0_0.ExtraSkin then
		return slot0:hasAvailiableSkin()
	elseif slot1 == slot0_0.ExtraRemould then
		return slot0:isRemouldable() and not slot0:isAllRemouldFinish()
	elseif slot1 == slot0_0.Extrastrengthen then
		return not slot0:isMetaShip() and not slot0:isIntensifyMax()
	elseif slot1 == slot0_0.ExtraUpgrade then
		return slot0:canUpgrade()
	elseif slot1 == slot0_0.ExtraNotMaxLv then
		return slot0:notMaxLevelForFilter()
	elseif slot1 == slot0_0.ExtraAwakening then
		return slot0:isAwakening()
	elseif slot1 == slot0_0.ExtraAwakening2 then
		return slot0:isAwakening2()
	elseif slot1 == slot0_0.ExtraSpecial then
		return slot0:isSpecialFilter()
	elseif slot1 == slot0_0.ExtraProposeSkin then
		return slot0:hasProposeSkin()
	elseif slot1 == slot0_0.ExtraUniqueSpWeapon then
		return slot0:HasUniqueSpWeapon()
	elseif slot1 == slot0_0.DRESSED then
		return not slot0:IsDefaultSkin() and slot0:getRemouldSkinId() ~= slot0:getSkinId()
	elseif slot1 == slot0_0.ExtraMarry then
		return slot0.propose
	end

	return false
end

slot0_0.CollExtraSpecial = bit.lshift(1, 0)
slot0_0.CollExtraNotObtained = bit.lshift(1, 1)
slot0_0.CollExtraIndexs = {
	slot0_0.CollExtraSpecial,
	slot0_0.CollExtraNotObtained
}
slot0_0.CollExtraAll = IndexConst.BitAll(slot0_0.CollExtraIndexs)

table.insert(slot0_0.CollExtraIndexs, 1, slot0_0.CollExtraAll)

slot0_0.CollExtraNames = {
	"index_no_limit",
	"index_special",
	"index_not_obtained"
}

slot0_0.filterByCollExtra = function(slot0, slot1)
	local slot2
	if not slot1 or slot1 == slot0_0.CollExtraAll then
		return true
	end

	if slot1 == slot0_0.CollExtraSpecial then
		return slot0:isSpecialFilter()
	end

	if slot1 == slot0_0.CollExtraNotObtained then
		slot2 = slot0:getGroupId()

		if ShipGroup.getState(slot2, getProxy(CollectionProxy):getShipGroup(slot2), slot0:isRemoulded()) ~= ShipGroup.STATE_UNLOCK then
			return true
		end
	end

	return false
end

return slot0_0
