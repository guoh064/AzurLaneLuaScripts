local slot0_0
slot0_0 = class("NewEducateHelper")

slot0_0.Config2Drop = function(slot0)
	return {
		type = slot0[1],
		id = slot0[2],
		number = slot0[3]
	}
end

slot0_0.Config2Drops = function(slot0)
	local slot1_1
	slot1_1 = {}

	underscore.each(slot0, function (slot0)
		table.insert(slot1_1, slot0_0.Config2Drop(slot0))
	end)

	return slot1_1
end

slot0_0.Config2Condition = function(slot0)
	return {
		type = slot0[1],
		id = slot0[2],
		operator = slot0[3],
		number = slot0[4]
	}
end

slot0_0.Config2Conditions = function(slot0)
	local slot1_1
	slot1_1 = {}

	underscore.each(slot0, function (slot0)
		table.insert(slot1_1, slot0_0.Config2Condition(slot0))
	end)

	return slot1_1
end

slot0_0.GetDropConfig = function(slot0_1)
	return switch(slot0_1.type, {
		[NewEducateConst.DROP_TYPE.ATTR] = function ()
			local slot0
			slot0 = pg.child2_attr[slot0_1.id]

			assert(slot0, "找不到child2_attr配置, id: " .. slot0_1.id)

			return slot0
		end,
		[NewEducateConst.DROP_TYPE.RES] = function ()
			local slot0
			slot0 = pg.child2_resource[slot0_1.id]

			assert(slot0, "找不到child2_resource配置, id: " .. slot0_1.id)

			return slot0
		end,
		[NewEducateConst.DROP_TYPE.POLAROID] = function ()
			local slot0
			slot0 = pg.child2_polaroid[slot0_1.id]

			assert(slot0, "child2_polaroid, id: " .. slot0_1.id)

			return slot0
		end,
		[NewEducateConst.DROP_TYPE.BUFF] = function ()
			local slot0
			slot0 = pg.child2_benefit_list[slot0_1.id]

			assert(slot0, "找不到child2_benefit_list配置, id: " .. slot0_1.id)

			return slot0
		end,
		[NewEducateConst.DROP_TYPE.TAROT] = function ()
			local slot0
			slot0 = pg.child2_benefit_list[slot0_1.id]

			assert(slot0, "找不到child2_benefit_list配置, id: " .. slot0_1.id)

			return slot0
		end
	}, function ()
		assert(false, "养成二期非法掉落类型:" .. slot0_1.type)
	end)
end

slot0_0.GetDropIcon = function(slot0)
	local slot1_1
	slot1_1 = slot0_0.GetDropConfig(slot0)

	return switch(slot0.type, {
		[NewEducateConst.DROP_TYPE.TAROT] = function ()
			return slot1_1.item_icon_little
		end
	}, function ()
		return slot1_1.item_icon
	end)
end

slot0_0.UpdateVectorItem = function(slot0, slot1, slot2)
	local slot4
	if slot1.type ~= NewEducateConst.DROP_TYPE.ATTR and slot1.type ~= NewEducateConst.DROP_TYPE.RES then
		pg.TipsMgr.GetInstance():ShowTips("不支持的掉落展示for Vector,请检查配置！" .. slot1.type)

		return
	end

	slot4 = slot0_0.GetDropConfig(slot1)

	LoadImageSpriteAsync("neweducateicon/" .. slot4.icon, "", slot0:Find("icon"))
	setText(slot0:Find("name"), slot4.name)
	setText(slot0:Find("value"), (slot2 or "") .. slot1.number)

	if slot0:Find("benefit") then
		setActive(slot0:Find("benefit"), slot1.isBenefit)
		setActive(slot0:Find("benefit/add"), slot1.number > 0)
		setActive(slot0:Find("benefit/reduce"), slot1.number < 0)
	end
end

