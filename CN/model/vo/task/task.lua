local slot0_0, slot1_0
slot0_0 = class("Task", import("..BaseVO"))
slot0_0.TYPE_SCENARIO = 1
slot0_0.TYPE_BRANCH = 2
slot0_0.TYPE_ROUTINE = 3
slot0_0.TYPE_WEEKLY = 4
slot0_0.TYPE_HIDDEN = 5
slot0_0.TYPE_ACTIVITY = 6
slot0_0.TYPE_ACTIVITY_ROUTINE = 36
slot0_0.TYPE_ACTIVITY_BRANCH = 26
slot0_0.TYPE_GUILD_WEEKLY = 12
slot0_0.TYPE_NEW_WEEKLY = 13
slot0_0.TYPE_REFLUX = 15
slot0_0.TYPE_ACTIVITY_REPEAT = 16
slot0_0.TYPE_ACTIVITY_WEEKLY = 46
slot0_0.TYPE_COMMANDER_MANUAL = 17
slot0_0.TYPE_REPEATABLE = 20
slot1_0 = {
	"scenario",
	"branch",
	"routine",
	"weekly"
}
slot0_0.TASK_PROGRESS_UPDATE = 0
slot0_0.TASK_PROGRESS_APPEND = 1
slot0_0.MEDAL_TYPE_TROPHY = 1
slot0_0.MEDAL_TYPE_ACT = 2

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot1.id
	slot0.progress = slot1.progress or 0
	slot0.acceptTime = slot1.accept_time
	slot0.submitTime = slot1.submit_time or 0
	slot0._actId = nil
	slot0._autoSubmit = false
end

slot0_0.isClientTrigger = function(slot0)
	return slot0:getConfig("sub_type") > 2000 and slot0:getConfig("sub_type") < 3000
end

slot0_0.bindConfigTable = function(slot0)
	return pg.task_data_template
end

slot0_0.isGuildTask = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE_GUILD_WEEKLY
end

slot0_0.IsRoutineType = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE_ROUTINE
end

slot0_0.IsActRoutineType = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE_ACTIVITY_ROUTINE
end

slot0_0.IsActType = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE_ACTIVITY
end

slot0_0.IsWeeklyType = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE_WEEKLY or slot0:getConfig("type") == slot0_0.TYPE_NEW_WEEKLY
end

slot0_0.IsBackYardInterActionType = function(slot0)
	return slot0:getConfig("sub_type") == 2010
end

slot0_0.IsFlagShipInterActionType = function(slot0)
	return slot0:getConfig("sub_type") == 2011
end

slot0_0.IsGuildAddLivnessType = function(slot0)
	local slot1
	slot1 = slot0:getConfig("type")

	return slot1 == slot0_0.TYPE_ROUTINE or slot1 == slot0_0.TYPE_WEEKLY or slot1 == slot0_0.TYPE_GUILD_WEEKLY or slot1 == slot0_0.TYPE_NEW_WEEKLY
end

slot0_0.IsCommanderManualType = function(slot0)
	return slot0:getConfig("type") == slot0_0.TYPE_COMMANDER_MANUAL
end

slot0_0.isLock = function(slot0)
	return getProxy(PlayerProxy):getRawData().level < slot0:getConfig("level")
end

slot0_0.isFinish = function(slot0)
	local slot1
	slot1 = slot0:getProgress()

	if slot0:getConfig("sub_type") == TASK_SUB_TYPE_REPEATABLE then
		return slot1 >= 1
	end

	return slot0:getConfig("target_num") <= slot1
end

