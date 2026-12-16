local slot0_0, slot1_0
slot0_0 = class("ShipSkin", import(".BaseVO"))
slot0_0.SKIN_TYPE_DEFAULT = -1
slot0_0.SKIN_TYPE_COMMON_FASHION = 0
slot0_0.SKIN_TYPE_PROPOSE = 1
slot0_0.SKIN_TYPE_REMAKE = 2
slot0_0.SKIN_TYPE_OLD = 3
slot0_0.SKIN_TYPE_NOT_HAVE_HIDE = 4
slot0_0.SKIN_TYPE_SHOW_IN_TIME = 5
slot0_0.SKIN_TYPE_TB = 6
slot0_0.WITH_LIVE2D = 1
slot0_0.WITH_BG = 2
slot0_0.WITH_EFFECT = 3
slot0_0.WITH_DYNAMIC_BG = 4
slot0_0.WITH_BGM = 5
slot0_0.WITH_SPINE = 6
slot0_0.WITH_SPINE_PLUS = 7
slot0_0.WITH_CHANGE = 8
slot0_0.WITH_LIVE2D_PLUS = 9
slot0_0.WITH_DOUBLE_VIOCE = 10
slot0_0.WITH_ASMR = 11
slot0_0.WITH_LIGHT = 12
slot0_0.VOICE_LANG_JP = 1
slot0_0.VOICE_LANG_CN = 2

slot0_0.Tag2Name = function(slot0)
	if not slot0_0.Tag2NameTab then
		slot0_0.Tag2NameTab = {
			[slot0_0.WITH_BG] = "bg",
			[slot0_0.WITH_BGM] = "bgm",
			[slot0_0.WITH_DYNAMIC_BG] = "dtbg",
			[slot0_0.WITH_EFFECT] = "effect",
			[slot0_0.WITH_LIVE2D] = "live2d",
			[slot0_0.WITH_SPINE] = "spine",
			[slot0_0.WITH_SPINE_PLUS] = "spine_plus",
			[slot0_0.WITH_CHANGE] = "change",
			[slot0_0.WITH_LIVE2D_PLUS] = "live2d_plus",
			[slot0_0.WITH_DOUBLE_VIOCE] = "double_voice",
			[slot0_0.WITH_ASMR] = "asmr_skin",
			[slot0_0.WITH_LIGHT] = "light_skin"
		}
	end

	return slot0_0.Tag2NameTab[slot0]
end

slot0_0.GetShopTypeIdBySkinId = function(slot0, slot1)
	slot2 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if slot1[slot0] then
		return slot1[slot0]
	end

	for slot6, slot7 in pairs(slot2) do
		for slot11, slot12 in ipairs(slot7) do
			slot1[slot12] = slot6

			if slot12 == slot0 then
				return slot6
			end
		end
	end
end

slot1_0 = pg.ship_skin_template.get_id_list_by_ship_group

slot0_0.GetSkinByType = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot1_0[slot0] or {}

	for slot6, slot7 in ipairs(slot2) do
		slot8 = pg.ship_skin_template[slot7]

		if slot8.skin_type == slot1 then
			return slot8
		end
	end
end

slot0_0.GetAllSkinByGroup = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = slot1_0[slot0] or {}

	for slot6, slot7 in ipairs(slot2) do
		slot8 = pg.ship_skin_template[slot7]

		if slot8.no_showing ~= "1" then
			table.insert(slot1, slot8)
		end
	end

	return slot1
end

slot0_0.GetShareSkinsByGroupId = function(slot0)
	local slot1, slot3, slot4, slot16
	slot1 = function(slot0)
		local slot1
		slot1 = slot0:getConfig("skin_type")

		return not (slot1 == slot0_0.SKIN_TYPE_DEFAULT or slot1 == slot0_0.SKIN_TYPE_REMAKE or slot1 == slot0_0.SKIN_TYPE_OLD)
	end

	slot3 = pg.ship_data_group[pg.ship_data_group.get_id_list_by_group_type[slot0][1]]

	if not slot3.share_group_id or #slot3.share_group_id <= 0 then
		return {}
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot3.share_group_id) do
		for slot14, slot15 in ipairs(pg.ship_skin_template.get_id_list_by_ship_group[slot9]) do
			slot16 = ShipSkin.New({
				id = slot15
			})

			if slot1(slot16) then
				table.insert(slot4, slot16)
			end
		end
	end

	return slot4
