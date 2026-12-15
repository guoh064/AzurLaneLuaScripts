local slot0_0
slot0_0 = class("BossRushVerZenkerMediator", import("view.base.ContextMediator"))
slot0_0.ON_FLEET_SELECT = "BossRushVerZenkerMediator.ON_FLEET_SELECT"
slot0_0.ON_EXTRA_RANK = "BossRushVerZenkerMediator.ON_EXTRA_RANK"
slot0_0.ON_TASK_SUBMIT = "BossRushVerZenkerMediator.ON_TASK_SUBMIT"
slot0_0.ON_PERFORM_COMBAT = "BossRushVerZenkerMediator.ON_PERFORM_COMBAT"
slot0_0.GO_SUBLAYER = "BossRushVerZenkerMediator.GO_SUBLAYER"
slot0_0.GO_SCENE = "BossRushVerZenkerMediator.GO_SCENE"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot4, slot5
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
			viewComponent = BossRushVerZenkerFleetSelectView,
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
	slot2 = slot0_1.contextData.activityID

	assert(slot2, "activityID is required by BossRushVerZenkerMediator")

	slot4 = slot0_1.viewComponent

	slot4:SetActivity(slot1:getActivityById(slot2))

	slot5 = slot0_1.viewComponent

	slot5:SetPtActivity(slot1:getActivityById(ActivityConst.ZENGKEHAIJUNSHANGJIANG_PT_ACT_ID))

	slot5 = slot0_1.viewComponent

	slot5:addbubbleMsgBox(function (slot0)
		if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossRushTotalRewardPanelMediator) then
			return
		end

		slot0()
	end)

	slot5 = slot0_1.viewComponent

	slot5:addbubbleMsgBox(function (slot0)
		pg.GuildMsgBoxMgr.GetInstance():NotificationForBattle(slot0)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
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

	if slot2 == nil then
		-- Nothing
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		if not getProxy(ContextProxy):getContextByMediator(BossRushPreCombatMediator) then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3_1)
		end
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot5 = slot3_1

		if slot5 then
			if slot5.id == slot0_1.contextData.activityID then
				slot0_1.viewComponent:SetActivity(slot5)
				slot0_1.viewComponent:UpdateView()
			elseif slot5.id == ActivityConst.ZENGKEHAIJUNSHANGJIANG_PT_ACT_ID then
				slot0_1.viewComponent:SetPtActivity(slot5)
				slot0_1.viewComponent:UpdateView()
			end
		end
	elseif slot2 == GAME.SUBMIT_TASK_AWARD_DOWN then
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

slot0_0.remove = function(slot0)
end

return slot0_0
