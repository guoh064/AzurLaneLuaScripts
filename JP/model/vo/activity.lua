local slot0_0, slot1_0, slot2_0
slot0_0 = class("Activity", import(".BaseVO"))
slot0_0.MAINTAIN = 0
slot0_0.NATURAL_EXPIRE = 1
slot1_0 = nil

slot0_0.GetType2Class = function()
	if slot1_0 then
		return slot1_0
	end

	slot1_0 = {
		[ActivityConst.ACTIVITY_TYPE_HITMONSTERNIAN] = BeatMonterNianActivity,
		[ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT] = CollectionEventActivity,
		[ActivityConst.ACTIVITY_TYPE_RETURN_AWARD] = ReturnerActivity,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = BuildingBuffActivity,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = BuildingBuff2Activity,
		[ActivityConst.ACTIVITY_TYPE_ATELIER_LINK] = AtelierActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = ActivityBossActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_CRUSING] = CrusingActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_HEI5] = Hei5Activity,
		[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = BossRushActivity,
		[ActivityConst.ACTIVITY_TYPE_EXTRA_BOSSRUSH_RANK] = BossRushRankActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = CollabrateBossRushActivity,
		[ActivityConst.ACTIVITY_TYPE_WORKBENCH] = WorkBenchActivity,
		[ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG] = VirtualBagActivity,
		[ActivityConst.ACTIVITY_TYPE_SCULPTURE] = SculptureActivity,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING] = SpringActivity,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING_2] = Spring2Activity,
		[ActivityConst.ACTIVITY_TYPE_TASK_RYZA] = ActivityTaskActivity,
		[ActivityConst.ACTIVITY_TYPE_PUZZLA] = PuzzleActivity,
		[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON] = SkinCouponActivity,
		[ActivityConst.ACTIVITY_TYPE_MANUAL_SIGN] = ManualSignActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = BossSingleActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = BossSingleVariableActivity,
		[ActivityConst.ACTIVITY_TYPE_EVENT_SINGLE] = SingleEventActivity,
		[ActivityConst.ACTIVITY_TYPE_LINER] = LinerActivity,
		[ActivityConst.ACTIVITY_TYPE_TOWN] = TownActivity,
		[ActivityConst.ACTIVITY_TYPE_TOWN2] = TownActivity2,
		[ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE] = AirFightActivity,
		[ActivityConst.ACTIVITY_TYPE_NOT_TRACEABLE] = NotTraceableTaskActivity,
		[ActivityConst.ACTIVITY_TYPE_HOLIDAY_VILLA] = VirtualBagActivity,
		[ActivityConst.ACTIVITY_TYPE_CITY_REBUILD] = VirtualBagActivity,
		[ActivityConst.ACTIVITY_TYPE_ISLAND_DRAW_AWARD] = DrawAwardActivity,
		[ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_UP] = LoveLetterActivity,
		[ActivityConst.ACTIVITY_TYPE_MALL] = MallActivity,
		[ActivityConst.ACTIVITY_TYPE_AUCTION_GAME] = AuctionGameActivity,
		[ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN] = ReversePacmanActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_RANK] = PTRankActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = PTBuffActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = PTBuffActivity,
		[ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE] = URExchangeActivity,
		[ActivityConst.ACTIVITY_TYPE_BUY_SKIN_GIVE_GIFT] = BuySkinGiveGiftActivity
	}

	return slot1_0
end

slot0_0.Create = function(slot0)
	return (slot0_0.GetType2Class()[pg.activity_template[slot0.id].type] or Activity).New(slot0)
end

slot0_0.Ctor = function(slot0, slot1)
	local slot7
	slot0.id = slot1.id
	slot0.configId = slot0.id
	slot0.stopTime = slot1.stop_time
	slot0.level = defaultValue(slot1.level, 0)
	slot0.data1 = defaultValue(slot1.data1, 0)
	slot0.data2 = defaultValue(slot1.data2, 0)
	slot0.data3 = defaultValue(slot1.data3, 0)
	slot0.data4 = defaultValue(slot1.data4, 0)
	slot0.str_data1 = defaultValue(slot1.str_data1, "")
	slot0.data1_list = {}
	slot2 = ipairs
	slot3 = slot1.data1_list or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot0.data1_list, slot6)
	end

	slot0.data2_list = {}
	slot2 = ipairs
	slot3 = slot1.data2_list or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot0.data2_list, slot6)
	end

	slot0.data3_list = {}
	slot2 = ipairs
	slot3 = slot1.data3_list or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot0.data3_list, slot6)
	end

	slot0.data4_list = {}
	slot2 = ipairs
	slot3 = slot1.data4_list or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot0.data4_list, slot6)
	end

	slot0.data1KeyValueList = {}
	slot2 = ipairs
	slot3 = slot1.date1_key_value_list or {}

	for slot5, slot6 in slot2(slot3) do
		slot0.data1KeyValueList[slot6.key] = {}
		slot7 = ipairs
		slot8 = slot6.value_list or {}

		for slot10, slot11 in slot7(slot8) do
			slot0.data1KeyValueList[slot6.key][slot11.key] = slot11.value
		end
	end

	slot0.buffList = {}
	slot2 = ipairs
	slot3 = slot1.buff_list or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot0.buffList, ActivityBuff.New(slot0.id, slot6.id, slot6.timestamp))
	end

	if slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP then
		slot0.data2KeyValueList = {}
		slot2 = ipairs
		slot3 = slot1.date1_key_value_list or {}

		for slot5, slot6 in slot2(slot3) do
			slot7 = slot6.key
			slot0.data2KeyValueList[slot7] = {
				value = slot6.value,
				dataMap = {}
			}
			slot9 = ipairs
			slot10 = slot6.value_list or {}

			for slot12, slot13 in slot9(slot10) do
				slot0.data2KeyValueList[slot7].dataMap[slot13.key] = slot13.value
			end
		end
	end

	slot0.clientData1 = 0
	slot0.clientList = {}
end

slot0_0.GetBuffList = function(slot0)
	return slot0.buffList
end

slot0_0.AddBuff = function(slot0, slot1)
	assert(isa(slot1, ActivityBuff), "activityBuff should instance of ActivityBuff")
	table.insert(slot0.buffList, slot1)
end

slot0_0.setClientList = function(slot0, slot1)
	slot0.clientList = slot1
end

slot0_0.getClientList = function(slot0)
	return slot0.clientList
end

slot0_0.updateDataList = function(slot0, slot1)
	table.insert(slot0.data1_list, slot1)
end

slot0_0.setDataList = function(slot0, slot1)
	slot0.data1_list = slot1
end

slot0_0.updateKVPList = function(slot0, slot1, slot2, slot3)
	if not slot0.data1KeyValueList[slot1] then
		slot0.data1KeyValueList[slot1] = {}
	end

	slot0.data1KeyValueList[slot1][slot2] = slot3