slot0_0.getProgress = function(slot0_1)
	local slot2
	slot2 = slot0_1:getConfig("sub_type")

	return switch(slot2, {
		[TASK_SUB_TYPE_GIVE_ITEM] = function ()
			return getProxy(BagProxy):getItemCountById(tonumber(tonumber(slot0_1:getConfig("target_id"))))
		end,
		[TASK_SUB_TYPE_PT] = function ()
			local slot1
			slot1 = getProxy(ActivityProxy):GetPTActivityByRes(Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = tonumber(slot0_1:getConfig("target_id"))
			}))

			return slot1 and slot1:GetTotalPtCount() or 0
		end,
		[TASK_SUB_TYPE_PT_PLUS] = function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityById(tonumber(slot0_1:getConfig("target_id")))

			return slot0 and slot0:GetTotalPtCount() or 0
		end,
		[TASK_SUB_TYPE_PLAYER_RES] = function ()
			return getProxy(PlayerProxy):getData():getResById(tonumber(slot0_1:getConfig("target_id")))
		end,
		[TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM] = function ()
			return getProxy(ActivityProxy):getVirtualItemNumber(tonumber(slot0_1:getConfig("target_id")))
		end,
		[TASK_SUB_TYPE_BOSS_PT] = function ()
			return getProxy(PlayerProxy):getData():getResById(tonumber(slot0_1:getConfig("target_id")))
		end,
		[TASK_SUB_STROY] = function ()
			local slot1_2
			slot1_2 = 0

			_.each(slot0_1:getConfig("target_id"), function (slot0)
				if pg.NewStoryMgr.GetInstance():GetPlayedFlag(slot0) then
					slot1_2 = slot1_2 + 1
				end
			end)

			return slot1_2
		end,
		[TASK_SUB_TYPE_TECHNOLOGY_POINT] = function ()
			return math.min(getProxy(TechnologyNationProxy):getNationPoint(tonumber(slot0_1:getConfig("target_id"))), slot0_1:getConfig("target_num"))
		end,
		[TASK_SUB_TYPE_VITEM] = function ()
			local slot1, slot3
			slot1 = tonumber(slot0_1:getConfig("target_id_2"))
			slot3 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[tonumber(slot0_1:getConfig("target_id"))].activity_id)

			if slot3 then
				return slot3:getVitemNumber(slot1)
			end
		end,
		[TASK_SUB_TYPE_VITEMS] = function ()
			local slot0_2
			slot0_2 = tonumber(slot0_1:getConfig("target_id"))

			if underscore.all(slot0_1:getConfig("target_id_2"), function (slot0)
				local slot1
				slot1 = Drop.New({
					type = slot0_2,
					id = slot0[1],
					count = slot0[2]
				})

				return slot1.count <= slot1:getOwnedCount()
			end) then
				return 1
			end
		end,
		[TASK_SUB_TYPE_JOIN_GUILD] = function ()
			return getProxy(GuildProxy):getData() and 1 or 0
		end,
		[TASK_SUB_TYPE_COLLAB_BOSS_RUSH_DEFEAT] = function ()
			local slot0, slot1
			slot0 = tonumber(slot0_1:getConfig("target_id"))
			slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB)

			if not slot1 then
				return 0
			end

			for slot6, slot7 in pairs(slot1:GetCollabSeriesDataList()) do
				if slot7:GetCollabBossID() == slot0 then
					return slot7:GetBossTimeStamp() ~= 0 and 1 or 0
				end
			end

			return 0
		end,
		[TASK_SUB_TYPE_REPEATABLE] = function ()
			return slot0_1.progress >= 1 and 1 or 0
		end,
		[TASK_SUB_TYPE_COMPLETE_ALL_DAILY_TASKS] = function ()
			return underscore.any(getProxy(TaskProxy):getTasks(), function (slot0)
				return slot0:IsRoutineType() and slot0:getConfig("sub_type") ~= TASK_SUB_TYPE_COMPLETE_ALL_DAILY_TASKS
			end) and 0 or 1
		end
	}, function ()
		return slot0_1.progress
	end) or 0
end

slot0_0.getTargetNumber = function(slot0)
	return slot0:getConfig("target_num")
end

slot0_0.isReceive = function(slot0)
	return slot0.submitTime > 0
end

slot0_0.isCircle = function(slot0)
	if slot0:isActivityTask() then
		if slot0:getConfig("type") == 16 and slot0:getConfig("sub_type") == 1006 then
			return true
		elseif slot0:getConfig("type") == 16 and slot0:getConfig("sub_type") == 20 then
			return true
		elseif slot0:getConfig("type") == 16 and slot0:getConfig("sub_type") == 1007 then
			return true
		elseif slot0:getConfig("type") == 16 and slot0:getConfig("sub_type") == 122 then
			return true
		end
	end

	return false
end

slot0_0.isDaily = function(slot0)
	return slot0:getConfig("sub_type") == 415 or slot0:getConfig("sub_type") == 412
end

slot0_0.getTaskStatus = function(slot0)
	if slot0:isLock() then
		return -1
	end

	if slot0:isReceive() then
		return 2
	end

	if slot0:isFinish() then
		return 1
	end

	return 0
end