end

slot0_0.Ctor = function(slot0, slot1)
	local slot3
	slot0.id = slot1.id
	slot0.configId = slot1.id
	slot0.endTime = slot1.end_time or slot1.time or 0

	if slot0:getConfig("skin_type") == slot0_0.SKIN_TYPE_TB then
		slot0.shipName = NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(slot0.id))
	else
		slot3 = ShipGroup.getDefaultShipConfig(slot0:getConfig("ship_group"))
		slot0.shipName = slot3 and slot3.name or ""
	end

	slot0.skinName = slot0:getConfig("name")
end

slot0_0.bindConfigTable = function(slot0)
	return pg.ship_skin_template
end

slot0_0.AvailableForNpc = function(slot0)
	for slot6, slot7 in ipairs(getProxy(BayProxy):findShipsByGroup(slot0:getConfig("ship_group"))) do
		if slot7:isActivityNpc() then
			return true, slot7
		end
	end

	return false
end

slot0_0.isExpireType = function(slot0)
	return slot0.endTime > 0
end

slot0_0.getExpireTime = function(slot0)
	return slot0.endTime
end

slot0_0.isExpired = function(slot0)
	return slot0.endTime <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.getRemainTime = function(slot0)
	return slot0:getExpireTime() - pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.getIcon = function(slot0)
	return slot0:getConfig("painting")
end

slot0_0.InShowTime = function(slot0)
	return getProxy(ShipSkinProxy):InShowTime(slot0.id)
end

slot0_0.IsDefault = function(slot0)
	return slot0:getConfig("skin_type") == slot0_0.SKIN_TYPE_DEFAULT
end

slot0_0.IsType = function(slot0, slot1)
	return slot0:getConfig("shop_type_id") == slot1
end

slot0_0.IsMatchKey = function(slot0, slot1)
	if not slot1 or slot1 == "" then
		return true
	end

	slot1 = string.lower(string.gsub(string.lower(string.gsub(slot1, "%.", "%%.")), "%-", "%%-"))

	return string.find(string.lower(slot0.shipName), slot1) or string.find(string.lower(slot0.skinName), slot1)
end

slot0_0.ToShip = function(slot0)
	local slot2
	slot2 = ShipGroup.getDefaultShipConfig(slot0:getConfig("ship_group"))

	if slot2 then
		return Ship.New({
			id = 1,
			intimacy = 10000,
			template_id = slot2.id,
			skin_id = slot0.id
		})
	else
		return nil
	end
end

slot0_0.GetDefaultShipConfig = function(slot0)
	return ShipGroup.getDefaultShipConfig(slot0:getConfig("ship_group"))
end

slot0_0.IsLive2d = function(slot0)
	if not slot0.isLive2dTag then
		slot0.isLive2dTag = table.contains(slot0:getConfig("tag"), slot0_0.WITH_LIVE2D)
	end

	return slot0.isLive2dTag
end

slot0_0.IsDbg = function(slot0)
	if not slot0.isDGBTag then
		slot0.isDGBTag = table.contains(slot0:getConfig("tag"), slot0_0.WITH_DYNAMIC_BG)
	end

	return slot0.isDGBTag
end

slot0_0.IsBG = function(slot0)
	if not slot0.isBGTag then
		slot0.isBGTag = table.contains(slot0:getConfig("tag"), slot0_0.WITH_BG)
	end

	return slot0.isBGTag
end

slot0_0.IsEffect = function(slot0)
	if not slot0.isEffectTag then
		slot0.isEffectTag = table.contains(slot0:getConfig("tag"), slot0_0.WITH_EFFECT)
	end

	return slot0.isEffectTag
end

slot0_0.isBgm = function(slot0)
	if not slot0.isBgmTag then
		slot0.isBgmTag = table.contains(slot0:getConfig("tag"), slot0_0.WITH_BGM)
	end

	return slot0.isBgmTag