end

slot0_0.getKVPList = function(slot0, slot1, slot2)
	if not slot0.data1KeyValueList[slot1] then
		slot0.data1KeyValueList[slot1] = {}
	end

	return slot0.data1KeyValueList[slot1][slot2] or 0
end

slot0_0.getData1 = function(slot0)
	return slot0.data1
end

slot0_0.getData2 = function(slot0)
	return slot0.data2
end

slot0_0.getData3 = function(slot0)
	return slot0.data3
end

slot0_0.getStrData1 = function(slot0)
	return slot0.str_data1
end

slot0_0.getData1List = function(slot0)
	return slot0.data1_list
end

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_template
end

slot0_0.getDataConfigTable = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("type")
	slot2 = slot0:getConfig("config_id")

	if slot1 == ActivityConst.ACTIVITY_TYPE_MONOPOLY then
		return pg.activity_event_monopoly[tonumber(slot2)]
	elseif slot1 == ActivityConst.ACTIVITY_TYPE_PIZZA_PT or slot1 == ActivityConst.ACTIVITY_TYPE_PT_BUFF or slot1 == ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2 then
		return pg.activity_event_pt[tonumber(slot2)]
	elseif slot1 == ActivityConst.ACTIVITY_TYPE_VOTE then
		return pg.activity_vote[tonumber(slot2)]
	end
end

slot0_0.getDataConfig = function(slot0, slot1)
	local slot2
	slot2 = slot0:getDataConfigTable()

	assert(slot2, "miss config : " .. slot0.id)

	return slot2 and slot2[slot1]
end

slot0_0.getIslandConfigTable = function(slot0)
	return pg.island_activity_template[slot0.configId]
end

slot0_0.getIslandConfig = function(slot0, slot1)
	local slot2
	slot2 = slot0:getIslandConfigTable()

	assert(slot2, "miss config : " .. slot0.id)

	return slot2 and slot2[slot1] or slot0:getConfig(slot1)
end

slot0_0.isIslandShow = function(slot0)
	return slot0:getIslandConfigTable() and slot0:getIslandConfig("is_show") > 0
end

slot0_0.isHide = function(slot0)
	return slot0:isEnd() or slot0:isLevelLimited()
end

slot0_0.isEnd = function(slot0)
	return slot0.stopTime > 0 and slot0.stopTime <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.isLevelLimited = function(slot0, slot1)
	return slot0.level > 0 and (slot1 or getProxy(PlayerProxy):getRawData().level) < slot0.level
end

slot0_0.increaseUsedCount = function(slot0, slot1)
	if slot1 == 1 then
		slot0.data1 = slot0.data1 + 1
	elseif slot1 == 2 then
		slot0.data2 = slot0.data2 + 1
	end
end