slot0_0.UpdateItem = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetDropConfig(slot1)

	LoadImageSpriteAsync("neweducateicon/" .. slot0_0.GetDropIcon(slot1), "", slot0:Find("frame/icon"))
	setText(slot0:Find("frame/count_bg/count"), slot1.number)
	setText(slot0:Find("name_bg/name"), shortenString(slot2.name, 5))

	if slot0:Find("frame/benefit") then
		setActive(slot0:Find("frame/benefit"), slot1.isBenefit)
	end
end

slot0_0.NormalType2SiteType = function(slot0)
	return switch(slot0, {
		[NewEducateConst.SITE_NORMAL_TYPE.WORK] = function ()
			return NewEducateConst.SITE_TYPE.WORK
		end,
		[NewEducateConst.SITE_NORMAL_TYPE.TRAVEL] = function ()
			return NewEducateConst.SITE_TYPE.TRAVEL
		end
	})
end

slot0_0.FilterBenefit = function(slot0)
	return underscore.select(slot0, function (slot0)
		return slot0.type ~= NewEducateConst.DROP_TYPE.BUFF or slot0.type == NewEducateConst.DROP_TYPE.BUFF and pg.child2_benefit_list[slot0.id].is_show == 1 and slot0.number > 0
	end)
end

slot0_0.MergeDrops = function(slot0)
	local slot1, slot2
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		if not slot1[slot6.type] then
			slot1[slot6.type] = {}
		end

		slot1[slot6.type][slot6.id] = (slot1[slot6.type][slot6.id] or 0) + slot6.number
	end

	slot2 = {}

	for slot6, slot7 in pairs(slot1) do
		for slot11, slot12 in pairs(slot7) do
			table.insert(slot2, {
				type = slot6,
				id = slot11,
				number = slot12
			})
		end
	end

	return slot2
end

slot0_0.GetSiteColors = function(slot0)
	local slot1_1
	slot1_1 = pg.child2_site_display[slot0]

	return switch(slot1_1.type, {
		[NewEducateConst.SITE_TYPE.WORK] = function ()
			return Color.NewHex("f6bb56"), Color.NewHex("eea221")
		end,
		[NewEducateConst.SITE_TYPE.TRAVEL] = function ()
			return Color.NewHex("f6bb56"), Color.NewHex("eea221")
		end,
		[NewEducateConst.SITE_TYPE.EVENT] = function ()
			return Color.NewHex("887af2"), Color.NewHex("7668e2")
		end,
		[NewEducateConst.SITE_TYPE.SHIP] = function ()
			if slot1_1.bg == "red" then
				return Color.NewHex("d96964"), Color.NewHex("d96964")
			elseif slot1_1.bg == "blue" then
				return Color.NewHex("39bfff"), Color.NewHex("26b1f3")
			end
		end
	})
end

slot0_0.PlaySpecialStory = function(slot0, slot1_1)
	local slot2, slot4, slot5
	slot2 = getProxy(NewEducateProxy)
	slot2 = slot2:GetCurChar()
	slot4 = pg.NewStoryMgr.GetInstance()
	slot5 = pg.NewStoryMgr.GetInstance()

	slot5:PlayForTb(slot0, slot2.id .. "_" .. slot2:GetPersonalityTag(), function (slot0, slot1)
		existCall(slot1_1(slot0, slot1))
	end, true)

	if not slot4:IsPlayed(slot0) then
		getProxy(NewEducateProxy):UpdateUnlock()

		slot5 = slot2:GetPermanentData():GetMemoryIdByName(slot0)

		if slot5 then
			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataMemory(slot2:GetGameCnt(), slot2:GetRoundData().round, slot5))
		end
	end
end