end

slot0_0.IsSpine = function(slot0)
	if not slot0.isSpine then
		slot0.isSpine = table.contains(slot0:getConfig("tag"), slot0_0.WITH_SPINE)
	end

	return slot0.isSpine
end

slot0_0.IsSpinePlus = function(slot0)
	if not slot0.isSpinePlus then
		slot0.isSpinePlus = table.contains(slot0:getConfig("tag"), slot0_0.WITH_SPINE_PLUS)
	end

	return slot0.isSpinePlus
end

slot0_0.IsLive2dPlus = function(slot0)
	if not slot0.isLive2dPlusTag then
		slot0.isLive2dPlusTag = table.contains(slot0:getConfig("tag"), slot0_0.WITH_LIVE2D_PLUS)
	end

	return slot0.isLive2dPlusTag
end

slot0_0.CantUse = function(slot0)
	if slot0:AvailableForNpc() then
		return false
	end

	slot4 = slot0:getConfig("ship_group")

	return not getProxy(BayProxy):_ExistGroupShip(slot4, slot0:IsTransSkin(), slot0:IsProposeSkin()) or getProxy(CollectionProxy).shipGroups[slot4] == nil
end

slot0_0.OwnShip = function(slot0)
	return getProxy(BayProxy):_ExistGroupShip(slot0:getConfig("ship_group"), slot0:IsTransSkin(), slot0:IsProposeSkin())
end

slot0_0.WithoutUse = function(slot0_1)
	local slot1
	slot1 = getProxy(BayProxy):CanUseShareSkinPhantoms(slot0_1.id)

	return #slot1 > 0 and underscore.all(slot1, function (slot0)
		return slot0:getSkinId() ~= slot0_1.id and not slot0_0.IsSameChangeSkinGroup(slot0:getSkinId(), slot0_1.id)
	end)
end

slot0_0.NoUse = function(slot0_1)
	local slot1
	slot1 = getProxy(BayProxy):CanUseShareSkinPhantoms(slot0_1.id)

	return #slot1 == 0 or #slot1 > 0 and underscore.all(slot1, function (slot0)
		return slot0:getSkinId() ~= slot0_1.id and not slot0_0.IsSameChangeSkinGroup(slot0:getSkinId(), slot0_1.id)
	end)
end

slot0_0.ExistShip = function(slot0)
	return pg.ship_data_statistics[tonumber(slot0:getConfig("ship_group") .. 1)] ~= nil
end

slot0_0.IsTransSkin = function(slot0)
	return slot0:getConfig("skin_type") == slot0_0.SKIN_TYPE_REMAKE
end

slot0_0.LockCv1 = function(slot0)
	return table.contains(pg.gameset.profile_cv1_button_block.description, slot0)
end

slot0_0.IsProposeSkin = function(slot0)
	return slot0:getConfig("skin_type") == slot0_0.SKIN_TYPE_PROPOSE
end

slot0_0.IsHxDynamicPreview = function(slot0)
	if HXSet.isHx() then
		return slot0:getConfig("shop_dynamic_hx") == 1
	end

	return false
end

slot0_0.IsChangeSkinMainIndex = function(slot0)
	if slot0_0.IsChangeSkin(slot0.id) then
		return slot0:getConfig("change_skin").index == 1
	end

	return false
end

slot0_0.MatchChangeSkinMain = function(slot0)
	if slot0_0.IsChangeSkin(slot0.id) and not slot0:IsChangeSkinMainIndex() then
		return false
	end

	return true
end

slot0_0.CanShare = function(slot0_1)
	local slot3, slot4, slot1_1
	slot1_1 = getProxy(ShipSkinProxy):hasSkin(slot0_1.configId)

	slot3 = function()
		local slot0
		slot0 = slot0_1:getConfig("ship_group")

		for slot5, slot6 in pairs(getProxy(BayProxy):getRawData()) do
			if slot6.groupId == slot0 and slot6.propose then
				return true
			end
		end

		return false
	end

	slot4 = slot0_1:getConfig("skin_type")

	return not (slot4 == slot0_0.SKIN_TYPE_DEFAULT or slot4 == slot0_0.SKIN_TYPE_REMAKE or slot4 == slot0_0.SKIN_TYPE_OLD or slot4 == slot0_0.SKIN_TYPE_NOT_HAVE_HIDE and not slot1_1 or slot4 == slot0_0.SKIN_TYPE_SHOW_IN_TIME and not (function ()
		if slot1_1 then
			return true
		end

		return slot0_1:InShowTime()
	end)())
