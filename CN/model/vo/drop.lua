local slot0_0
slot0_0 = class("Drop", import(".BaseVO"))

slot0_0.__index = function(slot0, slot1)
	if slot1 == "desc" then
		return HXSet.hxLan(rawget(slot0, "_desc"))
	end

	return slot0_0[slot1]
end

slot0_0.__newindex = function(slot0, slot1, slot2)
	if slot1 == "desc" then
		rawset(slot0, "_desc", slot2)
	else
		rawset(slot0, slot1, slot2)
	end
end

slot0_0.Create = function(slot0)
	local slot2, slot3, slot4
	slot2, slot3, slot4 = unpack(slot0)

	return slot0_0.New({
		count = slot4,
		id = slot3,
		type = slot2
	})
end

slot0_0.Change = function(slot0)
	if not getmetatable(slot0) then
		setmetatable(slot0, slot0_0)

		slot0.class = slot0_0

		slot0:InitConfig()
	else
		assert(instanceof(slot0, slot0_0))
	end

	return slot0
end

slot0_0.Ctor = function(slot0, slot1)
	assert(not getmetatable(slot1), "drop data should not has metatable")

	for slot5, slot6 in pairs(slot1) do
		slot0[slot5] = slot6
	end

	slot0:InitConfig()
end

slot0_0.InitConfig = function(slot0)
	if not slot0_0.inited then
		slot0_0.InitSwitch()
	end

	slot0.configId = slot0.id
	slot0.cfg = switch(slot0.type, slot0_0.ConfigCase, slot0_0.ConfigDefault, slot0)
end

slot0_0.getConfigTable = function(slot0)
	return slot0.cfg
end

slot0_0.getName = function(slot0)
	return slot0.name or slot0:getConfig("name")
end

slot0_0.getIcon = function(slot0_1)
	return switch(slot0_1.type, {
		[DROP_TYPE_GALLERY] = function ()
			return GalleryConst.DROP_ICON_PATH
		end,
		[DROP_TYPE_ICON_FRAME] = function ()
			return "Props/icon_frame"
		end,
		[DROP_TYPE_ISLAND_ITEM] = function ()
			local slot0, slot1
			slot0 = slot0_1
			slot1 = slot0
			slot0 = slot0.getConfig(slot1, "icon_normal")

			return slot0 ~= "" and slot0 or "island/" .. slot0_1:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function ()
			return "island/" .. slot0_1:getConfig("cmd_icon")
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function ()
			return "island/" .. pg.island_item_data_template[slot0_1:getConfig("invite_item")].icon
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function ()
			return "island/" .. slot0_1:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function ()
			return "island/" .. slot0_1:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function ()
			return "island/IslandFurnitureIcon/" .. slot0_1:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function ()
			return "island/" .. slot0_1:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function ()
			return slot0_1:getConfig("icon_normal")
		end,
		[DROP_TYPE_ISLAND_DRESS] = function ()
			return "island/IslandDressIcon/" .. slot0_1:getConfig("icon")
		end,
		[DROP_TYPE_ISLAND_ACTION] = function ()
			return "island/IslandActionIcon/" .. slot0_1:getConfig("resource")
		end,
		[DROP_TYPE_ISLAND_SKIN] = function ()
			return slot0_1:getConfig("icon_normal")
		end,
		[DROP_TYPE_CG] = function ()
			return "squareicon/" .. slot0_1:getConfig("prefab")
		end
	}, function ()
		return slot0_1:getConfig("icon")
	end)
end

slot0_0.getDefaultIcon = function(slot0)
	return switch(slot0.type, {
		[DROP_TYPE_DORM3D_FURNITURE] = function ()
			return "props/missing_icon_dorm"
		end,
		[DROP_TYPE_DORM3D_GIFT] = function ()
			return "props/missing_icon_dorm"
		end,
		[DROP_TYPE_DORM3D_SKIN] = function ()
			return "props/missing_icon_dorm"
		end,
		[DROP_TYPE_ISLAND_ITEM] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_OVERFLOWITEM] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_DRESS] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_SKIN] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_COLLECTION_FRAMENT] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_ACTION] = function ()
			return "props/missing_icon_island"
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function ()
			return "props/missing_icon_island"
		end
	}, function ()
		return "props/missing_icon"
	end)
end

slot0_0.getIslandRarity = function(slot0_1)
	return switch(slot0_1.type, {
		[DROP_TYPE_ISLAND_ITEM] = function ()
			return slot0_1:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function ()
			return slot0_1:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function ()
			return slot0_1:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_DRESS] = function ()
			return IslandItemRarity.ORANGE
		end,
		[DROP_TYPE_ISLAND_ACTION] = function ()
			return IslandItemRarity.ORANGE
		end,
		[DROP_TYPE_ITEM] = function ()
			return IslandItemRarity.ORANGE
		end,
		[DROP_TYPE_VITEM] = function ()
			return IslandItemRarity.ORANGE
		end
	}, function ()
		return IslandItemRarity.GREY
	end)
end

slot0_0.getCount = function(slot0)
	if slot0.type == DROP_TYPE_OPERATION or slot0.type == DROP_TYPE_LOVE_LETTER or slot0.type == DROP_TYPE_GALLERY or slot0.type == DROP_TYPE_CG or MallActivity.IsStaffDrop(slot0) then
		return 1
	else
		return slot0.count
	end
end

slot0_0.isLoveLetter = function(slot0)
	return slot0.type == DROP_TYPE_LOVE_LETTER or slot0.type == DROP_TYPE_ITEM and slot0:getConfig("type") == Item.LOVE_LETTER_TYPE
end

slot0_0.getOwnedCount = function(slot0)
	return switch(slot0.type, slot0_0.CountCase, slot0_0.CountDefault, slot0)
end

slot0_0.getOwnedLimit = function(slot0)
	return switch(slot0.type, slot0_0.LimitCase, slot0_0.LimitDefault, slot0)
end

slot0_0.getSubClass = function(slot0)
	return switch(slot0.type, slot0_0.SubClassCase, slot0_0.SubClassDefault, slot0)
end

slot0_0.getDropRarity = function(slot0)
	return switch(slot0.type, slot0_0.RarityCase, slot0_0.RarityDefault, slot0)
end

slot0_0.getDropRarityDorm = function(slot0)
	return switch(slot0.type, slot0_0.RarityCase, slot0_0.RarityDefaultDorm, slot0)
end

slot0_0.DropTrans = function(slot0, ...)
	return switch(slot0.type, slot0_0.TransCase, slot0_0.TransDefault, slot0, ...)
end

slot0_0.AddItemOperation = function(slot0)
	return switch(slot0.type, slot0_0.AddItemCase, slot0_0.AddItemDefault, slot0)
end

slot0_0.MsgboxIntroSet = function(slot0, ...)
	return switch(slot0.type, slot0_0.MsgboxIntroCase, slot0_0.MsgboxIntroDefault, slot0, ...)
end

slot0_0.UpdateDropTpl = function(slot0, ...)
	return switch(slot0.type, slot0_0.UpdateDropCase, slot0_0.UpdateDropDefault, slot0, ...)
end

slot0_0.UpdateCustomDropTpl = function(slot0, ...)
	return switch(slot0.type, slot0_0.UpdateCustomDropCase, slot0_0.UpdateCustomDropDefault, slot0, ...)
end

