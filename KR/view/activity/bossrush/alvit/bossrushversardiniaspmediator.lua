local slot0_0
slot0_0 = class("BossRushVerSardiniaSPMediator", import("view.base.ContextMediator"))
slot0_0.ON_FLEET_SELECT = "BossRushVerSardiniaSPMediator.ON_FLEET_SELECT"
slot0_0.ON_EXTRA_RANK = "BossRushVerSardiniaSPMediator.ON_EXTRA_RANK"
slot0_0.ON_TASK_SUBMIT = "BossRushVerSardiniaSPMediator.ON_TASK_SUBMIT"
slot0_0.ON_PERFORM_COMBAT = "BossRushVerSardiniaSPMediator.ON_PERFORM_COMBAT"
slot0_0.ON_ACTIVITY_UNLOCKSTOIRY = "BossRushVerSardiniaSPMediator.ON_ACTIVITY_UNLOCKSTOIRY"
slot0_0.GO_SUBLAYER = "BossRushVerSardiniaSPMediator.GO_SUBLAYER"
slot0_0.GO_SCENE = "BossRushVerSardiniaSPMediator.GO_SCENE"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot7
	slot0_1:bind(slot0_0.ON_ACTIVITY_UNLOCKSTOIRY, function (slot0, slot1, slot2)
		pg.m02:sendNotification(GAME.ACTIVITY_UNLOCKSTORY, {
			cmd = 1,
			activity_id = slot1,
			arg1 = slot2
		})
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.ON_FLEET_SELECT, function (slot0, slot1)
		local slot2
		slot2 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

		if slot2 and slot2 ~= ChapterAutoProxy.TYPE.WORLD then
			slot0_1.viewComponent:CheckChapterAutoOccupied(slot2)

			return
		end

		BossRushVerZenkerPassedLayer.seriesId = slot1.configId

		slot0_1:addSubLayers(Context.New({
			mediator = BossRushFleetSelectMediator,
			viewComponent = BossRushSardiniaFleetSelectView,
			data = {
				seriesData = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_EXTRA_RANK, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BILLBOARD, {
			page = PowerRank.TYPE_BOSSRUSH
		})
	end)
	slot0_1:bind(slot0_0.ON_PERFORM_COMBAT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_PERFORM,
			stageId = slot1,
			exitCallback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)

	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivityById(slot0_1.contextData.activityID)
	slot3 = slot0_1.viewComponent

	slot3:SetActivity(slot2)

	slot3 = slot2:GetConfigClientSetting("activity_ids")
	slot0_1.contextData.activityStoryID = slot3.story
	slot5 = slot0_1.viewComponent

	slot5:SetStoryActivity(slot1:getActivityById(slot0_1.contextData.activityStoryID))

	slot0_1.contextData.activityPTID = slot3.pt
	slot6 = slot0_1.viewComponent

	slot6:SetPtActivity(slot1:getActivityById(slot0_1.contextData.activityPTID))

	slot0_1.contextData.activityTaskID = slot3.tasks
	slot7 = slot0_1.viewComponent

	slot7:SetTasksActivity(slot1:getActivityById(slot0_1.contextData.activityTaskID))

	slot7 = slot0_1.viewComponent

	slot7:addbubbleMsgBox(function (slot0)
		if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossRushTotalRewardPanelMediator) then
			return
		end

		slot0()
	end)

	slot7 = slot0_1.viewComponent

	slot7:addbubbleMsgBox(function (slot0)
		pg.GuildMsgBoxMgr.GetInstance():NotificationForBattle(slot0)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ACTIVITY_STORYUNLOCKED_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_AWARD_DOWN,
		GAME.BEGIN_STAGE_DONE,
		BossRushTotalRewardPanelMediator.ON_WILL_EXIT,
		GAME.START_CHAPTER_AUTO_DONE,
		GAME.END_CHAPTER_AUTO_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == GAME.ACTIVITY_STORYUNLOCKED_DONE then
		slot0_1.viewComponent:UpdataStoryState(slot3_1.storyId)
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		if not getProxy(ContextProxy):getContextByMediator(BossRushPreCombatMediator) then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3_1)
		end
	else
		if slot2 == ActivityProxy.ACTIVITY_UPDATED then
			local slot5_1
			slot5_1 = slot3_1

			switch(slot5_1.id, {
				[slot0_1.contextData.activityID] = function ()
					slot0_1.viewComponent:SetActivity(slot5_1)
					slot0_1.viewComponent:UpdateView()
				end,
				[slot0_1.contextData.activityPTID] = function ()
					slot0_1.viewComponent:SetPtActivity(slot5_1)
					slot0_1.viewComponent:UpdateView()
				end,
				[slot0_1.contextData.activityStoryID] = function ()
					slot0_1.viewComponent:SetStoryActivity(slot5_1)
				end
			})

			return
		end

		if slot2 == GAME.SUBMIT_TASK_AWARD_DOWN then
			slot5 = {}

			if #slot3_1.awards > 0 then
				table.insert(slot5, function (slot0)
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, slot0)
				end)
			end

			seriesAsync(slot5, function ()
				slot0_1.viewComponent:UpdateView()
			end)
		elseif slot2 == BossRushTotalRewardPanelMediator.ON_WILL_EXIT then
			slot0_1.contextData.showFlash = true

			slot0_1.viewComponent:resumeBubble()
			slot0_1.viewComponent:UpdateView()
		elseif slot2 == GAME.START_CHAPTER_AUTO_DONE then
			slot0_1.viewComponent:OnStartChapterAuto(slot3_1)
		elseif slot2 == GAME.END_CHAPTER_AUTO_DONE then
			slot0_1.viewComponent:OnEndChapterAuto(slot3_1)
			slot0_1:addSubLayers(Context.New({
				viewComponent = ChapterAutoTotalRewardLayer,
				mediator = ChapterAutoTotalRewardMediator,
				data = {
					rewards = slot3_1.awards,
					totalTimes = slot3_1.allCnt,
					finishTimes = slot3_1.finishCnt,
					proficiency = slot3_1.proficiency
				}
			}), true)
		end
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
