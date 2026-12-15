local slot0_0
slot0_0 = class("CommissionInfoMediator", import("...base.ContextMediator"))
slot0_0.FINISH_EVENT = "CommissionInfoMediator.FINISH_EVENT"
slot0_0.FINISH_CLASS = "CommissionInfoMediator.FINISH_CLASS"
slot0_0.GET_OIL_RES = "CommissionInfoMediator.GET_OIL_RES"
slot0_0.GET_GOLD_RES = "CommissionInfoMediator.GET_GOLD_RES"
slot0_0.ON_ACTIVE_EVENT = "CommissionInfoMediator.ON_ACTIVE_EVENT"
slot0_0.ON_ACTIVE_CLASS = "CommissionInfoMediator.ON_ACTIVE_CLASS"
slot0_0.ON_ACTIVE_TECH = "CommissionInfoMediator.ON_ACTIVE_TECH"
slot0_0.ON_TECH_FINISHED = "CommissionInfoMediator.ON_TECH_FINISHED"
slot0_0.ON_TECH_QUEUE_FINISH = "CommissionInfoMediator.ON_TECH_QUEUE_FINISH"
slot0_0.ON_INS = "CommissionInfoMediator.ON_INS"
slot0_0.ON_UR_ACTIVITY = "CommissionInfoMediator:ON_UR_ACTIVITY"
slot0_0.ON_CRUSING = "CommissionInfoMediator.ON_CRUSING"
slot0_0.GET_CLASS_RES = "CommissionInfoMediator:GET_CLASS_RES"
slot0_0.FINISH_CLASS_ALL = "CommissionInfoMediator:FINISH_CLASS_ALL"
slot0_0.GO_META_BOSS = "CommissionInfoMediator:GO_META_BOSS"
slot0_0.GO_BATTLE = "CommissionInfoMediator.GO_BATTLE"
slot0_0.ON_END_CHAPTER_AUTO = "CommissionInfoMediator.ON_END_CHAPTER_AUTO"
slot0_0.GO_WORLD = "CommissionInfoMediator.GO_WORLD"
slot0_0.GO_ACT_BOSS = "CommissionInfoMediator.GO_ACT_BOSS"

slot0_0.register = function(slot0_1)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
	slot0_1:bind(slot0_0.GO_ACT_BOSS, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACT_BOSS_BATTLE)
	end)
	slot0_1:bind(slot0_0.GO_WORLD, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.WORLD)
	end)
	slot0_1:bind(LevelMediator2.GET_CHAPTER_DROP_SHIP_LIST, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GET_CHAPTER_DROP_SHIP_LIST, {
			chapterId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_END_CHAPTER_AUTO, function (slot0)
		slot0_1:sendNotification(GAME.END_CHAPTER_AUTO, {
			num = getProxy(ChapterAutoProxy):GetFinishedCnt()
		})
	end)
	slot0_1:bind(slot0_0.GO_BATTLE, function (slot0)
		local slot1, slot6, slot7
		slot1 = getProxy(ChapterProxy):getActiveChapter()
		slot6 = {}
		slot7 = slot1 and slot1.id
		slot6.chapterId = slot7
		slot6.mapIdx = slot1 and slot1:getConfig("map")

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, slot6)
	end)
	slot0_1:bind(slot0_0.GO_META_BOSS, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.WORLDBOSS)
	end)
	slot0_1:bind(slot0_0.ON_UR_ACTIVITY, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.UR_ITEM_ACT_ID
		})
	end)
	slot0_1:bind(slot0_0.ON_CRUSING, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
	end)
	slot0_1:bind(slot0_0.GET_CLASS_RES, function (slot0)
		slot0_1:sendNotification(GAME.HARVEST_CLASS_RES)
	end)
	slot0_1:bind(slot0_0.ON_TECH_QUEUE_FINISH, function (slot0)
		slot0_1:sendNotification(GAME.FINISH_QUEUE_TECHNOLOGY)
	end)
	slot0_1:bind(slot0_0.ON_TECH_FINISHED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FINISH_TECHNOLOGY, {
			id = slot1.id,
			pool_id = slot1.pool_id
		})
	end)
	slot0_1:bind(slot0_0.FINISH_EVENT, function (slot0, slot1, slot2, slot3_2)
		slot0_1.contextData.oneStepFinishEventCount = slot2
		slot0_1.contextData.inFinished = true

		slot0_1:sendNotification(GAME.EVENT_FINISH, {
			id = slot1.id,
			callback = function ()
				slot0_1.contextData.inFinished = nil
			end,
			onConfirm = function ()
				if slot3_2 then
					slot3_2()
				end

				if slot0_1.contextData.oneStepFinishEventCount then
					slot0_1.contextData.oneStepFinishEventCount = slot0_1.contextData.oneStepFinishEventCount - 1

					if slot0_1.contextData.oneStepFinishEventCount <= 0 then
						MainMetaSkillSequence.New():Execute()
					end
				else
					MainMetaSkillSequence.New():Execute()
				end
			end
		})
	end)
	slot0_1:bind(slot0_0.FINISH_CLASS, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.CANCEL_LEARN_TACTICS, {
			shipId = slot1,
			type = slot2,
			onConfirm = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_ACTIVE_EVENT, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
	end)
	slot0_1:bind(slot0_0.ON_ACTIVE_CLASS, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.NAVALTACTICS)
	end)
	slot0_1:bind(slot0_0.ON_ACTIVE_TECH, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.TECHNOLOGY)
	end)
	slot0_1:bind(slot0_0.GET_OIL_RES, function (slot0)
		slot0_1:sendNotification(GAME.HARVEST_RES, PlayerConst.ResOil)
	end)
	slot0_1:bind(slot0_0.GET_GOLD_RES, function (slot0)
		slot0_1:sendNotification(GAME.HARVEST_RES, PlayerConst.ResGold)
	end)
	slot0_1:bind(slot0_0.ON_INS, function (slot0)
		slot0_1:sendNotification(GAME.ON_OPEN_INS_LAYER)
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
	end)
	slot0_1:bind(slot0_0.FINISH_CLASS_ALL, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.NAVALTACTICS)
	end)
	slot0_1:Notify()
	getProxy(EventProxy):FlushIfDirty()