slot0_0.readyToAchieve = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = slot0:IsShowTipById()
	slot3 = slot0:IsShowTipByClient()

	if slot1 then
		return slot2
	end

	if slot3 then
		return slot3
	end

	slot0_0.readyToAchieveDic = slot0_0.readyToAchieveDic or {
		[ActivityConst.ACTIVITY_TYPE_DONOTHING] = function (slot0)
			if LevelDropUpActUtil.IsLevelDropUpAct(slot0.id) then
				return LevelDropUpActUtil.ShouldTipLevelDropUpAct(slot0.id)
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_CARD_PAIRS] = function (slot0)
			return slot0.data2 < math.ceil(os.difftime(pg.TimeMgr.GetInstance():GetServerTime(), slot0.data3) / 86400) and slot0.data2 < slot0:getConfig("config_data")[4]
		end,
		[ActivityConst.ACTIVITY_TYPE_LEVELAWARD] = function (slot0)
			local slot2, slot8
			slot1 = getProxy(PlayerProxy):getRawData()
			slot2 = pg.activity_level_award[slot0:getConfig("config_id")]

			for slot6 = 1, #slot2.front_drops do
				slot8 = slot2.front_drops[slot6][1]

				if slot8 <= slot1.level and not _.include(slot0.data1_list, slot8) then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_CHARGEAWARD] = function (slot0)
			return ChargeAwardPage.IsShowTip(slot0)
		end,
		[ActivityConst.ACTIVITY_TYPE_STORY_AWARD] = function (slot0)
			local slot2, slot7
			slot1 = getProxy(PlayerProxy):getRawData()
			slot2 = pg.activity_event_chapter_award[slot0:getConfig("config_id")]

			for slot6 = 1, #slot2.chapter do
				slot7 = slot2.chapter[slot6]

				if getProxy(ChapterProxy):isClear(slot7) and not _.include(slot0.data1_list, slot7) then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TASKS] = function (slot0)
			local slot1, slot3, slot4, slot6, slot7, slot9, slot2_2
			slot1 = slot0:getConfig("config_client").subType

			if slot1 then
				return slot0:activityTasksSubTypeFunc(slot1)
			end

			slot2_2 = getProxy(TaskProxy)
			slot3 = _.flatten(slot0:getConfig("config_data"))

			if IslandTaskActhelper.IsIslandTaskAct(slot0) then
				return IslandTaskActhelper.ShouldTipIslandTask(slot0)
			end

			if _.any(slot3, function (slot0)
				local slot1, slot2
				slot1 = slot2_2
				slot2 = slot1
				slot1 = slot1.getTaskById(slot2, slot0)

				return slot1 and slot1:isFinish() and not slot1:isReceive()
			end) then
				return true
			end

			slot4 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE)

			if slot4 and not slot4:isEnd() and slot4:getConfig("config_client").linkActID == slot0.id and slot4:readyToAchieve() then
				return true
			end

			if slot0:getConfig("config_client") and slot0:getConfig("config_client").decodeGameId then
				slot6 = getProxy(MiniGameProxy):GetHubByGameId(slot0:getConfig("config_client").decodeGameId)

				if slot6 then
					slot7 = slot0:getConfig("config_data")
					slot9 = _.all(slot7[#slot7], function (slot0)
						return getProxy(TaskProxy):getFinishTaskById(slot0) ~= nil
					end)

					if slot6.ultimate <= 0 and slot9 then
						return true
					end
				end
			end

			if slot0:getConfig("config_client") and slot0:getConfig("config_client").linkTaskPoolAct then
				slot6 = getProxy(ActivityProxy):getActivityById(slot0:getConfig("config_client").linkTaskPoolAct)

				if slot6 and slot6:readyToAchieve() then
					return true
				end
			end

			if slot0:getConfig("config_client") and slot0:getConfig("config_client").link_act then
				slot6 = getProxy(ActivityProxy):getActivityById(slot0:getConfig("config_client").link_act)

				if slot6 and slot6:readyToAchieve() then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_LIST] = ActivityConst.ACTIVITY_TYPE_TASKS,
		[ActivityConst.ACTIVITY_TYPE_HITMONSTERNIAN] = function (slot0)
			local slot1
			slot1 = slot0:GetCountForHitMonster()

			return not (slot0:GetDataConfig("hp") <= slot0.data3) and slot1 > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_DODGEM] = function (slot0)
			local slot2, slot3
			slot1 = pg.TimeMgr.GetInstance()
			slot2 = slot1:DiffDay(slot0.data1, slot1:GetServerTime()) + 1
			slot3 = slot0:getConfig("config_id")

			if slot3 == 1 then
				return slot0.data4 == 0 and slot0.data2 >= 7 or defaultValue(slot0.data2_list[1], 0) > 0 or defaultValue(slot0.data2_list[2], 0) > 0 or slot0.data2 < math.min(slot2, 7) or slot0.data3 < slot2
			elseif slot3 == 2 then
				return slot0.data4 == 0 and slot0.data2 >= 7 or defaultValue(slot0.data2_list[1], 0) > 0 or defaultValue(slot0.data2_list[2], 0) > 0 or slot0.data2 < math.min(slot2, 7)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MONOPOLY] = function (slot0)
			slot9 = slot0.data2_list[1] - slot0.data2_list[2]

			return math.ceil((pg.TimeMgr.GetInstance():GetServerTime() - slot0.data1) / 86400) * slot0:getDataConfig("daily_time") + slot0.data1_list[1] - slot0.data1_list[2] > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_PIZZA_PT] = function (slot0)
			local slot4, slot5, slot6, slot8, slot12
			slot2 = ActivityPtData.New(slot0):CanGetAward()
			slot3 = true

			if slot0:getConfig("config_client") then
				slot4 = slot0:getConfig("config_client").task_act_id

				if slot4 and slot4 ~= 0 and pg.activity_template[slot4] then
					slot6 = _.flatten(pg.activity_template[slot4].config_data)

					if slot6 and #slot6 > 0 then
						slot7 = getProxy(TaskProxy)

						for slot11 = 1, #slot6 do
							slot12 = slot7:getTaskById(slot6[slot11])

							if slot12 and slot12:isFinish() then
								return true
							end
						end
					end
				end
			end

			slot4 = false
			slot5 = slot0:getConfig("config_client").fireworkActID

			if slot5 and slot5 ~= 0 then
				slot6 = getProxy(ActivityProxy):getActivityById(slot5)
				slot4 = slot6 and slot6:readyToAchieve() or false
			end

			slot6 = slot0:getConfig("config_client")[2]
			slot8 = slot6

			if type(slot8) == "number" then
				slot8 = slot6
				slot7 = ManualSignActivity.IsManualSignActAndAnyAwardCanGet(slot8)
			else
				slot7 = false
			end

			return slot2 and slot3 or slot4 or slot7
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = ActivityConst.ACTIVITY_TYPE_PIZZA_PT,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = ActivityConst.ACTIVITY_TYPE_PIZZA_PT,
		[ActivityConst.ACTIVITY_TYPE_RETURN_AWARD] = function (slot0)
			local slot1, slot3, slot4, slot5, slot6, slot8, slot2_2
			slot1 = slot0.data1

			if slot1 == 1 then
				slot2_2 = pg.activity_template_headhunting[slot0.id]
				slot3 = slot2_2.target
				slot4 = 0

				for slot8, slot9 in ipairs(slot0:getClientList()) do
					slot4 = slot4 + slot9:getPt()
				end

				slot5 = 0

				for slot9 = #slot3, 1, -1 do
					if table.contains(slot0.data1_list, slot3[slot9]) then
						slot5 = slot9

						break
					end
				end

				slot6 = slot2_2.drop_client
				slot8 = _.any(slot2_2.tasklist, function (slot0)
					local slot1, slot2
					slot1 = getProxy(TaskProxy)
					slot2 = slot1
					slot1 = slot1.getTaskById(slot2, slot0)

					return slot1 and slot1:isFinish() and not slot1:isReceive()
				end)

				return slot3[math.min(slot5 + 1, #slot6)] <= slot4 and slot5 ~= #slot6 or slot8
			elseif slot1 == 2 then
				slot2_2 = getProxy(TaskProxy)

				return _.any(_.flatten(pg.activity_template_returnner[slot0.id].task_list), function (slot0)
					local slot1, slot2
					slot1 = slot2_2
					slot2 = slot1
					slot1 = slot1.getTaskById(slot2, slot0)

					return slot1 and slot1:isFinish()
				end)
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_MINIGAME] = function (slot0)
			local slot1
			slot1 = getProxy(MiniGameProxy):GetHubByHubId(slot0:getConfig("config_id"))

			if slot1.count > 0 then
				return true
			end

			if slot1:getConfig("reward") ~= 0 and slot1:getConfig("reward_need") <= slot1.usedtime and slot1.ultimate == 0 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TURNTABLE] = function (slot0)
			local slot2, slot3, slot4, slot10, slot12
			slot1 = pg.activity_event_turning[slot0:getConfig("config_id")]
			slot2 = slot0.data4

			if slot2 ~= 0 then
				slot3 = slot1.task_table[slot2]
				slot4 = getProxy(TaskProxy)

				for slot8, slot9 in ipairs(slot3) do
					slot10 = slot4:getTaskById(slot9)
					slot10 = slot10 or slot4:getFinishTaskById(slot9)

					if slot10:getTaskStatus() == 1 then
						return true
					end
				end

				if slot0.data3 < math.clamp(pg.TimeMgr.GetInstance():DiffDay(slot0.data1, pg.TimeMgr.GetInstance():GetServerTime()) + 1, 1, pg.activity_event_turning[slot0:getConfig("config_id")].total_num) then
					for slot10, slot11 in ipairs(slot3) do
						slot12 = slot4:getTaskById(slot11)
						slot12 = slot12 or slot4:getFinishTaskById(slot11)

						if slot12:getTaskStatus() ~= 2 then
							return false
						end
					end

					return true
				end
			elseif slot2 == 0 and slot0.data3 < math.clamp(pg.TimeMgr.GetInstance():DiffDay(slot0.data1, pg.TimeMgr.GetInstance():GetServerTime()) + 1, 1, pg.activity_event_turning[slot0:getConfig("config_id")].total_num) then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_LOTTERY_AWARD] = function (slot0)
			return slot0.data2 <= 0
		end,
		[ActivityConst.ACTIVITY_TYPE_SHRINE] = function (slot0)
			local slot1, slot2, slot4, slot11
			slot1 = slot0:getConfig("config_client").story
			slot2 = slot1 and #slot1
			slot2 = slot2 or 7
			slot4 = math.clamp(pg.TimeMgr.GetInstance():DiffDay(slot0.data3, pg.TimeMgr.GetInstance():GetServerTime()) + 1, 1, slot2)

			if slot1 then
				slot5 = pg.NewStoryMgr.GetInstance()
				slot6 = math.clamp(slot0.data2, 0, slot2)

				for slot10 = 1, slot4 do
					slot11 = slot1[slot10][1]

					if slot11 and slot10 <= slot6 and not slot5:IsPlayed(slot11) then
						return true
					end
				end
			end

			if slot2 <= slot4 and slot2 <= slot0.data2 and slot0.data1 <= 0 then
				return true
			end

			if Shrine2022View.IsNeedShowTipForShipCount() then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_LINK_LINK] = function (slot0)
			slot2 = pg.TimeMgr.GetInstance()

			return math.clamp(slot2:DiffDay(slot0.data3, slot2:GetServerTime()) + 1 - slot0.data2, 0, #slot0:getConfig("config_client")[3] - slot0.data2) > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = function (slot0_2)
			local slot7, slot8
			for slot5, slot6 in ipairs(slot0_2:GetBuildingIds()) do
				slot7 = slot0_2:GetBuildingLevel(slot6)
				slot8 = pg.activity_event_building[slot6]

				if slot8 and slot7 < #slot8.buff and underscore.all(slot8.material[slot7], function (slot0)
					local slot1, slot2, slot3, slot4, slot5
					slot1 = slot0[1]
					slot2 = slot0[2]
					slot3 = slot0[3]
					slot4 = 0

					if slot1 == DROP_TYPE_VITEM then
						assert(AcessWithinNull(Item.getConfigData(slot2), "link_id") == slot0_2.id)

						slot4 = slot0_2:GetMaterialCount(slot2)
					elseif DROP_TYPE_USE_ACTIVITY_DROP < slot1 then
						slot5 = AcessWithinNull(pg.activity_drop_type[slot1], "activity_id")

						assert(slot5)

						bagAct = getProxy(ActivityProxy):getActivityById(slot5)
						slot4 = bagAct:getVitemNumber(slot2)
					end

					return slot3 <= slot4
				end) then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = function (slot0, ...)
			return slot0_0.readyToAchieveDic[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF](slot0, ...) or slot0:CanRequest()
		end,
		[ActivityConst.ACTIVITY_TYPE_EXPEDITION] = function (slot0)
			if slot0.data3 > 0 and slot0.data1 ~= 0 then
				return true
			else
				for slot4 = 1, #slot0.data1_list do
					if not bit.band(slot0.data1_list[slot4], ActivityConst.EXPEDITION_TYPE_GOT) ~= 0 then
						if bit.band(slot0.data1_list[slot4], ActivityConst.EXPEDITION_TYPE_OPEN) ~= 0 then
							return true
						elseif bit.band(slot0.data1_list[slot4], ActivityConst.EXPEDITION_TYPE_BAOXIANG) ~= 0 then
							return true
						elseif bit.band(slot0.data1_list[slot4], ActivityConst.EXPEDITION_TYPE_BOSS) ~= 0 then
							return true
						end
					end
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_CLIENT_DISPLAY] = function (slot0)
			local slot1, slot2
			slot1 = slot0:getConfig("config_client")

			if slot1 and slot1.linkGameHubID then
				slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot1.linkGameHubID)

				if slot2 then
					if slot1.trimRed then
						if slot2.ultimate == 1 then
							return false
						end

						if slot2.usedtime == slot2:getConfig("reward_need") then
							return true
						end
					end

					return slot2.count > 0
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_BB] = function (slot0)
			return slot0.data2 > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_PUZZLA] = function (slot0)
			local slot3, slot4, slot5, slot1_2, slot2_2
			slot1_2 = slot0.data1_list
			slot2_2 = slot0.data2_list
			slot3 = slot0:GetPicturePuzzleIds()
			slot4 = slot0:getConfig("config_client").linkActID

			if slot4 then
				slot5 = getProxy(ActivityProxy):getActivityById(slot4)

				if slot5 and slot5:readyToAchieve() then
					return true
				end
			end

			if _.any(slot3, function (slot0)
				local slot2
				slot2 = table.contains(slot1_2, slot0)

				return not table.contains(slot2_2, slot0) and slot2
			end) then
				return true
			end

			slot5 = pg.activity_event_picturepuzzle[slot0.id]

			if slot5 and slot5.chapter > 0 and slot0.data1 < 1 then
				return true
			end

			if slot5 and #slot5.auto_finish_args > 0 and slot0.data1 == 1 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE] = function (slot0)
			return AirFightActivity.readyToAchieve(slot0)
		end,
		[ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE] = function (slot0)
			local slot1
			slot1 = WorldInPictureActiviyData.New(slot0)

			return not slot1:IsTravelAll() and slot1:GetTravelPoint() > 0 or slot1:GetDrawPoint() > 0 and slot1:AnyAreaCanDraw()
		end,
		[ActivityConst.ACTIVITY_TYPE_APRIL_REWARD] = function (slot0)
			if slot0.data1 == 0 then
				if slot0:getConfig("config_client").autounlock <= pg.TimeMgr.GetInstance():GetServerTime() - slot0:getStartTime() then
					return true
				end
			elseif slot0.data1 ~= 0 and slot0.data2 == 0 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_POOL] = function (slot0)
			local slot1, slot2, slot3, slot5, slot6, slot7, slot8, slot9, slot4_2
			slot1 = slot0:getConfig("config_client") or {}
			slot2 = getProxy(ActivityProxy)

			for slot6, slot7 in ipairs({
				"pt_act",
				"task_act"
			}) do
				slot8 = slot1[slot7]

				if slot8 and slot8 ~= 0 then
					slot9 = slot2:getActivityById(slot8)

					if slot9 and slot9:readyToAchieve() then
						return true
					end
				end
			end

			slot3 = slot0:getConfig("config_data")
			slot4_2 = getProxy(TaskProxy)

			if slot0.data1 >= #slot3 then
				return false
			end

			slot5 = pg.TimeMgr.GetInstance()
			slot6 = (slot5:DiffDay(slot0:getStartTime(), slot5:GetServerTime()) + 1) * slot0:getConfig("config_id")

			if slot6 > #slot3 then
				slot6 = #slot3 or slot6
			end

			slot7 = _.any(slot3, function (slot0)
				local slot1, slot2
				slot1 = slot4_2
				slot2 = slot1
				slot1 = slot1.getTaskById(slot2, slot0)

				return slot1 and slot1:isFinish()
			end)

			return slot6 - slot0.data1 > 0 and slot7
		end,
		[ActivityConst.ACTIVITY_TYPE_EVENT] = function (slot0)
			return PlayerPrefs.GetInt("ACTIVITY_TYPE_EVENT_" .. slot0.id .. "_" .. getProxy(PlayerProxy):getData().id) == 0
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_OTHER] = function (slot0)
			if slot0.data2 and slot0.data2 <= 0 and pg.activity_event_avatarframe[slot0:getConfig("config_id")].target <= slot0.data1 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING] = function (slot0)
			slot1, slot2 = slot0:GetUpgradeCost()

			if slot0:GetSlotCount() < slot0:GetTotalSlotCount() and slot2 <= slot0:GetCoins() then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_FIREWORK] = function (slot0)
			slot2 = slot0:getConfig("config_data")[2][2]
			slot3 = getProxy(PlayerProxy):getRawData():getResource(slot0:getConfig("config_data")[2][1])

			if slot0.data1 > 0 and slot2 <= slot3 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_FLOWER_FIELD] = function (slot0)
			slot1 = pg.TimeMgr.GetInstance()

			return slot1:GetTimeToNextTime(math.max(slot0.data1, slot0.data2)) <= slot1:GetServerTime()
		end,
		[ActivityConst.ACTIVITY_TYPE_ISLAND] = function (slot0)
			for slot4, slot5 in pairs(getProxy(SixthAnniversaryIslandProxy):GetNodeDic()) do
				if slot5:IsVisual() and slot5:RedDotHint() then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING_2] = function (slot0)
			return Spring2Activity.readyToAchieve(slot0)
		end,
		[ActivityConst.ACTIVITY_TYPE_CARD_PUZZLE] = function (slot0_2)
			local slot1_2, slot2_2, slot3_2
			slot1_2 = #slot0_2.data2_list
			slot2_2 = slot0_2:getData1List()
			slot3_2 = slot0_2:getConfig("config_data")[2]

			if #slot2_2 == #slot3_2 then
				return false
			end

			return (function ()
				for slot3, slot4 in ipairs(slot3_2) do
					if not table.contains(slot2_2, slot4[1]) and slot4[1] <= slot1_2 then
						return true
					end
				end

				return false
			end)() or (function ()
				return PlayerPrefs.GetInt("DAY_TIP_" .. slot0_2.id .. "_" .. getProxy(PlayerProxy):getData().id .. "_" .. slot0_2:getDayIndex()) == 0
			end)()
		end,
		[ActivityConst.ACTIVITY_TYPE_SURVEY] = function (slot0)
			local slot3, slot4
			slot1, slot2 = getProxy(ActivityProxy):isSurveyOpen()
			slot3 = getProxy(ActivityProxy)
			slot4 = slot3
			slot3 = slot3.isSurveyDone(slot4)

			return slot1 and not slot3 and not SurveyPage.IsEverEnter(slot2)
		end,
		[ActivityConst.ACTIVITY_TYPE_ZUMA] = function (slot0)
			return LaunchBallActivityMgr.GetInvitationAble(slot0.id)
		end,
		[ActivityConst.ACTIVITY_TYPE_GIFT_UP] = function (slot0_2)
			local slot1
			if getProxy(ShopsProxy):ShouldRefreshChargeList() then
				if not slot0_2.requestingChargeList then
					slot0_2.requestingChargeList = true

					pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
						callback = function ()
							slot0_2.requestingChargeList = nil

							pg.m02:sendNotification(ActivityProxy.ACTIVITY_UPDATED, slot0_2)
						end
					})
				end

				return false
			end

			slot1 = slot0_2:getConfig("config_client").gifts[2]

			return underscore(slot1):chain():first(math.min(#slot1, slot0_2:getNDay())):any(function (slot0)
				local slot1
				slot1 = getProxy(ShopsProxy):GetGiftCommodity(slot0, Goods.TYPE_GIFT_PACKAGE)

				return slot1:canPurchase() and slot1:inTime() and not slot1:IsGroupLimit()
			end):value()
		end,
		[ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE] = function (slot0)
			local slot7
			slot1 = getProxy(ShopsProxy):getActivityShopById(slot0:GetConfigClientSetting("shopId"))
			slot5 = "goodsId"

			for slot5, slot6 in ipairs(slot0:GetConfigClientSetting(slot5)) do
				slot7 = slot1:GetCommodityById(slot6)

				if slot7:canPurchase() then
					slot8 = slot7:GetConsume()

					if slot8.count <= slot8:getOwnedCount() then
						return true
					end
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON_COUNTING] = function (slot0)
			return slot0:getData1() > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_DAILY_STAGE_BONUS] = function (slot0)
			return slot0:NeedLoginRedPoint()
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_RYZA] = function (slot0)
			for slot5, slot6 in ipairs(getProxy(ActivityTaskProxy):getTaskById(slot0.id)) do
				if slot6:getTaskStatus() == 1 then
					return true
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MINIGAME] = function (slot0)
			if getProxy(MiniGameProxy):GetHubByHubId(slot0:getConfig("config_id")).count > 0 then
				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN] = function (slot0)
			local slot3, slot4
			slot3 = pg.TimeMgr.GetInstance()
			slot4 = slot3:GetServerTime()

			return slot0.data1 < #pg.activity_7_day_sign[slot0:getConfig("config_id")].front_drops and not slot3:IsSameDay(slot4, slot0.data2) and slot0.data2 < slot4
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_HEI5] = function (slot0)
			return #slot0:GetHei5UnreceiveAward() > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_TownSkinStory] = function (slot0)
			local slot1_2
			slot1_2 = pg.NewStoryMgr.GetInstance()

			if slot0.data1 > 0 and underscore.any(slot0:GetConfigClientSetting("story"), function (slot0)
				return not slot1_2:IsPlayed(slot0[1])
			end) then
				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MANUAL_SIGN] = function (slot0)
			return slot0:CanGetAward() or not slot0:TodayIsSigned()
		end,
		[ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_MAIL] = function (slot0)
			return slot0:getConfig("config_id") <= getProxy(PlayerProxy):getRawData().level and slot0.data1 == 0
		end,
		[ActivityConst.ACTIVITY_TYPE_ISLAND_GAME_PT] = function (slot0)
			local slot2_2
			slot2_2 = getProxy(IslandProxy):GetIsland():GetTaskAgency()

			return IslandGamePtTemplatePage.ShouldFirstTip(slot0.id) or _.any(pg.island_activity_pt_page[slot0:getIslandConfig("config_id")].task_id, function (slot0)
				local slot1, slot2
				slot1 = slot2_2
				slot2 = slot1
				slot1 = slot1.GetTask(slot2, slot0)

				return slot1 and slot1:IsFinish() and not slot2_2:IsFinishTask(slot0)
			end)
		end,
		[ActivityConst.ACTIVITY_TYPE_ISLAND_CHEATE_TAVERN] = function (slot0)
			for slot5, slot6 in ipairs(getProxy(ActivityTaskProxy):getTaskById(ActivityConst.ISLAND_BAR_ACT_ID)) do
				if slot6:getTaskStatus() == 1 then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN] = function (slot0)
			print("TODO: 红点功能")

			return false
		end
	}

	return switch(slot0:getConfig("type"), slot0_0.readyToAchieveDic, nil, slot0)