slot0_0.PlaySpecialStoryList = function(slot0, slot1_1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in ipairs(slot0) do
		table.insert(slot2, function (slot0)
			slot0_0.PlaySpecialStory(slot7_1, slot0)
		end)
	end

	seriesAsync(slot2, function ()
		existCall(slot1_1)
	end)
end

slot0_0.IsPersonalDrop = function(slot0)
	return slot0.type == NewEducateConst.DROP_TYPE.ATTR and pg.child2_attr[slot0.id].type == NewEducateChar.ATTR_TYPE.PERSONALITY
end

slot0_0.GetBenefitValue = function(slot0, slot1)
	return math.max(0, math.floor(slot0 * (1 + slot1.ratio / 10000) + slot1.value))
end

slot0_0.GetTarotDetailDescKey = function()
	return NewEducateConst.NEW_EDUCATE_TAROT_DETAIL_DESC .. "_" .. getProxy(PlayerProxy):getRawData().id .. "_" .. getProxy(NewEducateProxy):GetCurChar().id
end

slot0_0.IsShowTarotDeatilDesc = function()
	return PlayerPrefs.GetInt(slot0_0.GetTarotDetailDescKey()) == 1
end

slot0_0.SetTarotDeatilDescData = function(slot0)
	PlayerPrefs.SetInt(slot0_0:GetTarotDetailDescKey(), slot0 and 1 or 0)
end

slot0_0.GetNewTipKey = function()
	return NewEducateConst.NEW_EDUCATE_NEW_CHILD_TIP .. "_" .. getProxy(PlayerProxy):getRawData().id .. "_" .. pg.child2_data.all[#pg.child2_data.all]
end

slot0_0.IsShowNewChildTip = function()
	if LOCK_EDUCATE_SYSTEM or LOCK_NEW_EDUCATE_SYSTEM then
		return false
	end

	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, LOCK_NEW_EDUCATE_SYSTEM and "EducateMediator" or "NewEducateSelectMediator") then
		return false
	end

	return PlayerPrefs.GetInt(slot0_0.GetNewTipKey()) ~= 1
end

slot0_0.ClearShowNewChildTip = function()
	PlayerPrefs.SetInt(slot0_0.GetNewTipKey(), 1)
end

slot0_0.ClearEventPerformance = function(slot0)
	local slot1, slot2_1
	slot1 = getProxy(PlayerProxy)
	slot2_1 = NewEducateConst.NEW_EDUCATE_EVENT_TIP .. "_" .. slot1:getRawData().id .. "_" .. slot0.id .. "_" .. slot0:GetGameCnt() .. "_"

	underscore.each(underscore.select(pg.child2_site_event_group.all, function (slot0)
		return #pg.child2_site_event_group[slot0].performance > 0
	end), function (slot0)
		PlayerPrefs.SetInt(slot2_1 .. slot0, 0)
	end)
end

slot0_0.TrackRoundEnd = function()
	local slot2, slot3, slot0_1
	slot0_1 = getProxy(NewEducateProxy):GetCurChar()
	slot2, slot3 = slot0_1:GetBenefitData():GetAllIds()

	pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataRoundEnd(slot0_1.id, slot0_1:GetGameCnt(), slot0_1:GetRoundData().round, slot0_1:GetResByType(NewEducateChar.RES_TYPE.MOOD), slot0_1:GetResByType(NewEducateChar.RES_TYPE.MONEY), slot0_1:GetResByType(NewEducateChar.RES_TYPE.FAVOR), slot0_1:GetPersonality(), table.concat(underscore.map(slot0_1:GetAttrIds(), function (slot0)
		return slot0_1:GetAttr(slot0)
	end) or {}, ","), table.concat(slot2, ",") .. ";" .. table.concat(slot3, ",")))
end

slot0_0.TrackEnterTime = function()
	if getProxy(NewEducateProxy):GetEnterTime() == 0 then
		getProxy(NewEducateProxy):RecordEnterTime()
		pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataEnter(getProxy(NewEducateProxy):GetCurChar().id, 0))
	end
end