end

slot0_0.CanShareInJuus = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ShipSkinProxy):hasSkin(slot0.configId)
	slot2 = slot0:getConfig("skin_type")

	return not (slot2 == slot0_0.SKIN_TYPE_REMAKE or slot2 == slot0_0.SKIN_TYPE_OLD or slot2 == slot0_0.SKIN_TYPE_NOT_HAVE_HIDE and not slot1 or slot2 == slot0_0.SKIN_TYPE_SHOW_IN_TIME and not slot1)
end

slot0_0.IsShareSkin = function(slot0, slot1)
	slot3 = pg.ship_data_group

	return table.contains(slot3[slot3.get_id_list_by_group_type[slot0.groupId][1]].share_group_id, pg.ship_skin_template[slot1].ship_group)
end

slot0_0.CanUseShareSkinForShip = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot0_0.IsShareSkin(slot0, slot1)
	slot3 = ShipSkin.New({
		id = slot1
	})
	slot4 = false
	slot5 = slot3:CanShare()
	slot7 = slot3
	slot6 = slot3.IsProposeSkin(slot7)

	if slot5 and slot6 and slot0.propose then
		slot4 = true
	elseif slot5 and not slot6 then
		slot7 = math.floor(slot0:getIntimacy() / 100)
		slot4 = slot0:GetNoProposeIntimacyMax() <= slot7
	end

	return slot2 and slot4
end

slot0_0.ExistReward = function(slot0)
	local slot1
	slot1 = pg.ship_skin_reward[slot0.configId]

	return slot1 ~= nil and #slot1.reward > 0
end

slot0_0.GetRewardList = function(slot0)
	local slot2
	if not slot0:ExistReward() then
		return {}
	end

	slot2 = {}

	for slot6, slot7 in pairs(pg.ship_skin_reward[slot0.configId].reward) do
		table.insert(slot2, {
			type = slot7[1],
			id = slot7[2],
			count = slot7[3]
		})
	end

	return slot2
end

slot0_0.GetRewardListDesc = function(slot0)
	local slot1
	slot1 = slot0:GetRewardList()

	if #slot1 <= 0 then
		return ""
	end

	return getDropInfo(_.map(slot1, function (slot0)
		return {
			slot0.type,
			slot0.id,
			slot0.count
		}
	end))
end

slot0_0.GetShareGroupIds = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:getConfig("ship_group")
	slot2 = pg.ship_data_group.get_id_list_by_group_type[slot1]
	slot3 = slot2 and slot2[1]
	slot3 = slot3 or nil

	return slot1, underscore.to_array(slot3 and pg.ship_data_group[slot3].share_group_id or {})
end

slot0_0.GetAllChangeSkinIds = function(slot0)
	local slot2, slot3, slot8
	if not slot0_0.GetChangeSkinMainId(slot0) then
		return {
			slot0
		}
	end

	slot2 = {
		slot0_0.GetChangeSkinMainId(slot0)
	}
	slot3 = slot0

	for slot7 = 1, 10 do
		slot8 = slot0_0.GetChangeSkinNextId(slot3)

		if not table.contains(slot2, slot8) then
			table.insert(slot2, slot8)
		end

		if slot0_0.GetChangeSkinIndex(slot8) == 1 then
			return slot2
		end
	end

	return slot2
end

slot0_0.IsChangeSkin = function(slot0)
	local slot1
	slot1 = pg.ship_skin_template[slot0]

	if not slot1 then
		warning("skin not exist " .. slot0)
	end

	if type(slot1.tag) ~= "table" then
		return false
	end

	return table.contains(slot1.tag, slot0_0.WITH_CHANGE) or table.contains(slot1.tag, slot0_0.WITH_DOUBLE_VIOCE) or table.contains(slot1.tag, slot0_0.WITH_ASMR)