end

slot0_0.IsShowTipByClient = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:getConfig("config_client")

	if slot1.sub_act_id then
		slot2 = getProxy(ActivityProxy)
		slot3 = slot2
		slot2 = slot2.getActivityById(slot3, slot1.sub_act_id)

		return slot2 and not slot2:isEnd() and slot2:readyToAchieve()
	elseif slot1.is_showMedal then
		return ActivityMedalGroup.showTip(slot1.medal_group_id)
	elseif slot1.is_clickOnce then
		return PlayerPrefs.GetInt(Activity.GetPlayerActivyIDKey(slot0:getConfig("id")), 0) == 0
	else
		return false
	end
end

slot0_0.IsShowTipById = function(slot0)
	local slot1, slot3
	slot0_0.ShowTipTableById = slot0_0.ShowTipTableById or {
		[ActivityConst.ACTIVITY_ID_US_SKIRMISH_RE] = function (slot0)
			local slot3, slot4, slot10
			slot1 = getProxy(SkirmishProxy)

			slot1:UpdateSkirmishProgress()

			slot3 = 0
			slot4 = 0

			for slot8, slot9 in ipairs(slot1:getRawData()) do
				slot10 = slot9:GetState()

				if SkirmishVO.StateInactive < slot10 then
					slot3 = slot3 + 1
				end

				if slot10 == SkirmishVO.StateClear then
					slot4 = slot4 + 1
				end
			end

			return slot4 < slot3
		end,
		[ActivityConst.POCKY_SKIN_LOGIN] = function (slot0_2)
			local slot1, slot3, slot2_2, slot4_2, slot5_2, slot6_2
			slot1 = slot0_2:getConfig("config_client").linkids
			slot2_2 = getProxy(TaskProxy)
			slot3 = getProxy(ActivityProxy)
			slot4_2 = slot3:getActivityById(slot1[1])
			slot5_2 = slot3:getActivityById(slot1[2])
			slot6_2 = slot3:getActivityById(slot1[3])

			assert(slot4_2 and slot5_2 and slot6_2)

			return (function ()
				local slot0, slot4, slot6
				slot0 = _.flatten(slot0_2:getConfig("config_data"))
				slot4 = slot5_2.data3

				for slot4 = 1, math.min(#slot0, slot4) do
					slot6 = slot2_2:getTaskById(slot0[slot4])

					if slot6 and slot6:isFinish() and not slot6:isReceive() then
						return true
					end
				end
			end)() or (function ()
				return slot4_2 and slot4_2:readyToAchieve()
			end)() or (function ()
				return slot5_2 and slot5_2:readyToAchieve()
			end)() or (function ()
				local slot1
				if not slot6_2 or not slot6_2:readyToAchieve() or not slot4_2 then
					return false
				end

				slot1 = ActivityPtData.New(slot4_2)

				return slot1.level >= #slot1.targets
			end)()
		end,
		[ActivityConst.TOWERCLIMBING_SIGN] = function (slot0)
			local slot4
			slot2 = getProxy(MiniGameProxy):GetHubByHubId(9)
			slot4 = slot2:getConfig("reward_need")

			return slot2.ultimate == 0 and slot4 <= slot2.usedtime
		end,
		[pg.activity_const.NEWYEAR_SNACK_PAGE_ID.act_id] = NewYearSnackPage.IsTip,
		[ActivityConst.WWF_TASK_ID] = WWFPtPage.IsShowRed,
		[ActivityConst.NEWMEIXIV4_SKIRMISH_ID] = NewMeixiV4SkirmishPage.IsShowRed,
		[ActivityConst.JIUJIU_YOYO_ID] = JiujiuYoyoPage.IsShowRed,
		[ActivityConst.SENRANKAGURA_TRAIN_ACT_ID] = SenrankaguraTrainScene.IsShowRed,
		[ActivityConst.DORM_SIGN_ID] = DormSignPage.IsShowRed,
		[ActivityConst.DORM_SIGN_ID_2] = DormSignTwoPage.IsShowRed,
		[ActivityConst.DORM_SIGN_ID_3] = DormSignThirdPage.IsShowRed,
		[ActivityConst.ISLAND_SIGN_ID] = IslandSignPage.IsShowRed,
		[ActivityConst.GOASTSTORYACTIVITY_ID] = GhostSkinPageLayer.IsShowRed,
		[ActivityConst.YUMIA_BASE_ACT_ID] = YoumiyaStrongholdLayer.ShouldShowTip,
		[ActivityConst.NINJA_CITY_MAIN_ACTIVITY_ID] = function (slot0)
			if CityRebuildBookLayer.ShouldShowTip() or CityRebuildTasksLayer.ShouldShowTip() then
				return true
			end

			return false
		end,
		[ActivityConst.MALL_MAIN_ACTIVITY_ID] = function (slot0)
			return AnniversaryNineMainPage.IsTip()
		end,
		[ActivityConst.SAILING_SHIP_3_SKIN_ACT_ID] = SailingShip3SkinLayer.ShouldShowTip,
		[ActivityConst.HelenaPT_ACT_ID] = function (slot0)
			return HelenaScenarioPage:IsShowRed(slot0)
		end,
		[ActivityConst.LOVE_LETTER_LOGIN_ID] = function (slot0)
			local slot1, slot6, slot7
			slot1 = slot0:getNDay()

			for slot5 = 1, slot1 do
				slot6 = slot0:getConfig("config_data")[slot5]
				slot7 = slot6 and getProxy(TaskProxy):getTaskVO(slot6)
				slot7 = slot7 or nil

				if slot7 and slot7:getTaskStatus() == 1 then
					return true
				end
			end

			return false
		end,
		[ActivityConst.WindFogCorridor_SkinStory_MainPage] = function (slot0)
			local slot1_2
			slot1_2 = pg.NewStoryMgr.GetInstance()

			if slot0.data1 > 0 and underscore.any(slot0:GetConfigClientSetting("story"), function (slot0)
				return not slot1_2:IsPlayed(slot0[1])
			end) then
				return true
			end

			return WindFogCorridorSkinPageLayer.IsShowRed()
		end
	}
	slot1 = slot0_0.ShowTipTableById[slot0.id]
	slot3 = slot1

	return tobool(slot3), slot1 and slot1(slot0)
end

slot0_0.activityTasksSubTypeFunc = function(slot0, slot1)
	local slot3, slot4, slot6, slot7, slot14, slot18
	if slot1 == 1 then
		slot2 = 1
		slot3 = getProxy(TaskProxy)
		slot4 = slot0:getConfig("config_client").unlock_task
		slot6 = #slot4
		slot7 = math.min(slot0:getNDay(), slot6)
		slot8 = true

		for slot12 = 1, slot7 do
			if not slot8 then
				break
			end

			slot2 = slot12

			if slot12 < slot7 then
				for slot16, slot17 in ipairs(slot4[slot12]) do
					slot18 = slot3:getTaskById(slot17)
					slot18 = slot18 or slot3:getFinishTaskById(slot17)

					if not slot18 or slot18:getTaskStatus() ~= 2 then
						slot8 = false

						break
					end
				end
			end
		end

		for slot12, slot13 in ipairs(slot4[math.min(slot2, slot6)]) do
			slot14 = slot3:getTaskById(slot13)
			slot14 = slot14 or slot3:getFinishTaskById(slot13)

			if not slot14 then
				return false
			end

			if slot14:getTaskStatus() == 1 then
				return true
			end
		end

		if slot0:getConfig("config_client").storys then
			return ActivitySpStoryNode.HasReadableStory(slot0)
		end
	end

	if slot1 == TASK_SUB_TYPE_CLIENT_TRIGGER then
		slot4 = true
		slot2, slot3 = getActivityTask(slot0, slot4)

		return slot2 and (not slot3 or slot3:getTaskStatus() ~= 2)
	end

	return false
end

slot0_0.isShow = function(slot0)
	local slot1, slot3, slot4
	if LOCK_SKIN_US then
		slot2 = pg.gameset.levellimit_skinstory.description

		if getProxy(PlayerProxy):getRawData().level <= pg.gameset.levellimit_skinstory.key_value and table.contains(slot2, slot0.id) then
			return false
		end
	end

	if slot0:getConfig("is_show") <= 0 then
		return false
	end

	if slot0:isLevelLimited() then
		return false
	end

	if slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_RETURN_AWARD then
		return slot0.data1 ~= 0
	elseif slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_CLIENT_DISPLAY then
		slot1 = slot0:getConfig("config_client").display_link

		if slot1 then
			return underscore.any(slot1, function (slot0)
				return slot0[2] == 0 or pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(slot0[2]).time)
			end)
		end
	elseif slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_SURVEY then
		slot1 = getProxy(ActivityProxy)
		slot4 = slot1
		slot3 = slot1.isSurveyDone(slot4)

		return slot1:isSurveyOpen() and not slot3
	elseif slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE then
		slot1 = getProxy(ShopsProxy):getActivityShopById(slot0:GetConfigClientSetting("shopId"))
		slot5 = "goodsId"

		for slot5, slot6 in ipairs(slot0:GetConfigClientSetting(slot5)) do
			if slot1:GetCommodityById(slot6):canPurchase() then
				return true
			end
		end

		return false
	elseif slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TASK_RYZA and table.contains({
		ActivityConst.DORM_SIGN_ID,
		ActivityConst.DORM_SIGN_ID_2,
		ActivityConst.DORM_SIGN_ID_3
	}, slot0:getConfig("id")) then
		return #getProxy(ActivityProxy):getActivityById(slot0:getConfig("id")):getConfig("config_data") ~= #getProxy(ActivityTaskProxy):getFinishTaskById(slot0:getConfig("id"))
	end

	return true