slot0_0.onAdded = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = function()
		local slot0, slot3
		if slot0_1:getConfig("sub_type") == 29 then
			if _.any(getProxy(SkirmishProxy):getRawData(), function (slot0)
				return slot0:getConfig("task_id") == slot0_1.id
			end) then
				return
			end

			pg.m02:sendNotification(GAME.TASK_GO, {
				taskVO = slot0_1
			})
		elseif slot0_1:getConfig("added_tip") > 0 then
			slot0 = nil

			if getProxy(ContextProxy):getCurrentContext().mediator.__cname ~= TaskMediator.__cname then
				slot0 = function()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.TASK, {
						page = slot1_0[slot0_1:GetRealType()]
					})
				end
			end

			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				noText = "text_iknow",
				yesText = "text_forward",
				content = i18n("tip_add_task", slot0_1:getConfig("name")),
				onYes = slot0
			})
		end

		if slot0_1:IsCommanderManualType() then
			getProxy(CommanderManualProxy):AddPageTaskDone(slot0_1)
		end
	end

	slot2 = function()
		if not table.contains({
			"LevelScene",
			"BattleScene",
			"EventListScene",
			"MilitaryExerciseScene",
			"DailyLevelScene"
		}, getProxy(ContextProxy):getCurrentContext().viewComponent.__cname) then
			return true
		end

		return false
	end

	slot3 = slot0_1:getConfig("story_id")

	if slot3 and slot3 ~= "" and slot2() then
		pg.NewStoryMgr.GetInstance():Play(slot3, slot1, true, true)
	else
		slot1()
	end
end

slot0_0.updateProgress = function(slot0, slot1)
	slot0.progress = slot1
end

slot0_0.isSelectable = function(slot0)
	local slot1
	slot1 = slot0:getConfig("award_choice")

	return slot1 ~= nil and type(slot1) == "table" and #slot1 > 0
end

slot0_0.judgeOverflow = function(slot0, slot1, slot2, slot3)
	return slot0_0.StaticJudgeOverflow(slot1, slot2, slot3, slot0:getTaskStatus() == 1, slot0:ShowOnTaskScene(), slot0:getConfig("award_display"))
end

slot0_0.StaticJudgeOverflow = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot19, slot29, slot30
	if slot3 and slot4 then
		slot6 = getProxy(PlayerProxy):getData()
		slot7 = pg.gameset.urpt_chapter_max.description[1]
		slot8 = slot0 or slot6.gold
		slot9 = slot1 or slot6.oil
		slot10 = slot2 or not LOCK_UR_SHIP and getProxy(BagProxy):GetLimitCntById(slot7) or 0
		slot11 = pg.gameset.max_gold.key_value
		slot12 = pg.gameset.max_oil.key_value
		slot13 = not LOCK_UR_SHIP and pg.gameset.urpt_chapter_max.description[2] or 0
		slot14 = false
		slot15 = false
		slot16 = false
		slot17 = false
		slot18 = false
		slot19 = {}

		for slot24, slot25 in ipairs(slot5) do
			slot26, slot27, slot28 = unpack(slot25)

			if slot26 == DROP_TYPE_RESOURCE then
				if slot27 == PlayerConst.ResGold then
					slot29 = slot8 + slot28 - slot11

					if slot29 > 0 then
						slot14 = true

						table.insert(slot19, {
							type = DROP_TYPE_RESOURCE,
							id = PlayerConst.ResGold,
							count = setColorStr(slot29, COLOR_RED)
						})
					end
				elseif slot27 == PlayerConst.ResOil then
					slot29 = slot9 + slot28 - slot12

					if slot29 > 0 then
						slot15 = true

						table.insert(slot19, {
							type = DROP_TYPE_RESOURCE,
							id = PlayerConst.ResOil,
							count = setColorStr(slot29, COLOR_RED)
						})
					end
				end
			elseif not LOCK_UR_SHIP and slot26 == DROP_TYPE_VITEM then
				if Item.getConfigData(slot27).virtual_type == 20 then
					slot30 = slot10 + slot28 - slot13

					if slot30 > 0 then
						slot16 = true

						table.insert(slot19, {
							type = DROP_TYPE_VITEM,
							id = slot7,
							count = setColorStr(slot30, COLOR_RED)
						})
					end
				end
			elseif slot26 == DROP_TYPE_ITEM and Item.getConfigData(slot27).type == Item.EXP_BOOK_TYPE then
				slot29 = getProxy(BagProxy):getItemCountById(slot27) + slot28
				slot30 = Item.getConfigData(slot27).max_num

				if slot30 < slot29 then
					slot17 = true

					table.insert(slot19, {
						type = DROP_TYPE_ITEM,
						id = slot27,
						count = setColorStr(math.min(slot28, slot29 - slot30), COLOR_RED)
					})
				end
			end
		end

		return slot14 or slot15 or slot16 or slot17, slot19
	end
end