end

slot0_0.GetChangeSkinMainId = function(slot0)
	if not slot0_0.IsChangeSkin(slot0) then
		return slot0
	end

	while slot0_0.GetChangeSkinIndex(slot0) ~= 1 do
		slot0 = slot0_0.GetChangeSkinNextId(slot0)
	end

	return slot0
end

slot0_0.GetChangeSkinData = function(slot0)
	local slot1
	if not slot0_0.IsChangeSkin(slot0) then
		return nil
	end

	slot1 = pg.ship_skin_template[slot0]

	if slot1 and slot1.change_skin and slot1.change_skin ~= "" then
		return slot1.change_skin
	end

	return nil
end

slot0_0.IsLightSkin = function(slot0)
	local slot1
	slot1 = pg.ship_skin_template[slot0]

	if not slot1 then
		warning("skin not exist " .. slot0)
	end

	return table.contains(slot1.tag, slot0_0.WITH_LIGHT)
end

slot0_0.IsSameChangeSkinGroup = function(slot0, slot1)
	if not slot0_0.IsChangeSkin(slot0) or not slot0_0.IsChangeSkin(slot1) then
		return false
	end

	return slot0_0.GetChangeSkinGroupId(slot0) == slot0_0.GetChangeSkinGroupId(slot1)
end

slot0_0.GetChangeSkinGroupId = function(slot0)
	local slot1
	slot1 = slot0_0.GetChangeSkinData(slot0)

	return slot1 and slot1.group or nil
end

slot0_0.GetChangeSkinNextId = function(slot0)
	local slot1
	slot1 = slot0_0.GetChangeSkinData(slot0)

	return slot1 and slot1.next or nil
end

slot0_0.GetChangeSkinIndex = function(slot0)
	local slot1
	slot1 = slot0_0.GetChangeSkinData(slot0)

	return slot1 and slot1.index or nil
end

slot0_0.GetChangeSkinState = function(slot0)
	local slot1
	slot1 = slot0_0.GetChangeSkinData(slot0)

	return slot1 and slot1.state or nil
end

slot0_0.GetChangeSkinAction = function(slot0)
	local slot1
	slot1 = slot0_0.GetChangeSkinData(slot0)

	return slot1 and slot1.action or nil
end

slot0_0.GetChangeSkinCustomDataId = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetChangeSkinData(slot0)

	return slot2 and slot2[slot1] or nil
end

slot0_0.GetStoreChangeSkinId = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2, slot3 = ShipPhantom.UnpackMark(slot1)
	slot5 = PlayerPrefs.GetInt(slot0_0.GetStoreChangeSkinPrefsName(slot0, slot1), 0)

	if slot5 == 0 then
		return nil
	else
		return slot5
	end
end

slot0_0.SetStoreChangeSkinId = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = ShipSkin.GetChangeSkinCustomDataId(slot0, "asmr") == 1 and true or false
	slot3, slot4 = ShipPhantom.UnpackMark(slot1)

	PlayerPrefs.SetInt(slot0_0.GetStoreChangeSkinPrefsName(slot0_0.GetChangeSkinGroupId(slot0), slot1), slot0)
end

slot0_0.GetStoreChangeSkinPrefsName = function(...)
	return string.format("change_skin_group_%s", table.concat({
		...
	}, "_"))
end

slot0_0.GetBgPrint = function(slot0, slot1)
	local slot2, slot4
	slot2 = pg.ship_skin_template[slot0]
	slot3 = ShipGroup.getDefaultShipConfig(slot2.ship_group)
	slot4 = nil
	slot4 = noEmptyStr(slot2.bg_sp) or noEmptyStr(slot2.bg) or noEmptyStr(slot2.rarity_bg)

	if slot4 then
		slot4 = "bg/star_level_bg_" .. slot4
	elseif not slot1 then
		slot4 = "newshipbg/bg_" .. shipRarity2bgPrint(slot3.rarity, ShipGroup.IsBluePrintGroup(groupId), ShipGroup.IsMetaGroup(groupId))
	end

	return slot4
end

return slot0_0