end

slot0_0.isAfterShow = function(slot0)
	local slot2
	if slot0.configId == ActivityConst.ISLAND_SIGN_ID then
		local slot3_1
		slot2 = getProxy(ActivityTaskProxy)
		slot3_1 = slot2:GetActivityTasks(slot0.id)

		return _.all(_.flatten(slot0:getConfig("config_data")), function (slot0)
			local slot1
			slot1 = slot3_1[slot0]

			return slot1 and slot1:isOver()
		end)
	end

	if slot0.configId == ActivityConst.UR_TASK_ACT_ID or slot0.configId == ActivityConst.SPECIAL_WEAPON_ACT_ID then
		local slot1_1
		slot1_1 = getProxy(TaskProxy)

		return underscore.all(slot0:getConfig("config_data")[1], function (slot0)
			local slot1, slot2
			slot1 = slot1_1
			slot2 = slot1
			slot1 = slot1.getTaskVO(slot2, slot0)

			return slot1 and slot1:isReceive()
		end)
	end

	return false
end

slot0_0.getPageABNames = function(slot0)
	slot1 = slot0:getConfig("page_info")

	return {
		slot1.ui_name,
		slot1.ui_name2
	}
end

slot0_0.checkPageABExist = function(slot0)
	if not IsUnityEditor then
		return true
	end

	return underscore.all(slot0:getPageABNames(), function (slot0)
		return checkABExist(string.format("ui/%s", slot0))
	end)