end

slot0_0.Notify = function(slot0)
	slot0.viewComponent:NotifyIns()
	slot0.viewComponent:UpdateLinkPanel()
end

slot0_0.continueClass = function(slot0, slot1, slot2, slot3)
	slot5 = getProxy(BayProxy):getShipById(slot1)

	if table.getCount(getProxy(BagProxy):getItemsByType(Item.LESSON_TYPE) or {}) <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_no_lesson"))

		return
	end

	slot0:sendNotification(GAME.GO_SCENE, SCENE.NAVALTACTICS, {
		shipToLesson = {
			shipId = slot1,
			skillIndex = slot5:getSkillIndex(slot2),
			index = slot3
		}
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.HARVEST_RES_DONE,
		GAME.EVENT_LIST_UPDATE,
		GAME.EVENT_FINISH_UPDATE,
		GAME.EVENT_SHOW_AWARDS,
		GAME.CANCEL_LEARN_TACTICS_DONE,
		GAME.FINISH_TECHNOLOGY_DONE,
		GAME.FINISH_QUEUE_TECHNOLOGY_DONE,
		GAME.START_CHAPTER_AUTO_DONE,
		GAME.END_CHAPTER_AUTO_DONE,
		GAME.ZERO_HOUR_OP_DONE,
		GAME.ON_RECONNECTION
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot7, slot9, slot11, slot3_1, slot4_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:OnPlayerUpdate(slot3_1)
	elseif slot2 == GAME.HARVEST_RES_DONE then
		slot4_1 = nil

		if slot3_1.type == 2 then
			slot4_1 = i18n("word_oil")
		elseif slot3_1.type == 1 then
			slot4_1 = i18n("word_gold")
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("commission_get_award", slot4_1, slot3_1.outPut))
	elseif slot2 == GAME.EVENT_LIST_UPDATE or slot2 == GAME.EVENT_FINISH_UPDATE then
		slot4_1 = getProxy(EventProxy)

		slot0_1.viewComponent:OnUpdateEventInfo()
	elseif slot2 == GAME.ON_RECONNECTION then
		getProxy(EventProxy):FlushIfDirty()
	else
		if slot2 == GAME.EVENT_SHOW_AWARDS then
			slot4_1 = nil
			slot4_1 = coroutine.wrap(function ()
				local slot0
				if #slot3_1.oldShips > 0 then
					slot0_1.viewComponent:emit(BaseUI.ON_SHIP_EXP, {
						title = pg.collection_template[slot3_1.eventId].title,
						oldShips = slot3_1.oldShips,
						newShips = slot3_1.newShips,
						isCri = slot3_1.isCri
					}, slot4_1)
					coroutine.yield()
				end

				slot0 = slot0_1.viewComponent

				slot0:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
					if slot3_1.onConfirm then
						slot3_1.onConfirm()
					end
				end)
			end)

			slot4_1()

			return
		end

		if slot2 == GAME.CANCEL_LEARN_TACTICS_DONE then
			local slot8_1
			slot0_1.viewComponent:OnUpdateClass()

			slot4 = slot3_1.totalExp
			slot5 = slot3_1.oldSkill
			slot6 = slot3_1.newSkill
			slot7 = getProxy(BayProxy):getShipById(slot3_1.shipId)
			slot8_1 = slot6.id
			slot9 = nil
			slot9 = slot5.level < slot6.level and i18n("tactics_end_to_learn", slot7:getName(), getSkillName(slot8_1), slot4) .. i18n("tactics_skill_level_up", slot5.level, slot6.level) or i18n("tactics_end_to_learn", slot7:getName(), getSkillName(slot8_1), slot4)

			if pg.skill_data_template[slot8_1].max_level <= slot6.level then
				slot0_1:HandleClassMaxLevel(slot7, slot3_1, slot8_1, slot4)
			else
				local slot9_1
				slot9_1 = slot9 .. i18n("tactics_continue_to_learn")
				slot11 = pg.MsgboxMgr.GetInstance()

				slot11:ShowMsgBox({
					modal = true,
					hideNo = false,
					hideClose = true,
					content = slot9_1,
					onYes = function ()
						slot0_1.openMsgBox = false

						slot0_1:continueClass(slot3_1.shipId, slot8_1, slot3_1.id)
					end,
					onNo = function ()
						slot0_1.openMsgBox = false
					end
				})
			end
		elseif slot2 == GAME.FINISH_TECHNOLOGY_DONE then
			slot0_1.viewComponent:OnUpdateTechnology()

			if #slot3_1.items > 0 then
				slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
					animation = true,
					items = slot3_1.items
				})
			end
		elseif slot2 == GAME.FINISH_QUEUE_TECHNOLOGY_DONE then
			slot0_1.viewComponent:OnUpdateTechnology()

			slot4 = {}

			for slot8, slot9_1 in ipairs(slot3_1.dropInfos) do
				if #slot9_1 > 0 then
					table.insert(slot4, function (slot0)
						slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
							animation = true,
							items = slot9_1,
							removeFunc = slot0
						})
					end)
				end
			end

			seriesAsync(slot4, function ()
				local slot0
				slot0 = getProxy(TechnologyProxy):getActivateTechnology()

				if slot0 and slot0:isCompleted() then
					slot0_1:sendNotification(GAME.FINISH_TECHNOLOGY, {
						id = slot0.id,
						pool_id = slot0.poolId
					})
				end
			end)
		elseif slot2 == GAME.END_CHAPTER_AUTO_DONE then
			slot0_1:HandleChapterAutoDone(slot3_1)
		elseif slot2 == START_CHAPTER_AUTO_DONE then
			slot0_1.viewComponent:OnUpdateChapterAuto()
		elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
			slot0_1.viewComponent:OnUpdateChapterAuto()
		end
	end