slot0_0.TrackExitTime = function()
	local slot0
	slot0 = getProxy(NewEducateProxy):GetEnterTime()

	if slot0 ~= 0 then
		pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataEnter(getProxy(NewEducateProxy):GetCurChar().id, 1, pg.TimeMgr.GetInstance():GetServerTime() - slot0))
		getProxy(NewEducateProxy):RecordEnterTime(0)
	end
end

slot0_0.GetAllUnlockSecretaryIds = function()
	local slot0, slot1
	slot0 = getProxy(EducateProxy):GetSecretaryIDs() or {}

	if not LOCK_NEW_EDUCATE_SYSTEM then
		slot1 = getProxy(NewEducateProxy)

		for slot5, slot6 in ipairs(pg.child2_data.all) do
			if slot1:GetChar(slot6) and slot1:GetChar(slot6):GetPermanentData() then
				slot0 = table.mergeArray(slot0, slot1:GetChar(slot6):GetPermanentData():GetUnlockSecretaryIds())
			end
		end
	end

	return slot0
end

slot0_0.GetEducateCharacterList = function()
	local slot0
	slot0 = {}

	for slot4, slot5 in pairs(pg.secretary_special_ship.get_id_list_by_character_id) do
		if not LOCK_NEW_EDUCATE_SYSTEM or slot4 == 1000 then
			table.insert(slot0, EducateCharCharacter.New(slot4))
		end
	end

	return slot0
end

slot0_0.GetSecIdBySkinId = function(slot0)
	for slot4, slot5 in ipairs(pg.secretary_special_ship.all) do
		if pg.secretary_special_ship[slot5].unlock_type == EducateConst.SECRETARY_UNLCOK_TYPE_SHOP and pg.secretary_special_ship[slot5].unlock[1] == slot0 then
			return slot5
		end
	end
end

slot0_0.GetShipNameBySecId = function(slot0)
	return pg.secretary_special_ship[slot0].name
end

slot0_0.IsUnlockDefaultShip = function(slot0)
	return table.contains(slot0_0.GetAllUnlockSecretaryIds(), pg.secretary_special_ship[slot0].character_id)
end

slot0_0.HasAnyUnlockShip = function()
	local slot0
	slot0 = slot0_0.GetAllUnlockSecretaryIds()

	if not slot0 then
		return false
	end

	return _.any(slot0, function (slot0)
		return pg.secretary_special_ship[slot0].character_id == slot0
	end)
end

slot0_0.UpdateUnlockBySkinId = function(slot0)
	local slot2
	slot2 = pg.secretary_special_ship[slot0_0.GetSecIdBySkinId(slot0)].tb_id

	if slot2 == 0 then
		getProxy(EducateProxy):updateSecretaryIDs(true)
	else
		getProxy(NewEducateProxy):UpdateUnlock(slot2)
	end
end

slot0_0.GetEducateCharSlotMaxCnt = function()
	if LOCK_EDUCATE_SYSTEM then
		return 0
	end

	if getProxy(PlayerProxy):getRawData():ExistEducateChar() or slot0_0.HasAnyUnlockShip() then
		return 1
	else
		return 0
	end
end

slot0_0.GetCGCharSlotMaxCnt = function()
	if getProxy(PlayerProxy):getRawData():ExistCgChar() then
		return 1
	else
		return 0
	end
end

slot0_0.ReqDataForServer = function()
	local slot0
	slot0 = {}

	if not LOCK_EDUCATE_SYSTEM then
		table.insert(slot0, function (slot0)
			pg.ConnectionMgr.GetInstance():Send(27000, {
				type = 1
			}, 27001, slot0)
		end)
	end

	if not LOCK_NEW_EDUCATE_SYSTEM then
		for slot4, slot5_1 in ipairs(pg.child2_data.all) do
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.ConnectionMgr.GetInstance()

				slot1:Send(29001, {
					id = slot5_1
				}, 29002, slot0)
			end)
		end
	end

	seriesAsync(slot0, function ()
	end)
end

return slot0_0