end

slot0_0.getShowPriority = function(slot0)
	return slot0:getConfig("is_show")
end

slot0_0.isCorePage = function(slot0, slot1)
	return slot0:getConfig("page_core") == slot1
end

slot0_0.GetLeftDay = function(slot0)
	return math.ceil((slot0.stopTime - pg.TimeMgr.GetInstance():GetServerTime()) / 86400)
end

slot0_0.left4Day = function(slot0)
	if slot0.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 345600 then
		return true
	end

	return false
end

slot0_0.getAwardInfos = function(slot0)
	return slot0.data1KeyValueList or {}
end

slot0_0.updateData = function(slot0, slot1, slot2)
	if slot0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_LOTTERY then
		if not slot0:getAwardInfos()[slot1] then
			slot0.data1KeyValueList[slot1] = {}
		end

		for slot8, slot9 in ipairs(slot2) do
			if slot0.data1KeyValueList[slot1][slot9] then
				slot0.data1KeyValueList[slot1][slot9] = slot0.data1KeyValueList[slot1][slot9] + 1
			else
				slot0.data1KeyValueList[slot1][slot9] = 1
			end
		end
	end
end

slot0_0.getTaskShip = function(slot0)
	return slot0:getConfig("config_client")[1]
end

slot0_0.getNotificationMsg = function(slot0)
	local slot1
	slot1 = slot0:getConfig("type")
	slot2 = ActivityProxy.ACTIVITY_SHOW_AWARDS

	if slot1 == ActivityConst.ACTIVITY_TYPE_SHOP or slot1 == ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE or slot1 == ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE then
		slot2 = ActivityProxy.ACTIVITY_SHOP_SHOW_AWARDS
	elseif slot1 == ActivityConst.ACTIVITY_TYPE_LOTTERY then
		slot2 = ActivityProxy.ACTIVITY_LOTTERY_SHOW_AWARDS
	elseif slot1 == ActivityConst.ACTIVITY_TYPE_REFLUX then
		slot2 = ActivityProxy.ACTIVITY_SHOW_REFLUX_AWARDS
	elseif slot1 == ActivityConst.ACTIVITY_TYPE_RED_PACKETS or slot1 == ActivityConst.ACTIVITY_TYPE_RED_PACKET_LOTTER then
		slot2 = ActivityProxy.ACTIVITY_SHOW_RED_PACKET_AWARDS
	end

	return slot2