end

slot0_0.HandleClassMaxLevel = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot5, slot8
	slot5 = i18n("tactics_end_to_learn", slot1_1:getName(), getSkillName(slot3), slot4)

	if _.all(slot1_1:getSkillList(), function (slot0)
		return ShipSkill.New(slot1_1.skills[slot0]):IsMaxLevel()
	end) then
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			modal = true,
			hideClose = true,
			content = slot5 .. i18n("tactics_continue_to_learn_other_ship_skill"),
			onYes = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.NAVALTACTICS)
			end
		})
	else
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			modal = true,
			hideClose = true,
			content = slot5 .. i18n("tactics_continue_to_learn_other_skill"),
			onYes = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.NAVALTACTICS, {
					shipToLesson = {
						shipId = slot2_1.shipId,
						index = slot2_1.id
					}
				})
			end
		})
	end
end

slot0_0.HandleChapterAutoDone = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = function()
		slot0_1:addSubLayers(Context.New({
			viewComponent = ChapterAutoTotalRewardLayer,
			mediator = ChapterAutoTotalRewardMediator,
			data = {
				rewards = slot1_1.awards,
				totalTimes = slot1_1.allCnt,
				finishTimes = slot1_1.finishCnt,
				proficiency = slot1_1.proficiency,
				onClose = function ()
					slot0_1.viewComponent:OnUpdateChapterAuto()
				end
			}
		}), true)
	end

	switch(slot1_1.type, {
		[ChapterAutoProxy.TYPE.SLG] = function ()
			slot2_1()
		end,
		[ChapterAutoProxy.TYPE.WORLD] = function ()
			local slot0, slot1, slot2, slot3, slot8, slot10
			slot0 = nowWorld()
			slot1 = slot0:GetAtlas()
			slot2 = {}

			for slot6, slot7 in ipairs(slot1_1.mapList) do
				slot8 = slot0.pressingAwardDic[slot7]

				if slot8.flag then
					slot0:FlagMapPressingAward(slot7)
					slot1:MarkMapTransport(slot7)

					slot10 = pg.world_event_complete[slot8.id].event_reward_slgbuff

					if #slot10 > 0 then
						slot2[slot10[1]] = defaultValue(slot2[slot10[1]], 0) + slot10[2]
					end
				end
			end

			slot3 = {}

			for slot7, slot8 in pairs(slot2) do
				table.insert(slot3, {
					id = slot7,
					floor = slot8,
					before = slot0:GetGlobalBuff(slot7):GetFloor()
				})
				slot0:AddGlobalBuff(slot7, slot8)
			end

			slot0_1:addSubLayers(Context.New({
				viewComponent = WorldChapterAutoRewardLayer,
				mediator = WorldChapterAutoRewardMediator,
				data = {
					awards = slot1_1.awards,
					buffInfos = slot3,
					proficiency = slot1_1.proficiency,
					onClose = function ()
						slot0_1.viewComponent:OnUpdateChapterAuto()
					end
				}
			}), true)
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			slot2_1()
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			slot2_1()
		end
	}, function ()
		assert(false, "Unknown commission type: " .. slot1_1.type)
	end)
end

return slot0_0