slot0_0.IsUrTask = function(slot0)
	if not LOCK_UR_SHIP then
		local slot2_1
		slot2_1 = pg.gameset.urpt_chapter_max.description[1]

		return _.any(slot0:getConfig("award_display"), function (slot0)
			return slot0[1] == DROP_TYPE_ITEM and slot0[2] == slot2_1
		end)
	else
		return false
	end
end

slot0_0.GetRealType = function(slot0)
	local slot1
	slot1 = slot0:getConfig("priority_type")

	if slot1 == 0 then
		slot1 = slot0:getConfig("type")
	end

	return slot1
end

slot0_0.IsOverflowShipExpItem = function(slot0)
	local slot9
	slot1 = function(slot0, slot1)
		return Item.getConfigData(slot0).max_num < getProxy(BagProxy):getItemCountById(slot0) + slot1
	end

	for slot6, slot7 in ipairs(slot0:getConfig("award_display")) do
		slot9 = slot7[2]
		slot10 = slot7[3]

		if slot7[1] == DROP_TYPE_ITEM and Item.getConfigData(slot9).type == Item.EXP_BOOK_TYPE and slot1(slot9, slot10) then
			return true
		end
	end

	return false
end

slot0_0.ShowOnTaskScene = function(slot0)
	local slot2
	slot1 = slot0:getConfig("visibility") == 1

	if slot0.id == 17268 then
		slot1 = false
		slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.BUILDING_NEWYEAR_2022)

		if slot2 and not slot2:isEnd() then
			slot1 = (slot2.data1KeyValueList[2][17] or 1) >= 4 and (slot2.data1KeyValueList[2][18] or 1) >= 4
		end
	end

	return slot1
end

slot0_0.setTaskFinish = function(slot0)
	slot0.submitTime = 1

	slot0:updateProgress(slot0:getConfig("target_num"))
end

slot0_0.isAvatarTask = function(slot0)
	return false
end

slot0_0.getActId = function(slot0)
	return slot0._actId
end

slot0_0.setActId = function(slot0, slot1)
	slot0._actId = slot1
end

slot0_0.isActivityTask = function(slot0)
	return slot0._actId and slot0._actId > 0
end

slot0_0.setAutoSubmit = function(slot0, slot1)
	slot0._autoSubmit = slot1
end

slot0_0.getAutoSubmit = function(slot0)
	return slot0._autoSubmit
end

slot0_0.getGiveDrops = function(slot0)
	local slot1
	slot1 = {}

	if slot0:getConfig("sub_type") == TASK_SUB_TYPE_VITEMS then
		slot2 = tonumber(slot0:getConfig("target_id"))
		slot6 = "target_id_2"

		for slot6, slot7 in ipairs(slot0:getConfig(slot6)) do
			table.insert(slot1, Drop.New({
				type = slot2,
				id = slot7[1],
				count = slot7[2]
			}))
		end
	end

	return slot1
end

slot0_0.OwnSpAward = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot1 = function(slot0)
		return getProxy(DormProxy):getData():GetOwnFurnitureCount(slot0) > 0
	end

	slot2 = function(slot0)
		local slot1, slot2
		slot1 = getProxy(CollectionProxy)
		slot2 = slot1
		slot1 = slot1.GetTrophyById(slot2, slot0)

		return slot1 and (slot1:canClaimed() or slot1:isClaimed())
	end

	slot3 = function(slot0)
		return getProxy(PlayerProxy):getRawData():getActivityMedalExist(slot0)
	end

	slot4 = {
		type = slot0[1],
		id = slot0[2],
		count = slot0[3]
	}

	if slot4.type == DROP_TYPE_FURNITURE then
		return slot1(slot4.id)
	elseif slot4.type == DROP_TYPE_VITEM then
		slot5 = pg.item_virtual_data_statistics[slot4.id].album_config

		if type(slot5) == "table" then
			slot6 = slot5[1]
			slot7 = slot5[2]

			if slot6 == slot0_0.MEDAL_TYPE_TROPHY then
				return slot2(slot7)
			elseif slot6 == slot0_0.MEDAL_TYPE_ACT then
				return slot3(slot7)
			end
		end
	end

	return false
end

slot0_0.HasActMedalAward = function(slot0)
	local slot1_1
	slot1_1 = function(slot0)
		local slot3
		if slot0[1] == DROP_TYPE_VITEM then
			slot3 = pg.item_virtual_data_statistics[slot0[2]].album_config

			return type(slot3) == "table" and slot3[1] == slot0_0.MEDAL_TYPE_ACT
		end

		return false
	end

	return _.any(slot0:getConfig("award_display"), function (slot0)
		return slot1_1(slot0)
	end)
end

return slot0_0