end

slot0_0.getDayIndex = function(slot0)
	slot2 = pg.TimeMgr.GetInstance()

	return slot2:DiffDay(slot0:getStartTime(), slot2:GetServerTime()) + 1
end

slot0_0.getStartTime = function(slot0)
	return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0:getStartTimeTable())
end

slot0_0.getStartTimeTable = function(slot0)
	local slot1, slot3, slot6
	slot1, slot2 = nil

	if slot0:getConfig("time") == "stop" then
		slot3 = getProxy(ActivityRemasterProxy):GetActivaingReamsterData()

		if slot3 then
			slot1 = slot3:GetStartTimeTable(slot0.id)
		end
	else
		slot3, slot4 = parseTimeConfig(slot0:getConfig("time"))

		if slot4 and slot4[1] == "newuser" then
			slot6 = slot4[3] * 86400
			slot2 = slot0.stopTime - slot6
		else
			slot1 = slot3[2]
		end
	end

	if slot1 and slot1 ~= "" then
		return slot1
	end

	slot3 = pg.TimeMgr.GetInstance()
	slot4 = slot3:STimeDescS(slot2 or slot3:GetServerTime(), "*t")

	return {
		{
			slot4.year,
			slot4.month,
			slot4.day
		},
		{
			slot4.hour,
			slot4.min,
			slot4.sec
		}
	}