slot0_0.InitSwitch = function()
	slot0_0.inited = true
	slot0_0.ConfigCase = {
		[DROP_TYPE_RESOURCE] = function (slot0)
			slot1 = Item.getConfigData(id2ItemId(slot0.id))
			slot0.desc = slot1.display

			return slot1
		end,
		[DROP_TYPE_ITEM] = function (slot0)
			local slot1
			slot1 = Item.getConfigData(slot0.id)
			slot0.desc = slot1.display

			if slot1.type == Item.LOVE_LETTER_TYPE then
				slot0.desc = string.gsub(slot0.desc, "$1", ShipGroup.getDefaultShipNameByGroupID(slot0.extra))
			end

			return slot1
		end,
		[DROP_TYPE_VITEM] = function (slot0)
			slot1 = Item.getConfigData(slot0.id)

			assert(slot1, slot0.id)

			slot0.desc = slot1.display

			return slot1
		end,
		[DROP_TYPE_LOVE_LETTER] = function (slot0)
			slot1 = Item.getConfigData(slot0.id)
			slot0.desc = string.gsub(slot1.display, "$1", ShipGroup.getDefaultShipNameByGroupID(slot0.count))

			return slot1
		end,
		[DROP_TYPE_EQUIP] = function (slot0)
			slot1 = Equipment.getConfigData(slot0.id)
			slot0.desc = slot1.descrip

			return slot1
		end,
		[DROP_TYPE_SHIP] = function (slot0)
			local slot1
			slot1 = pg.ship_data_statistics[slot0.id]
			slot2, slot3, slot4 = ShipWordHelper.GetWordAndCV(slot1.skin_id, ShipWordHelper.WORD_TYPE_DROP)
			slot0.desc = slot4 or i18n("ship_drop_desc_default")
			slot0.ship = Ship.New({
				configId = slot0.id,
				skin_id = slot0.skinId,
				propose = slot0.propose
			})
			slot0.ship.remoulded = slot0.remoulded
			slot0.ship.virgin = slot0.virgin

			return slot1
		end,
		[DROP_TYPE_FURNITURE] = function (slot0)
			slot1 = pg.furniture_data_template[slot0.id]
			slot0.desc = slot1.describe

			return slot1
		end,
		[DROP_TYPE_SKIN] = function (slot0)
			local slot1
			slot1 = pg.ship_skin_template[slot0.id]

			if slot1.skin_type == ShipSkin.SKIN_TYPE_TB then
				slot2, slot3, slot0.desc = EducateCharWordHelper.GetWordAndCV(NewEducateHelper.GetSecIdBySkinId(slot0.id), EducateCharWordHelper.WORD_KEY_LOGIN)
			else
				slot2, slot3, slot0.desc = ShipWordHelper.GetWordAndCV(slot0.id, ShipWordHelper.WORD_TYPE_DROP)
			end

			return slot1
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function (slot0)
			local slot1
			slot1 = pg.ship_skin_template[slot0.id]

			if slot1.skin_type == ShipSKin.SKIN_TYPE_TB then
				slot2, slot3, slot0.desc = EducateCharWordHelper.GetWordAndCV(NewEducateHelper.GetSecIdBySkinId(slot0.id), EducateCharWordHelper.WORD_KEY_LOGIN)
			else
				slot2, slot3, slot0.desc = ShipWordHelper.GetWordAndCV(slot0.id, ShipWordHelper.WORD_TYPE_DROP)
			end

			return slot1
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function (slot0)
			slot1 = pg.equip_skin_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0)
			slot1 = pg.world_item_data_template[slot0.id]
			slot0.desc = slot1.display

			return slot1
		end,
		[DROP_TYPE_ICON_FRAME] = function (slot0)
			slot1 = pg.item_data_frame[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_CHAT_FRAME] = function (slot0)
			return pg.item_data_chat[slot0.id]
		end,
		[DROP_TYPE_SPWEAPON] = function (slot0)
			slot1 = pg.spweapon_data_statistics[slot0.id]
			slot0.desc = slot1.descrip

			return slot1
		end,
		[DROP_TYPE_RYZA_DROP] = function (slot0)
			slot0.item = AtelierMaterial.New({
				configId = slot0.id
			})
			slot0.desc = slot0.item:GetDesc()

			return pg.activity_ryza_item[slot0.id]
		end,
		[DROP_TYPE_OPERATION] = function (slot0)
			local slot1
			slot0.ship = getProxy(BayProxy):getShipById(slot0.count)
			slot1 = pg.ship_data_statistics[slot0.ship.configId]
			slot2, slot3, slot4 = ShipWordHelper.GetWordAndCV(slot1.skin_id, ShipWordHelper.WORD_TYPE_DROP)
			slot0.desc = slot4 or i18n("ship_drop_desc_default")

			return slot1
		end,
		[DROP_TYPE_STRATEGY] = function (slot0)
			return slot0.isWorldBuff and pg.world_SLGbuff_data[slot0.id] or pg.strategy_data_template[slot0.id]
		end,
		[DROP_TYPE_EMOJI] = function (slot0)
			slot1 = pg.emoji_template[slot0.id]
			slot0.name = slot1.item_name
			slot0.desc = slot1.item_desc

			return slot1
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function (slot0)
			slot1 = WorldCollectionProxy.GetCollectionTemplate(slot0.id)
			slot0.desc = slot1.name

			return slot1
		end,
		[DROP_TYPE_META_PT] = function (slot0)
			slot2 = Item.getConfigData(pg.ship_strengthen_meta[slot0.id].itemid)
			slot0.desc = slot2.display

			return slot2
		end,
		[DROP_TYPE_WORKBENCH_DROP] = function (slot0)
			slot0.item = WorkBenchItem.New({
				configId = slot0.id
			})
			slot0.desc = slot0.item:GetDesc()

			return pg.activity_workbench_item[slot0.id]
		end,
		[DROP_TYPE_BUFF] = function (slot0)
			slot1 = pg.benefit_buff_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_COMMANDER_CAT] = function (slot0)
			slot1 = pg.commander_data_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_ITEM] = function (slot0)
			slot1 = pg.island_item_data_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function (slot0)
			slot0.desc = ""

			return pg.island_ability_template[slot0.id]
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function (slot0)
			slot1 = pg.island_chara_template[slot0.id]
			slot0.desc = pg.island_item_data_template[slot1.invite_item].desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function (slot0)
			slot1 = pg.island_furniture_template[slot0.id]
			slot0.desc = slot1.describe

			return slot1
		end,
		[DROP_TYPE_ISLAND_DRESS] = function (slot0)
			slot1 = pg.island_dress_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_SKIN] = function (slot0)
			slot1 = pg.island_skin_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_ACTION] = function (slot0)
			slot1 = pg.island_action[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function (slot0)
			slot1 = pg.island_speedup_ticket[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function (slot0)
			slot1 = pg.island_card_diy[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_TRANS_ITEM] = function (slot0)
			return pg.drop_data_restore[slot0.id]
		end,
		[DROP_TYPE_DORM3D_FURNITURE] = function (slot0)
			slot1 = pg.dorm3d_furniture_template[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_DORM3D_GIFT] = function (slot0)
			slot1 = pg.dorm3d_gift[slot0.id]
			slot0.desc = slot1.display

			return slot1
		end,
		[DROP_TYPE_DORM3D_SKIN] = function (slot0)
			slot0.desc = ""

			return pg.dorm3d_resource[slot0.id]
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function (slot0)
			slot1 = pg.livingarea_cover[slot0.id]
			slot0.desc = slot1.desc

			return slot1
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function (slot0)
			return pg.item_data_battleui[slot0.id]
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function (slot0)
			return pg.item_virtual_data_statistics[pg.activity_medal_template[slot0.id].item]
		end,
		[DROP_TYPE_CG] = function (slot0)
			slot1 = pg.ship_skin_illustration[slot0.id]

			assert(slot1, slot0.id)

			slot0.name = slot1.name
			slot0.desc = slot1.name_illustration

			return slot1
		end,
		[DROP_TYPE_GALLERY] = function (slot0)
			slot1 = pg.gallery_config[slot0.id]

			assert(slot1, slot0.id)

			slot0.desc = slot1.illustrate

			return slot1
		end,
		[DROP_TYPE_HOLIDAY_VILLA] = function (slot0)
			slot1 = Item.getConfigData(slot0.id)

			assert(slot1, slot0.id)

			slot0.desc = slot1.display

			return slot1
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function (slot0)
			return pg.island_collection[slot0.id]
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function (slot0)
			slot2 = pg.island_item_data_template[pg.island_set.season_pt_show.key_value_int]
			slot0.desc = slot2.desc

			return slot2
		end
	}

	slot0_0.ConfigDefault = function(slot0)
		local slot1, slot2, slot3
		slot1 = slot0.type
		slot3 = slot1

		if tonumber(slot3) and DROP_TYPE_USE_ACTIVITY_DROP < slot1 then
			slot2 = pg.activity_drop_type[slot1].relevance

			return slot2 and pg[slot2][slot0.id]
		end
	end

	slot0_0.CountCase = {
		[DROP_TYPE_RESOURCE] = function (slot0)
			return getProxy(PlayerProxy):getRawData():getResById(slot0.id), true
		end,
		[DROP_TYPE_ITEM] = function (slot0)
			local slot1
			slot1 = getProxy(BagProxy):getItemCountById(slot0.id)

			if slot0:getConfig("type") == Item.LOVE_LETTER_TYPE then
				return math.min(slot1, 1), true
			else
				return slot1, true
			end
		end,
		[DROP_TYPE_EQUIP] = function (slot0)
			slot1 = slot0:getConfig("group")

			assert(pg.equip_data_template.get_id_list_by_group[slot1], "equip groupId not exist")

			return underscore.reduce(pg.equip_data_template.get_id_list_by_group[slot1], 0, function (slot0, slot1)
				local slot2
				slot2 = getProxy(EquipmentProxy):getEquipmentById(slot1)

				return slot0 + (slot2 and slot2.count or 0) + getProxy(BayProxy):GetEquipCountInShips(slot1)
			end)
		end,
		[DROP_TYPE_SHIP] = function (slot0)
			return getProxy(BayProxy):getConfigShipCount(slot0.id)
		end,
		[DROP_TYPE_FURNITURE] = function (slot0)
			return getProxy(DormProxy):getRawData():GetOwnFurnitureCount(slot0.id)
		end,
		[DROP_TYPE_STRATEGY] = function (slot0)
			return slot0.count, tobool(slot0.count)
		end,
		[DROP_TYPE_SKIN] = function (slot0)
			return getProxy(ShipSkinProxy):getSkinCountById(slot0.id)
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function (slot0)
			return getProxy(ShipSkinProxy):getSkinCountById(slot0.id)
		end,
		[DROP_TYPE_VITEM] = function (slot0_2)
			local slot1, slot4
			slot1 = slot0_2:getConfig("album_config")

			if type(slot1) == "table" and (slot1[1] == Task.MEDAL_TYPE_TROPHY or slot1[1] == Task.MEDAL_TYPE_ACT) then
				return Task.OwnSpAward({
					slot0_2.type,
					slot0_2.id,
					slot0_2.count
				}) and 1 or 0
			end

			slot4 = slot0_2:getConfig("virtual_type")

			return switch(slot4, {
				[22] = function ()
					local slot0
					slot0 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					return slot0 and slot0.data1 or 0, true
				end,
				[101] = function ()
					local slot0
					slot0 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					return slot0 and slot0.data1 or 0
				end,
				[103] = function ()
					local slot2, slot0_3
					slot0_3 = getProxy(ActivityProxy)
					slot2 = slot0_2
					slot0_3 = slot0_3:getActivityById(slot2:getConfig("link_id"))
					slot2 = slot0_3:getConfig("type")

					return switch(slot2, {
						[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = function ()
							return slot0_3.data4
						end
					}, function ()
						assert(false)
					end)
				end,
				[104] = function ()
					local slot0
					slot0 = getProxy(CollectionProxy):GetTrophyById(slot0_2:getConfig("link_id"))

					if slot0 and (slot0:canClaimed() or slot0:isClaimed()) then
						return 1
					else
						return 0
					end
				end
			}, function ()
				return nil
			end)
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function (slot0)
			local slot1
			slot1 = getProxy(EquipmentProxy):getEquipmnentSkinById(slot0.id)

			return (slot1 and slot1.count or 0) + getProxy(BayProxy):GetEquipSkinCountInShips(slot0.id)
		end,
		[DROP_TYPE_RYZA_DROP] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[slot0.type].activity_id)

			if not slot1 then
				return 0
			end

			slot2 = slot1:GetItemById(slot0.id)

			return slot2 and slot2.count or 0
		end,
		[DROP_TYPE_ICON_FRAME] = function (slot0)
			local slot1
			slot1 = getProxy(AttireProxy):getAttireFrame(AttireConst.TYPE_ICON_FRAME, slot0.id)

			return slot1 and slot1:isOwned() and 1 or 0
		end,
		[DROP_TYPE_CHAT_FRAME] = function (slot0)
			local slot1
			slot1 = getProxy(AttireProxy):getAttireFrame(AttireConst.TYPE_CHAT_FRAME, slot0.id)

			return slot1 and slot1:isOwned() and 1 or 0
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0)
			local slot1
			slot1 = nowWorld()

			if slot1.type ~= World.TypeFull then
				assert(false)

				return 0, false
			else
				return slot1:GetInventoryProxy():GetItemCount(slot0.id), false
			end
		end,
		[DROP_TYPE_COMMANDER_CAT] = function (slot0)
			return getProxy(CommanderProxy):GetSameConfigIdCommanderCount(slot0.id)
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function (slot0)
			local slot1
			slot1 = getProxy(LivingAreaCoverProxy):GetCover(slot0.id)

			return slot1 and slot1:IsUnlock() and 1 or 0
		end,
		[DROP_TYPE_DORM3D_GIFT] = function (slot0)
			return getProxy(ApartmentProxy):getGiftCount(slot0.id), true
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function (slot0)
			slot1 = getProxy(AttireProxy):getAttireFrame(AttireConst.TYPE_COMBAT_UI_STYLE, slot0.id)

			return 1
		end,
		[DROP_TYPE_ISLAND_ITEM] = function (slot0)
			local slot2
			slot1 = 0
			slot2 = getProxy(IslandProxy):GetIsland()

			if slot2 then
				slot1 = slot2:GetInventoryAgency():GetOwnCount(slot0.id)
			end

			return slot1
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function (slot0)
			return 0
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function (slot0)
			return 0
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function (slot0)
			local slot1
			slot1 = getProxy(IslandProxy):GetIsland()

			if slot1 then
				for slot6, slot7 in ipairs(slot1:GetAgoraAgency():GetFurnitures()) do
					if slot7.id == slot0.id then
						return slot7.count
					end
				end
			end

			return 0
		end,
		[DROP_TYPE_CG] = function (slot0)
			return getProxy(PlayerProxy):getRawData():ExistCgId(slot0.id) and 1 or 0, true
		end,
		[DROP_TYPE_ISLAND_DRESS] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(IslandProxy):GetIsland()

			if slot1 then
				slot2 = slot0:getConfig("belongto")

				if slot2 == 1 then
					return slot1:GetDressUpAgency():CheckOwnDress(slot0.id) and 1 or 0
				elseif slot2 == 2 then
					return slot1:GetCharacterAgency():GetDressIdRealCount(slot0.id)
				end
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_SKIN] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(IslandProxy)

			if not slot1 then
				return 0
			end

			slot2 = slot1:GetIsland()

			if slot2 then
				return slot2:GetCharacterAgency():CheckSkinIsOwned(slot0.id) and 1 or 0
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_ACTION] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(IslandProxy)

			if not slot1 then
				return 0
			end

			slot2 = slot1:GetIsland()

			if slot2 then
				return slot2:GetActionAgency():ExistAction(slot0.id) and 1 or 0
			end

			return 0
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(IslandProxy)

			if not slot1 then
				return 0
			end

			slot2 = slot1:GetIsland()

			if slot2 then
				return slot2:GetSeasonAgency():GetSeason():GetPt()
			end

			return 0
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(IslandProxy)

			if not slot1 then
				return 0
			end

			slot2 = slot1:GetIsland()

			if slot2 then
				return slot2:GetCardDiyAgency():GetIdCount(slot0.id)
			end

			return 0
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function (slot0)
			local slot1
			slot1 = getProxy(PlayerProxy):getRawData()

			return slot1 and slot1:getActivityMedalExist(slot0.id) and 1 or 0
		end,
		[DROP_TYPE_GALLERY] = function (slot0)
			return GalleryConst.isUnlocked(slot0.id) and 1 or 0, true
		end
	}

	slot0_0.CountDefault = function(slot0)
		local slot1
		slot1 = slot0.type

		if DROP_TYPE_USE_ACTIVITY_DROP < slot1 then
			return getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[slot1].activity_id):getVitemNumber(slot0.id)
		else
			return 0, false
		end
	end

	slot0_0.LimitCase = {
		[DROP_TYPE_FURNITURE] = function (slot0)
			return slot0:getConfig("count")
		end,
		[DROP_TYPE_ICON_FRAME] = function (slot0)
			return 1
		end,
		[DROP_TYPE_CHAT_FRAME] = function (slot0)
			return 1
		end,
		[DROP_TYPE_SKIN] = function (slot0)
			return 1
		end,
		[DROP_TYPE_CG] = function (slot0)
			return 1
		end
	}

	slot0_0.LimitDefault = function(slot0)
		return 0
	end

	slot0_0.SubClassCase = {
		[DROP_TYPE_RESOURCE] = function (slot0)
		end,
		[DROP_TYPE_ITEM] = function (slot0)
			return Item.New(slot0)
		end,
		[DROP_TYPE_VITEM] = function (slot0)
			return Item.New(slot0)
		end,
		[DROP_TYPE_EQUIP] = function (slot0)
			return Equipment.New(slot0)
		end,
		[DROP_TYPE_LOVE_LETTER] = function (slot0)
			return Item.New({
				count = 1,
				id = slot0.id,
				extra = slot0.count
			})
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0)
			return WorldItem.New(slot0)
		end
	}

	slot0_0.SubClassDefault = function(slot0)
		assert(false, string.format("drop type %d without subClass", slot0.type))
	end

	slot0_0.RarityCase = {
		[DROP_TYPE_RESOURCE] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_ITEM] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_EQUIP] = function (slot0)
			return slot0:getConfig("rarity") - 1
		end,
		[DROP_TYPE_SHIP] = function (slot0)
			return slot0:getConfig("rarity") - 1
		end,
		[DROP_TYPE_FURNITURE] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_SKIN] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_VITEM] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_BUFF] = function (slot0)
			return ItemRarity.Purple
		end,
		[DROP_TYPE_COMMANDER_CAT] = function (slot0)
			return slot0:getConfig("rarity") - 1
		end,
		[DROP_TYPE_DORM3D_FURNITURE] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_DORM3D_SKIN] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function (slot0)
			return slot0:getConfig("rare")
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_ITEM] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function (slot0)
			return slot0:getConfig("rarity")
		end,
		[DROP_TYPE_ISLAND_DRESS] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_ISLAND_SKIN] = function (slot0)
			return ItemRarity.Gold
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_GALLERY] = function (slot0)
			return ItemRarity.Gold
		end,
		[DROP_TYPE_CG] = function (slot0)
			return ItemRarity.Gold
		end
	}

	slot0_0.RarityDefault = function(slot0)
		return slot0:getConfig("rarity") or ItemRarity.Gray
	end

	slot0_0.RarityDefaultDorm = function(slot0)
		return slot0:getConfig("rarity") or ItemRarity.Purple
	end

	slot0_0.TransCase = {
		[DROP_TYPE_TRANS_ITEM] = function (slot0)
			slot1 = Drop.New({
				type = slot0:getConfig("type"),
				id = slot0:getConfig("resource_type"),
				count = slot0:getConfig("resource_num") * slot0.count
			})
			slot2 = Drop.New({
				type = slot0:getConfig("target_type"),
				id = slot0:getConfig("target_id"),
				count = slot0.count
			})

			PlayerConst.UpdateLinkActivity({
				slot2
			})

			slot1.name = string.format("%s(%s)", slot1:getName(), slot2:getName())

			return slot1
		end,
		[DROP_TYPE_RESOURCE] = function (slot0)
			slot4 = ActivityConst.ACTIVITY_TYPE_PT_CRUSING

			for slot4, slot5 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot4)) do
				if pg.battlepass_event_pt[slot5.id].pt == slot0.id then
					return nil, slot0
				end
			end

			slot4 = ActivityConst.ACTIVITY_TYPE_PT_HEI5

			for slot4, slot5 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot4)) do
				if pg.black_friday_battlepass_event_pt[slot5.id].pt == slot0.id then
					return nil, slot0
				end
			end

			return slot0
		end,
		[DROP_TYPE_OPERATION] = function (slot0)
			if slot0.id ~= 3 then
				return nil
			end

			return slot0
		end,
		[DROP_TYPE_EMOJI] = function (slot0)
			return nil, slot0
		end,
		[DROP_TYPE_VITEM] = function (slot0_2, slot1, slot2_2)
			local slot4
			assert(slot0_2:getConfig("type") == 0, "item type error:must be virtual type from " .. slot0_2.id)

			slot4 = slot0_2:getConfig("virtual_type")

			return switch(slot4, {
				function ()
					if slot0_2:getConfig("link_id") == ActivityConst.LINLK_DUNHUANG_ACT then
						return nil, slot0_2
					end

					return slot0_2
				end,
				[6] = function ()
					local slot0, slot1, slot2, slot3
					slot0 = slot2_2.taskId
					slot1 = getProxy(ActivityProxy)
					slot2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

					if slot2 then
						slot3 = slot2.data1KeyValueList[1]
						slot3[slot0] = defaultValue(slot3[slot0], 0) + slot0_2.count

						slot1:updateActivity(slot2)
					end

					return nil, slot0_2
				end,
				[13] = function ()
					local slot0, slot1
					slot0 = slot0_2:getName()
					slot1 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if not slot1 or slot1:isEnd() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("coupon_timeout_tip", slot0))

						return nil
					elseif slot1:IsMaxCnt() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("coupon_repeat_tip", slot0))

						return nil
					else
						return slot0_2, nil
					end
				end,
				[17] = function ()
					local slot0
					slot0 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if slot0.data1 < 1 then
						return Drop.New({
							count = 1,
							type = DROP_TYPE_SHIP,
							id = slot0:getConfig("config_id")
						}), slot0_2
					else
						return Drop.New({
							id = 3,
							type = DROP_TYPE_OPERATION,
							count = slot0.data2
						}), slot0_2
					end
				end,
				[21] = function ()
					return nil, slot0_2
				end,
				[28] = function ()
					local slot0
					slot0 = Drop.New({
						type = slot0_2.type,
						id = slot0_2.id,
						count = math.floor(slot0_2.count / 1000)
					})

					return slot0, Drop.New({
						type = slot0_2.type,
						id = slot0_2.id,
						count = slot0_2.count - math.floor(slot0_2.count / 1000)
					})
				end
			}, function ()
				return slot0_2
			end)
		end,
		[DROP_TYPE_SHIP] = function (slot0, slot1)
			local slot2
			if Ship.isMetaShipByConfigID(slot0.id) and Player.isMetaShipNeedToTrans(slot0.id) then
				slot2 = table.indexof(slot1, slot0.id, 1)

				if slot2 then
					table.remove(slot1, slot2)
				else
					slot4 = Drop.New(Player.metaShip2Res(slot0.id)[1])

					getProxy(BayProxy):addMetaTransItemMap(slot0.id, slot4)

					return slot0, slot4
				end
			end

			return slot0
		end,
		[DROP_TYPE_SKIN] = function (slot0)
			slot0.isNew = not getProxy(ShipSkinProxy):hasNonLimitSkin(slot0.id)

			return slot0
		end,
		[DROP_TYPE_BUFF] = function (slot0)
			return nil, slot0
		end,
		[DROP_TYPE_CG] = function (slot0)
			slot0.isNew = not getProxy(PlayerProxy):getRawData():ExistCgId(slot0.id)

			return slot0
		end
	}

	slot0_0.TransDefault = function(slot0)
		return slot0
	end

	slot0_0.AddItemCase = {
		[DROP_TYPE_RESOURCE] = function (slot0)
			slot1 = id2res(slot0.id)

			assert(slot1, "res should be defined: " .. slot0.id)

			slot2 = getProxy(PlayerProxy)
			slot3 = slot2:getData()

			slot3:addResources({
				[slot1] = slot0.count
			})
			slot2:updatePlayer(slot3)
		end,
		[DROP_TYPE_ITEM] = function (slot0)
			local slot2
			if slot0:getConfig("type") == Item.EXP_BOOK_TYPE then
				slot2 = math.min(slot0:getConfig("max_num") - getProxy(BagProxy):getItemCountById(slot0.id), slot0.count)

				if slot2 > 0 then
					getProxy(BagProxy):addItemById(slot0.id, slot2)
				end
			else
				getProxy(BagProxy):addItemById(slot0.id, slot0.count, slot0.extra)
			end
		end,
		[DROP_TYPE_LOVE_LETTER] = function (slot0)
			slot1 = slot0:getSubClass()

			getProxy(BagProxy):addItemById(slot1.id, slot1.count, slot1.extra)
		end,
		[DROP_TYPE_EQUIP] = function (slot0)
			getProxy(EquipmentProxy):addEquipmentById(slot0.id, slot0.count)
		end,
		[DROP_TYPE_SHIP] = function (slot0)
		end,
		[DROP_TYPE_FURNITURE] = function (slot0)
			local slot2
			slot1 = getProxy(DormProxy)
			slot2 = Furniture.New({
				id = slot0.id,
				count = slot0.count
			})

			if slot2:isRecordTime() then
				slot2.date = pg.TimeMgr.GetInstance():GetServerTime()
			end

			slot3 = slot1:getRawData()

			slot3:AddFurniture(slot2)
			slot1:updateDrom(slot3, BackYardConst.DORM_UPDATE_TYPE_FURNITURE)
		end,
		[DROP_TYPE_SKIN] = function (slot0)
			local slot1
			slot1 = getProxy(ShipSkinProxy)

			slot1:addSkin(ShipSkin.New({
				id = slot0.id
			}))
		end,
		[DROP_TYPE_VITEM] = function (slot0_2)
			local slot2
			slot0_2 = slot0_2:getSubClass()

			assert(slot0_2:isVirtualItem(), "item type error(virtual item)>>" .. slot0_2.id)

			slot2 = slot0_2:getConfig("virtual_type")

			switch(slot2, {
				[0] = function ()
					getProxy(ActivityProxy):addVitemById(slot0_2.id, slot0_2.count)
				end,
				function ()
					local slot0, slot1, slot2
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0_2:getConfig("link_id")
					slot2 = nil
					slot2 = (slot1 <= 0 or slot0:getActivityById(slot1)) and slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)

					if slot2 and not slot2:isEnd() then
						if not table.contains(slot2.data1_list, slot0_2.id) then
							table.insert(slot2.data1_list, slot0_2.id)
						end

						slot0:updateActivity(slot2)
					end
				end,
				function ()
					local slot0, slot8, slot9
					slot0 = getProxy(ActivityProxy)

					for slot5, slot6 in ipairs(slot0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_VOTE)) do
						slot6.data1 = slot6.data1 + slot0_2.count
						slot8 = pg.activity_vote[slot6:getConfig("config_id")]

						if slot8 and slot8.ticket_id_period == slot0_2.id then
							slot6.data3 = slot6.data3 + slot0_2.count
						end

						slot0:updateActivity(slot6)

						slot9 = pg.ToastMgr.GetInstance()

						slot9:ShowToast(pg.ToastMgr.TYPE_VOTE, {
							ptId = slot0_2.id,
							ptCount = slot0_2.count
						})
					end
				end,
				[4] = function ()
					local slot1
					slot1 = getProxy(ColoringProxy):getColorItems()
					slot1[slot0_2.id] = (slot1[slot0_2.id] or 0) + slot0_2.count
				end,
				[6] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

					if slot1 then
						slot1.data3 = slot1.data3 + slot0_2.count

						slot0:updateActivity(slot1)
					end
				end,
				[7] = function ()
					local slot0
					slot0 = getProxy(ChapterProxy)

					slot0:updateRemasterTicketsNum(math.min(slot0.remasterTickets + slot0_2.count, pg.gameset.reactivity_ticket_max.key_value))
				end,
				[9] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

					if slot1 then
						slot1.data1_list[1] = slot1.data1_list[1] + slot0_2.count

						slot0:updateActivity(slot1)
					end
				end,
				[11] = function ()
					local slot1
					slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_RED_PACKETS)

					if slot1 and not slot1:isEnd() then
						slot1.data1 = slot1.data1 + slot0_2.count
					end
				end,
				[12] = function ()
					local slot1
					slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF)

					if slot1 and not slot1:isEnd() then
						slot1.data1KeyValueList[1][slot0_2.id] = (slot1.data1KeyValueList[1][slot0_2.id] or 0) + slot0_2.count
					end
				end,
				[13] = function ()
					local slot0
					slot0 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if slot0:IsMaxCnt() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("common_already owned"))

						return
					end

					slot0.data1 = slot0.data1 + slot0_2.count

					getProxy(ActivityProxy):updateActivity(slot0)
				end,
				[14] = function ()
					local slot0
					slot0 = nowWorld():GetBossProxy()

					if WorldBossConst.WORLD_BOSS_ITEM_ID == slot0_2.id then
						slot0:AddSummonPt(slot0_2.count)
					elseif WorldBossConst.WORLD_PAST_BOSS_ITEM_ID == slot0_2.id then
						slot0:AddSummonPtOld(slot0_2.count)
					end
				end,
				[15] = function ()
					local slot0, slot1, slot2
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0:getActivityById(slot0_2:getConfig("link_id"))

					if not slot1 or slot1:isEnd() then
						return
					end

					if slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE then
						slot2 = pg.activity_event_grid[slot1.data1]

						if slot0_2.id == slot2.ticket_item then
							slot1.data2 = slot1.data2 + slot0_2.count
						elseif slot0_2.id == slot2.explore_item then
							slot1.data3 = slot1.data3 + slot0_2.count
						end
					elseif slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_EXPEDITION then
						slot1.data3 = slot1.data3 + slot0_2.count
					end

					slot0:updateActivity(slot1)
				end,
				[16] = function ()
					local slot0
					slot0 = getProxy(ActivityProxy)

					for slot5, slot6 in pairs(slot0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHAKE_BEADS)) do
						if slot6 and not slot6:isEnd() and slot0_2.id == slot6:getConfig("config_id") then
							slot6.data1 = slot6.data1 + slot0_2.count

							slot0:updateActivity(slot6)
						end
					end
				end,
				[17] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0:getActivityById(slot0_2:getConfig("link_id"))

					if not slot1 or slot1:isEnd() then
						return
					end

					slot1.data1 = 2

					slot0:updateActivity(slot1)
				end,
				[20] = function ()
					local slot0, slot1, slot2, slot5
					slot0 = getProxy(BagProxy)
					slot1 = pg.gameset.urpt_chapter_max.description
					slot2 = slot1[1]
					slot5 = math.min(slot1[2] - slot0:GetLimitCntById(slot2), slot0_2.count)

					if slot5 > 0 then
						slot0:addItemById(slot2, slot5)
						slot0:AddLimitCnt(slot2, slot5)
					end
				end,
				[21] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0:getActivityById(slot0_2:getConfig("link_id"))

					if slot1 and not slot1:isEnd() then
						slot1.data2 = 1

						slot0:updateActivity(slot1)
					end
				end,
				[22] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0:getActivityById(slot0_2:getConfig("link_id"))

					if slot1 and not slot1:isEnd() then
						slot1.data1 = slot1.data1 + slot0_2.count

						slot0:updateActivity(slot1)
					end
				end,
				[23] = function ()
					local slot0, slot1, slot2
					slot0 = (function ()
						for slot3, slot4 in ipairs(pg.gameset.package_lv.description) do
							if slot0_2.id == slot4[1] then
								return slot4[2]
							end
						end
					end)()

					assert(slot0)

					slot1 = getProxy(PlayerProxy)
					slot2 = slot1:getData()

					slot2:addExpToLevel(slot0)
					slot1:updatePlayer(slot2)
				end,
				[24] = function ()
					local slot1
					slot1 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if slot1 and not slot1:isEnd() and slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_HOTSPRING then
						slot1.data2 = slot1.data2 + slot0_2.count

						getProxy(ActivityProxy):updateActivity(slot1)
					end
				end,
				[25] = function ()
					local slot0, slot1, slot2, slot3
					slot0 = getProxy(ActivityProxy)
					slot1 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_FIREWORK)

					if slot1 and not slot1:isEnd() then
						slot1.data1 = slot1.data1 - 1

						if not table.contains(slot1.data1_list, slot0_2.id) then
							table.insert(slot1.data1_list, slot0_2.id)
						end

						slot0:updateActivity(slot1)

						slot2 = slot0_2:getConfig("link_id")

						if slot2 > 0 then
							slot3 = slot0:getActivityById(slot2)

							if slot3 and not slot3:isEnd() then
								slot3.data1 = slot3.data1 + 1

								slot0:updateActivity(slot3)
							end
						end
					end
				end,
				[26] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = Clone(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING))

					if slot1 and not slot1:isEnd() then
						slot1.data1 = slot1.data1 + slot0_2.count

						slot0:updateActivity(slot1)
					end
				end,
				[27] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = Clone(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN))

					if slot1 and not slot1:isEnd() then
						slot1:AddExp(slot0_2.count)
						slot0:updateActivity(slot1)
					end
				end,
				[28] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = Clone(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN))

					if slot1 and not slot1:isEnd() then
						slot1:AddGold(slot0_2.count)
						slot0:updateActivity(slot1)
					end
				end,
				[29] = function ()
					local slot0, slot1
					slot0 = getProxy(ActivityProxy)
					slot1 = Clone(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_PT_HEI5))

					if slot1 and not slot1:isEnd() then
						slot1.data1 = slot1.data1 + slot0_2.count

						slot0:updateActivity(slot1)
					end
				end,
				[30] = function ()
					local slot1, slot2
					slot1 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if not slot1 or slot1:isEnd() then
						return
					end

					slot2 = slot0_2.count

					if slot1:IsLimitExpItem(slot0_2.id) then
						slot1:AddDailyProgress(getProxy(LoveLetterProxy):AddLoveLetterExp(slot1:GetTargetGroupId(), slot1:FilterExp(slot2)))
					else
						slot2 = getProxy(LoveLetterProxy):AddLoveLetterExp(slot1:GetTargetGroupId(), slot2)
					end

					getProxy(ActivityProxy):updateActivity(slot1)
				end,
				[31] = function ()
					getProxy(AuctionGameBaseProxy):AddGold(slot0_2.count)
				end,
				[32] = function ()
					getProxy(ChapterAutoProxy):AddTicketByItem(ChapterAutoTicket.TYPE.WORLD, slot0_2)
				end,
				[33] = function ()
					getProxy(ChapterAutoProxy):AddTicketByItem(ChapterAutoTicket.TYPE.TIME, slot0_2)
				end,
				[34] = function ()
					getProxy(ChapterAutoProxy):AddTicketByItem(ChapterAutoTicket.TYPE.MAIN, slot0_2)
				end,
				[99] = function ()
				end,
				[100] = function ()
				end,
				[101] = function ()
					local slot1
					slot1 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if slot1 and not slot1:isEnd() then
						slot1.data1 = slot1.data1 + slot0_2.count

						getProxy(ActivityProxy):updateActivity(slot1)
					end
				end,
				[102] = function ()
					local slot0_3
					slot0_3 = slot0_2
					slot0_3 = slot0_3:getConfig("link_id")

					switch(pg.activity_template[slot0_3].type, {
						[ActivityConst.ACTIVITY_TYPE_CITY_REBUILD] = function ()
							getProxy(CityRebuildProxy):AddPt(slot0_3, slot0_2.count)
						end
					})
				end,
				[103] = function ()
					local slot1_3, slot2_3
					slot1_3 = getProxy(ActivityProxy):getActivityById(slot0_2:getConfig("link_id"))

					if not slot1_3 or slot1_3:isEnd() then
						return
					end

					slot2_3 = slot1_3:getConfig("type")

					switch(slot2_3, {
						[ActivityConst.ACTIVITY_TYPE_TOWN2] = function ()
							local slot0, slot1
							slot0 = getProxy(ActivityProxy)
							slot1 = Clone(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN2))

							if slot0_2:getConfig("id") == pg.activity_town_2[slot1.id].bubble_drop[1][2] then
								slot1:AddGold(slot0_2.count)
								slot1:AddAllGold(slot0_2.count)
							else
								slot1:AddGold2(slot0_2.count)
							end

							slot0:updateActivity(slot1)
						end,
						[ActivityConst.ACTIVITY_TYPE_MALL] = function ()
							local slot1
							slot1 = slot0_2.id ~= slot1_3:getConfig("config_data")[1]

							if slot1 then
								slot1_3:AddStaff(slot0_2.id, slot0_2.count)
							else
								slot1_3:AddGold(slot0_2.count)
							end

							getProxy(ActivityProxy):updateActivity(slot1_3)

							if slot1 then
								pg.m02:sendNotification(GAME.ACTIVITY_MALL_OP, {
									activity_id = slot1_3.id,
									cmd = ActivityMallOPCommand.CMD.GET_STAFF_DATA,
									arg1 = slot0_2.count
								})
							end
						end,
						[ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN] = function ()
							slot1_3:AddVitemNumber(slot0_2.id, slot0_2.count)
							getProxy(ActivityProxy):updateActivity(slot1_3)
						end,
						[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = function ()
							assert(slot1_3:getDataConfig("pt") == slot0_2.id, "error drop id for pt_buff")

							if slot1_3:getDataConfig("type") == 8 then
								slot1_3.data1 = slot1_3.data1 + slot0_2.count

								getProxy(ActivityProxy):updateActivity(slot1_3)
							end
						end,
						[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = function ()
							local slot0
							assert(slot1_3:getDataConfig("pt") == slot0_2.id, "error drop id for pt_buff_mark2")

							if slot1_3:getDataConfig("type") == 8 then
								slot1_3.data1 = slot1_3.data1 + slot0_2.count
							end

							slot1_3.data4 = slot1_3.data4 + slot0_2.count
							slot0 = getProxy(ActivityProxy)

							slot0:UpdatePTRank({
								Drop.New({
									type = DROP_TYPE_VITEM,
									id = slot0_2.id,
									count = slot0_2.count
								})
							})
							getProxy(ActivityProxy):updateActivity(slot1_3)
						end
					}, function ()
						assert(slot1_3 .. "对应" .. slot2_3 .. "错误")
					end)
				end,
				[104] = function ()
				end
			})
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function (slot0)
			getProxy(EquipmentProxy):addEquipmentSkin(slot0.id, slot0.count)
		end,
		[DROP_TYPE_OPERATION] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(BayProxy)
			slot2 = slot1:getShipById(slot0.count)

			if slot2 then
				slot2:unlockActivityNpc(0)
				slot1:updateShip(slot2)
				getProxy(CollectionProxy):flushCollection(slot2)
			end
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0)
			nowWorld():GetInventoryProxy():AddItem(slot0.id, slot0.count)
		end,
		[DROP_TYPE_ICON_FRAME] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(AttireProxy)
			slot2 = pg.TimeMgr.GetInstance():GetServerTime()
			slot3 = IconFrame.New({
				id = slot0.id
			})

			slot3:updateData({
				isNew = true,
				end_time = slot2 + slot3:getConfig("time_second")
			})
			slot1:addAttireFrame(slot3)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_ATTIRE, slot3)
		end,
		[DROP_TYPE_CHAT_FRAME] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(AttireProxy)
			slot2 = pg.TimeMgr.GetInstance():GetServerTime()
			slot3 = ChatFrame.New({
				id = slot0.id
			})

			slot3:updateData({
				isNew = true,
				end_time = slot2 + slot3:getConfig("time_second")
			})
			slot1:addAttireFrame(slot3)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_ATTIRE, slot3)
		end,
		[DROP_TYPE_EMOJI] = function (slot0)
			getProxy(EmojiProxy):addNewEmojiID(slot0.id)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_EMOJI, slot0:getConfigTable())
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function (slot0)
			nowWorld():GetCollectionProxy():Unlock(slot0.id)
		end,
		[DROP_TYPE_META_PT] = function (slot0)
			getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot0.id):addPT(slot0.count)
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			slot1 = slot0.id
			slot2 = slot0.count
			slot3 = getProxy(ShipSkinProxy)
			slot4 = slot3:getSkinById(slot1)

			if slot4 and slot4:isExpireType() then
				slot3:addSkin(ShipSkin.New({
					id = slot1,
					end_time = slot2 + slot4.endTime
				}))
			elseif not slot4 then
				slot5 = pg.TimeMgr.GetInstance()

				slot3:addSkin(ShipSkin.New({
					id = slot1,
					end_time = slot2 + slot5:GetServerTime()
				}))
			end
		end,
		[DROP_TYPE_BUFF] = function (slot0)
			local slot1, slot2, slot3
			slot1 = slot0.id
			slot2 = pg.benefit_buff_template[slot1]

			assert(slot2 and slot2.act_id > 0, "should exist act id")

			slot3 = getProxy(ActivityProxy):getActivityById(slot2.act_id)

			if slot3 and not slot3:isEnd() then
				slot3:AddBuff(ActivityBuff.New(slot3.id, slot1, pg.TimeMgr.GetInstance():GetServerTime() + slot2.max_time))
				getProxy(ActivityProxy):updateActivity(slot3)
			end
		end,
		[DROP_TYPE_COMMANDER_CAT] = function (slot0)
		end,
		[DROP_TYPE_DORM3D_FURNITURE] = function (slot0_2)
			local slot1
			slot1 = getProxy(ApartmentProxy)

			slot1:ModifyRoom(slot0_2:getConfig("room_id"), function (slot0)
				slot0:AddFurnitureByID(slot0_2.id)
			end)
		end,
		[DROP_TYPE_DORM3D_GIFT] = function (slot0)
			getProxy(ApartmentProxy):changeGiftCount(slot0.id, slot0.count)
		end,
		[DROP_TYPE_DORM3D_SKIN] = function (slot0_2)
			local slot1
			slot1 = getProxy(ApartmentProxy)

			slot1:ModifyApartment(slot0_2:getConfig("ship_group"), function (slot0)
				slot0:addSkin(slot0_2.id)
			end)
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function (slot0)
			local slot1
			slot1 = getProxy(LivingAreaCoverProxy)
			slot2 = LivingAreaCover.New({
				isNew = true,
				unlock = true,
				id = slot0.id
			})

			slot1:UpdateCover(slot2)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_COVER, slot2)
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCover(slot0.id, 1))
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function (slot0)
			local slot1
			slot1 = getProxy(AttireProxy)
			slot2 = pg.TimeMgr.GetInstance():GetServerTime()
			slot3 = CombatUIStyle.New({
				id = slot0.id
			})

			slot3:setUnlock()
			slot3:setNew()
			slot1:addAttireFrame(slot3)
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_COMBAT_UI, slot3)
		end,
		[DROP_TYPE_ISLAND_ITEM] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(IslandProxy):GetIsland()

			if not slot1 then
				return
			end

			slot2 = slot1:GetInventoryAgency()

			slot2:AddItem(IslandItem.New({
				id = slot0.id,
				num = slot0.count
			}))
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function (slot0)
			local slot1, slot2
			slot1 = getProxy(PlayerProxy):getRawData()
			slot2 = pg.TimeMgr.GetInstance():GetServerTime()

			slot1:updateMedalList({
				{
					key = slot0.id,
					value = slot2
				}
			})
		end,
		[DROP_TYPE_GALLERY] = function (slot0)
			getProxy(AppreciateProxy):addPicIDToUnlockList(slot0.id)
			getProxy(LoadingPicProxy):addGalleryDropNewID(slot0.id)
		end,
		[DROP_TYPE_CG] = function (slot0)
			slot1 = getProxy(PlayerProxy)
			slot2 = slot1:getRawData()

			slot2:AddCgChar(slot0.id)
			slot1:updatePlayer(slot2)
		end
	}

	slot0_0.AddItemDefault = function(slot0)
		local slot1
		if DROP_TYPE_USE_ACTIVITY_DROP < slot0.type then
			slot1 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[slot0.type].activity_id)

			if slot0.type == DROP_TYPE_RYZA_DROP then
				if slot1 and not slot1:isEnd() then
					slot1:AddItem(AtelierMaterial.New({
						configId = slot0.id,
						count = slot0.count
					}))
					getProxy(ActivityProxy):updateActivity(slot1)
				end
			elseif slot1 and not slot1:isEnd() then
				slot1:addVitemNumber(slot0.id, slot0.count)
				getProxy(ActivityProxy):updateActivity(slot1)
			end
		elseif DROP_TYPE_ISLAND_ITEM <= slot0.type and slot0.type <= DROP_TYPE_ISLAND_CARD_DIY then
			if not getProxy(IslandProxy):GetIsland() then
				return
			end

			slot2 = {}

			table.insert(slot2, {
				type = slot0.type,
				id = slot0.id,
				number = slot0.count
			})
			IslandDropHelper.AddItems({
				drop_list = slot2
			})
		else
			print("can not handle this type>>" .. slot0.type)
		end
	end

	slot0_0.MsgboxIntroCase = {
		[DROP_TYPE_RESOURCE] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("display"))
		end,
		[DROP_TYPE_ITEM] = function (slot0, slot1, slot2)
			local slot4
			slot3 = slot0:getConfig("display")

			if slot0:getConfig("type") == Item.LOVE_LETTER_TYPE then
				slot3 = string.gsub(slot3, "$1", ShipGroup.getDefaultShipNameByGroupID(slot0.extra))
			elseif slot0:getConfig("combination_display") ~= nil then
				slot4 = slot0:getConfig("combination_display")

				if slot4 and #slot4 > 0 then
					slot3 = Item.StaticCombinationDisplay(slot4)
				end
			end

			setText(slot2, SwitchSpecialChar(slot3, true))
		end,
		[DROP_TYPE_FURNITURE] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("describe"))
		end,
		[DROP_TYPE_SHIP] = function (slot0, slot1, slot2)
			slot4, slot5, slot6 = ShipWordHelper.GetWordAndCV(slot0:getConfig("skin_id"), ShipWordHelper.WORD_TYPE_DROP, nil, PLATFORM_CODE ~= PLATFORM_US)

			setText(slot2, slot6 or i18n("ship_drop_desc_default"))
		end,
		[DROP_TYPE_OPERATION] = function (slot0, slot1, slot2)
			slot4, slot5, slot6 = ShipWordHelper.GetWordAndCV(slot0:getConfig("skin_id"), ShipWordHelper.WORD_TYPE_DROP, nil, PLATFORM_CODE ~= PLATFORM_US)

			setText(slot2, slot6 or i18n("ship_drop_desc_default"))
		end,
		[DROP_TYPE_EQUIP] = function (slot0, slot1, slot2)
			setText(slot2, slot1.name or slot0:getConfig("name") or "")
		end,
		[DROP_TYPE_STRATEGY] = function (slot0, slot1, slot2)
			local slot3
			slot3 = slot0:getConfig("desc")

			for slot7, slot8 in ipairs({
				slot0.count
			}) do
				slot3 = string.gsub(slot3, "$" .. slot7, slot8)
			end

			setText(slot2, slot3)
		end,
		[DROP_TYPE_SKIN] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc") .. "\n\n" .. i18n("word_fit") .. ": " .. table.concat(_.map(slot0:getConfig("equip_type"), function (slot0)
				return EquipType.Type2Name2(slot0)
			end), ","))
		end,
		[DROP_TYPE_VITEM] = function (slot0, slot1, slot2)
			if slot0:getConfig("virtual_type") == VIRTUAL_DROP_TYPE_SKIN_COUPON then
				setText(slot2, slot0:getConfig("display"))
			else
				setText(slot2, slot0:getConfig("display"))
			end
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("display"))
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function (slot0, slot1, slot2, slot3)
			local slot5
			slot5 = WorldCollectionProxy.GetCollectionType(slot0.id) == WorldCollectionProxy.WorldCollectionType.FILE and "file" or "record"

			setText(slot2, i18n("world_" .. slot5 .. "_desc", slot0:getConfig("name")))
			setText(slot3, i18n("world_" .. slot5 .. "_name", slot0:getConfig("name")))
		end,
		[DROP_TYPE_ICON_FRAME] = function (slot0, slot1, slot2)
			setText(slot2, slot0.desc and slot0.desc or slot0:getConfig("desc"))
		end,
		[DROP_TYPE_CHAT_FRAME] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_EMOJI] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("item_desc"))
		end,
		[DROP_TYPE_LOVE_LETTER] = function (slot0, slot1, slot2)
			setText(slot2, SwitchSpecialChar(string.gsub(slot0:getConfig("display"), "$1", ShipGroup.getDefaultShipNameByGroupID(slot0.count)), true))
		end,
		[DROP_TYPE_META_PT] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("display"))
		end,
		[DROP_TYPE_BUFF] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("display"))
		end,
		[DROP_TYPE_GALLERY] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("illustrate"))
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_ISLAND_ITEM] = function (slot0, slot1, slot2)
			setText(slot2, slot0:getConfig("desc"))
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function (slot0, slot1, slot2)
			setText(slot2, "")
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function (slot0, slot1, slot2)
			setText(slot2, slot0.desc)
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function (slot0, slot1, slot2)
			setText(slot2, slot0.desc)
		end,
		[DROP_TYPE_ISLAND_DRESS] = function (slot0, slot1, slot2)
			setText(slot2, slot0.desc)
		end,
		[DROP_TYPE_ISLAND_SKIN] = function (slot0, slot1, slot2)
			setText(slot2, slot0.desc)
		end
	}

	slot0_0.MsgboxIntroDefault = function(slot0, slot1, slot2)
		if DROP_TYPE_USE_ACTIVITY_DROP < slot0.type then
			setText(slot2, slot0:getConfig("display"))
		else
			setText(slot2, slot0.desc or "")
		end
	end

	slot0_0.UpdateDropCase = {
		[DROP_TYPE_RESOURCE] = function (slot0, slot1, slot2)
			if slot0.id == PlayerConst.ResStoreGold or slot0.id == PlayerConst.ResStoreOil then
				slot2 = slot2 or {}
				slot2.frame = "frame_store"
			end

			updateItem(slot1, Item.New({
				id = id2ItemId(slot0.id)
			}), slot2)
		end,
		[DROP_TYPE_ITEM] = function (slot0, slot1, slot2)
			updateItem(slot1, slot0:getSubClass(), slot2)
		end,
		[DROP_TYPE_EQUIP] = function (slot0, slot1, slot2)
			updateEquipment(slot1, slot0:getSubClass(), slot2)
		end,
		[DROP_TYPE_SHIP] = function (slot0, slot1, slot2)
			updateShip(slot1, slot0.ship, slot2)
		end,
		[DROP_TYPE_OPERATION] = function (slot0, slot1, slot2)
			updateShip(slot1, slot0.ship, slot2)
		end,
		[DROP_TYPE_FURNITURE] = function (slot0, slot1, slot2)
			updateFurniture(slot1, slot0, slot2)
		end,
		[DROP_TYPE_STRATEGY] = function (slot0, slot1, slot2)
			slot2.isWorldBuff = slot0.isWorldBuff

			updateStrategy(slot1, slot0, slot2)
		end,
		[DROP_TYPE_SKIN] = function (slot0, slot1, slot2)
			slot2.isSkin = true
			slot2.isNew = slot0.isNew

			updateShip(slot1, Ship.New({
				configId = tonumber(slot0:getConfig("ship_group") .. "1"),
				skin_id = slot0.id
			}), slot2)
		end,
		[DROP_TYPE_EQUIPMENT_SKIN] = function (slot0, slot1, slot2)
			updateEquipmentSkin(slot1, setmetatable({
				count = slot0.count
			}, {
				__index = slot0:getConfigTable()
			}), slot2)
		end,
		[DROP_TYPE_VITEM] = function (slot0, slot1, slot2)
			updateItem(slot1, Item.New({
				id = slot0.id
			}), slot2)
		end,
		[DROP_TYPE_WORLD_ITEM] = function (slot0, slot1, slot2)
			updateWorldItem(slot1, WorldItem.New({
				id = slot0.id
			}), slot2)
		end,
		[DROP_TYPE_WORLD_COLLECTION] = function (slot0, slot1, slot2)
			updateWorldCollection(slot1, slot0, slot2)
		end,
		[DROP_TYPE_CHAT_FRAME] = function (slot0, slot1, slot2)
			updateAttire(slot1, AttireConst.TYPE_CHAT_FRAME, slot0:getConfigTable(), slot2)
		end,
		[DROP_TYPE_ICON_FRAME] = function (slot0, slot1, slot2)
			updateAttire(slot1, AttireConst.TYPE_ICON_FRAME, slot0:getConfigTable(), slot2)
		end,
		[DROP_TYPE_EMOJI] = function (slot0, slot1, slot2)
			updateEmoji(slot1, slot0:getConfigTable(), slot2)
		end,
		[DROP_TYPE_LOVE_LETTER] = function (slot0, slot1, slot2)
			slot2.count = 1

			updateItem(slot1, slot0:getSubClass(), slot2)
		end,
		[DROP_TYPE_SPWEAPON] = function (slot0, slot1, slot2)
			updateSpWeapon(slot1, SpWeapon.New({
				id = slot0.id
			}), slot2)
		end,
		[DROP_TYPE_META_PT] = function (slot0, slot1, slot2)
			updateItem(slot1, Item.New({
				id = slot0:getConfig("id")
			}), slot2)
		end,
		[DROP_TYPE_SKIN_TIMELIMIT] = function (slot0, slot1, slot2)
			slot2.isSkin = true
			slot2.isTimeLimit = true
			slot2.count = 1

			updateShip(slot1, Ship.New({
				configId = tonumber(slot0:getConfig("ship_group") .. "1"),
				skin_id = slot0.id
			}), slot2)
		end,
		[DROP_TYPE_RYZA_DROP] = function (slot0, slot1, slot2)
			AtelierMaterial.UpdateRyzaItem(slot1, slot0.item, slot2)
		end,
		[DROP_TYPE_WORKBENCH_DROP] = function (slot0, slot1, slot2)
			WorkBenchItem.UpdateDrop(slot1, slot0.item, slot2)
		end,
		[DROP_TYPE_FEAST_DROP] = function (slot0, slot1, slot2)
			WorkBenchItem.UpdateDrop(slot1, WorkBenchItem.New({
				configId = slot0.id,
				count = slot0.count
			}), slot2)
		end,
		[DROP_TYPE_BUFF] = function (slot0, slot1, slot2)
			updateBuff(slot1, slot0.id, slot2)
		end,
		[DROP_TYPE_COMMANDER_CAT] = function (slot0, slot1, slot2)
			updateCommander(slot1, slot0, slot2)
		end,
		[DROP_TYPE_LIVINGAREA_COVER] = function (slot0, slot1, slot2)
			updateCover(slot1, slot0, slot2)
		end,
		[DROP_TYPE_COMBAT_UI_STYLE] = function (slot0, slot1, slot2)
			updateAttireCombatUI(slot1, AttireConst.TYPE_ICON_FRAME, slot0:getConfigTable(), slot2)
		end,
		[DROP_TYPE_ACTIVITY_MEDAL] = function (slot0, slot1, slot2)
			updateActivityMedal(slot1, slot0:getConfigTable(), slot2)
		end,
		[DROP_TYPE_GALLERY] = function (slot0, slot1, slot2)
			updateGallery(slot1, slot0, slot2)
		end
	}

	slot0_0.UpdateDropDefault = function(slot0, slot1, slot2)
		updateDefaultIconTpl(slot1, slot0, slot2)
	end

	slot0_0.UpdateCustomDropCase = {
		[DROP_TYPE_DORM3D_FURNITURE] = function (slot0, slot1, slot2)
			updateDorm3dIcon(slot1, slot0, slot2)
		end,
		[DROP_TYPE_DORM3D_GIFT] = function (slot0, slot1, slot2)
			updateDorm3dIcon(slot1, slot0, slot2)
		end,
		[DROP_TYPE_DORM3D_SKIN] = function (slot0, slot1, slot2)
			updateDorm3dIcon(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_ITEM] = function (slot0, slot1, slot2)
			updateIslandItem(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_ABILITY] = function (slot0, slot1, slot2)
			updateIslandUnlock(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_INVITATION] = function (slot0, slot1, slot2)
			updateIslandInvitation(slot1, slot0, slot2)
		end,
		[VIRTUAL_DROP_TYPE_ISLAND_SEASON_PT] = function (slot0, slot1, slot2)
			updateIslandSeasonPt(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_COLLECTION] = function (slot0, slot1, slot2)
			updateIslandWatherCollect(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function (slot0, slot1, slot2)
			updateIslandFurniture(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_CARD_DIY] = function (slot0, slot1, slot2)
			updateIslandCardDiy(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_SPEEDUP_TICKET] = function (slot0, slot1, slot2)
			updateIslandSpeedupTicket(slot1, slot0, slot2)
		end,
		[DROP_TYPE_HOLIDAY_VILLA] = function (slot0, slot1, slot2)
			updateItem(slot1, Item.New({
				id = slot0.id
			}), slot2)
		end,
		[DROP_TYPE_ISLAND_SKIN] = function (slot0, slot1, slot2)
			updateIslandSkin(slot1, slot0, slot2)
		end,
		[DROP_TYPE_ISLAND_DRESS] = function (slot0, slot1, slot2)
			updateIslandDress(slot1, slot0, slot2)
		end
	}

	slot0_0.UpdateCustomDropDefault = function(slot0, slot1, slot2)
		if slot2.style == "dorm" then
			updateDorm3dIcon(slot1, slot0, slot2)
		elseif slot2.style == "island" then
			updateIslandDefaultIconTpl(slot1, slot0, slot2)
		else
			warning(string.format("without dropType %d in updateCustomDrop", slot0.type))
		end
	end
end

slot0_0.GetSkinCouponDesc = function(slot0, slot1)
	local slot2, slot11, slot12
	slot2 = slot1:getConfig("display") .. i18n("shop_new_coupon_tip1")
	slot3 = slot1.id

	for slot9, slot10 in ipairs(pg.activity_event_shop_discount[slot1:getConfig("link_id")].shop_list) do
		slot11 = pg.shop_template[slot10].effect_args[1]
		slot12 = pg.ship_skin_template[slot11]
		slot13 = nil
		slot2 = slot2 .. i18n("shop_new_coupon_tip2", (slot12.skin_type ~= ShipSkin.SKIN_TYPE_TB or NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(slot11))) and ShipGroup.getDefaultShipConfig(slot12.ship_group).name, slot12.name)
	end

	return slot2
end

slot0_0.IsSkinCoupon = function(slot0, slot1)
	return slot1.type == DROP_TYPE_VITEM and slot1:getConfig("virtual_type") == VIRTUAL_DROP_TYPE_SKIN_COUPON
end

return slot0_0
