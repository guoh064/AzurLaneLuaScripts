local slot0_0
slot0_0 = {
	FilterRoomType = function (slot0, slot1)
		local slot2
		if slot1 == PlayRoomConst.PLAY_ROOM_TYPE.ALL then
			return Clone(slot0)
		end

		slot2 = {}

		for slot6, slot7 in ipairs(slot0) do
			if slot7.roomType == slot1 then
				table.insert(slot2, slot7)
			end
		end

		return slot2
	end,
	FilterRoomState = function (slot0, slot1)
		local slot2
		if slot1 == PlayRoomConst.PLAY_ROOM_STATE.ALL then
			return Clone(slot0)
		end

		slot2 = {}

		for slot6, slot7 in ipairs(slot0) do
			if slot7.roomState == slot1 then
				table.insert(slot2, slot7)
			end
		end

		return slot2
	end
}

slot0_0.SortRoomList = function(slot0, slot1_1, slot2_1)
	if PlayRoomConst.ROOM_SORT_TYPE.ROOM_CREATE_TIME == slot1_1 then
		if slot2_1 then
			return slot0
		else
			return _.reverse(slot0)
		end
	end

	table.sort(slot0, function (slot0_2, slot1_2)
		return switch(slot1_1, {
			[PlayRoomConst.ROOM_SORT_TYPE.ROOM_PLAYER_SUM] = function ()
				if slot0_2.teamCnt == slot1_2.teamCnt then
					return slot0_2.roomState < slot1_2.roomState
				end

				if slot2_1 then
					return slot0_2.teamCnt < slot1_2.teamCnt
				else
					return slot1_2.teamCnt < slot0_2.teamCnt
				end
			end,
			[PlayRoomConst.ROOM_SORT_TYPE.ROOM_VIEWER_CNT] = function ()
				if slot0_2.viewerCnt == slot1_2.viewerCnt then
					return slot0_2.roomState < slot1_2.roomState
				end

				if slot2_1 then
					return slot0_2.viewerCnt < slot1_2.viewerCnt
				else
					return slot1_2.viewerCnt < slot0_2.viewerCnt
				end
			end
		})
	end)

	return slot0
end

slot0_0.GetMaxTeamCnt = function(slot0)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(pg.mode_room[slot0].count) do
		slot2 = slot2 + slot7
	end

	return slot2
end

slot0_0.GetMaxViewerCnt = function(slot0)
	return pg.mode_room[slot0].viewer_count
end

slot0_0.GetMaxPlayerCnt = function(slot0)
	return slot0_0.GetMaxTeamCnt(slot0)
end

slot0_0.IsViewer = function()
	return table.contains(getProxy(PlayRoomProxy):GetRoomData().viewerList, getProxy(PlayerProxy):getPlayerId())
end

slot0_0.IsPlayerFull = function()
	local slot1
	slot1 = getProxy(PlayRoomProxy):GetRoomData()

	return slot0_0.GetMaxTeamCnt(slot1.gameType) <= #slot1.teamList
end

slot0_0.IsViewerFull = function()
	local slot1
	slot1 = getProxy(PlayRoomProxy):GetRoomData()

	return slot0_0.GetMaxViewerCnt(slot1.gameType) <= #slot1.viewerList
end

slot0_0.GetUnfullTeamIndex = function(slot0)
	local slot2
	slot2 = getProxy(PlayRoomProxy):GetRoomData()

	for slot7, slot8 in ipairs(pg.mode_room[slot2.gameType].count) do
		if slot8 > #slot2.teamPosList[slot7] then
			return slot7
		end
	end

	return nil
end

slot0_0.GetHostID = function()
	return getProxy(PlayRoomProxy):GetRoomData().roomID
end

slot0_0.CanStartGame = function()
	slot1 = getProxy(PlayRoomProxy):GetRoomData()

	return #slot1.teamList == #slot1.readyList
end

slot0_0.GetServerName = function(slot0)
	slot1 = bit.rshift(slot0, 26)

	for slot5, slot6 in pairs(getProxy(ServerProxy):getData()) do
		if table.keyof(slot6.ids, slot1) then
			return slot6.name
		end
	end

	return i18n("match_ui_server_unkonw")
end

slot0_0.GetPtScrore = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityByType(slot0_0.GameTypeToActivityType(slot0))

	return slot2 and slot2.data1 or 0
end

slot0_0.GetPtScoreIcon = function(slot0)
	local slot1_1
	slot1_1 = slot0_0.GameTypeToActivityType(slot0)

	return switch(slot1_1, {
		[ActivityConst.ACTIVITY_TYPE_ISLAND_CHEAT_BAR] = function ()
			local slot0, slot1, slot2, slot8
			slot0 = getProxy(ActivityProxy):getActivityByType(slot1_1)
			slot1 = slot0 and slot0.data1 or 0
			slot2 = nil

			for slot6, slot7 in ipairs(pg.island_integral_rank.all) do
				slot8 = pg.island_integral_rank[slot7]

				if slot8.lower_limit <= slot1 then
					slot2 = slot8.icon
				end
			end

			return slot2
		end
	}, function ()
		assert(false, "非法activity类型")
	end)
end

slot0_0.GameTypeToActivityType = function(slot0)
	return pg.mode_room[slot0].activity_type
end

slot0_0.SearchRoomList = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in ipairs(getProxy(PlayRoomProxy):GetPlayRoomList()) do
		if string.match(slot0, "^%d+$") ~= nil and slot7.id == tonumber(slot0) then
			table.insert(slot1, slot7)
		end

		if slot7.name == slot0 then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.GetGameTypeID = function()
	return slot0_0.GameTypeID or PlayRoomConst.GAME_TYPE.CHEATER_TAVERN
end

slot0_0.SetGameTypeID = function(slot0)
	slot0_0.GameTypeID = slot0
end

slot0_0.ShowPunishementBox = function(slot0)
	local slot1, slot2
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot0 <= slot1 then
		return
	end

	slot2 = pg.MsgboxMgr.GetInstance()

	slot2:ShowMsgBox({
		hideNo = true,
		content = i18n("match_ui_punishment1", slot0 - slot1),
		yesText = i18n("match_ui_punishment2")
	})
end

slot0_0.GetGameViewID = function(slot0)
	local slot1
	slot1 = slot0_0.GetGameTypeID()

	for slot5, slot6 in ipairs(slot0) do
		if slot6.game_type == slot1 then
			return slot6
		end
	end

	assert(false, "未找到对应游戏类型的角色装扮：" .. slot1)
end

return slot0_0