end

slot0_0.getNDay = function(slot0, slot1)
	slot2 = pg.TimeMgr.GetInstance()

	return slot2:DiffDay(slot1 or slot0:getStartTime(), slot2:GetServerTime()) + 1
end

slot0_0.isVariableTime = function(slot0)
	local slot3
	slot3 = slot0
	slot1, slot2 = parseTimeConfig(slot0.getConfig(slot3, "time"))

	return slot2 and slot2[1] == "newuser"
end

slot0_0.setSpecialData = function(slot0, slot1, slot2)
	slot0.speciaData = slot0.speciaData and slot0.speciaData or {}
	slot0.speciaData[slot1] = slot2
end

slot0_0.getSpecialData = function(slot0, slot1)
	return slot0.speciaData and slot0.speciaData[slot1] and slot0.speciaData[slot1] or nil
end

slot0_0.canPermanentFinish = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("type")

	if slot1 == ActivityConst.ACTIVITY_TYPE_TASK_LIST then
		local slot3_1
		slot2 = slot0:getConfig("config_data")
		slot3_1 = getProxy(TaskProxy)

		return underscore.all(underscore.flatten({
			slot2[#slot2]
		}), function (slot0)
			return slot3_1:getFinishTaskById(slot0) ~= nil
		end)
	elseif slot1 == ActivityConst.ACTIVITY_TYPE_PT_BUFF or slot1 == ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2 then
		slot2 = ActivityPtData.New(slot0)

		return slot2.level >= #slot2.targets
	end

	return false
end

slot0_0.GetShopTime = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = pg.TimeMgr.GetInstance()
	slot2 = slot0:getStartTime()
	slot3 = slot0.stopTime
	slot4 = slot1:STimeDescS(slot3, "*t")

	if slot4.hour == 0 and slot4.min == 0 and slot4.sec == 0 then
		return slot1:STimeDescS(slot2, "%y.%m.%d") .. " - " .. string.format("%s.%s.%s", slot4.year, slot4.month, slot4.day - 1)
	else
		return slot1:STimeDescS(slot2, "%y.%m.%d") .. " - " .. slot1:STimeDescS(slot3, "%y.%m.%d")
	end
end

slot0_0.IsActivityReady = function(slot0)
	return slot0 and not slot0:isEnd() and slot0:readyToAchieve()
end

slot0_0.NeedLoginRedPoint = function(slot0)
	return PlayerPrefs.GetString(slot0:GetLoginRedPointKey(), "") ~= slot0:GetLoginRedPointValue()
end

slot0_0.SetLoginRedPoint = function(slot0)
	PlayerPrefs.SetString(slot0:GetLoginRedPointKey(), slot0:GetLoginRedPointValue())
end

slot0_0.GetLoginRedPointValue = function(slot0)
	return pg.TimeMgr.GetInstance():STimeDescC(pg.TimeMgr.GetInstance():GetServerTime(), "%Y/%m/%d")
end

slot0_0.GetLoginRedPointKey = function(slot0)
	return string.format("%s_%s", slot0:GetPlayerID(), slot0.id)
end

slot0_0.GetPlayerID = function(slot0)
	return getProxy(PlayerProxy):getPlayerId()
end

slot0_0.GetConfigClientSetting = function(slot0, slot1)
	return slot0:getConfig("config_client")[slot1]
end

slot0_0.IsMaintenanceFinish = function(slot0)
	return not slot0:GetConfigClientSetting("no_maintenance")
end

slot0_0.GetPlayerActivyIDKey = function(slot0)
	return "Activity_PlayerPrefs_PlayerId_" .. getProxy(PlayerProxy):getPlayerId() .. "ActivityID_" .. slot0
end

slot0_0.GetConfigClientPTDrop = function(slot0)
	local slot1
	if slot0:isEnd() then
		return nil
	end

	if slot0:GetConfigClientSetting("PT_ACT") then
		slot1 = getProxy(ActivityProxy):getActivityById(slot0:GetConfigClientSetting("PT_ACT"))

		return slot1 and slot1:GetPTDrop() or nil
	elseif slot0:GetConfigClientSetting("PTID") then
		return Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot0:GetConfigClientSetting("PTID")
		})
	elseif slot0:GetConfigClientSetting("ptId") then
		return Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot0:GetConfigClientSetting("ptId")
		})
	end

	return nil
end

slot0_0.GetConfigClientPTActivity = function(slot0)
	local slot1
	if slot0:isEnd() then
		return nil
	end

	if slot0:GetConfigClientSetting("PT_ACT") then
		return getProxy(ActivityProxy):getActivityById(slot0:GetConfigClientSetting("PT_ACT"))
	else
		slot1 = slot0:GetConfigClientPTDrop()

		return slot1 and getProxy(ActivityProxy):GetPTActivityByRes(slot1) or nil
	end
end

slot2_0 = function(slot0)
	local slot2, slot3
	slot2 = string.split(pg.TimeMgr.GetInstance():STimeDescC(slot0.stopTime, "%Y/%m/%d/%H/%M/%S"), "/")
	slot3 = slot0:getStartTimeTable()

	return GetActTimeDesc(false, (slot0:getConfig("config_client").natural_expire or 0) == slot0_0.MAINTAIN, slot3[1][2], slot3[1][3], slot2[2], slot2[3], slot2[4], slot2[5], slot2[6])
end

slot0_0.GetActivityTimeStr = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0

	if slot2:getConfig("time") == "stop" then
		slot3 = getProxy(ActivityRemasterProxy):GetActivaingReamsterData()

		if not slot3 then
			return ""
		end

		return slot3:GetActivityTimeDesc(slot2.id)
	elseif slot1 then
		return ""
	else
		return slot2_0(slot2)
	end
end

return slot0_0
