local slot0_0
slot0_0 = class("BossRushKurskMediator", import("view.base.ContextMediator"))
slot0_0.ON_FLEET_SELECT = "BossRushKurskMediator:ON_FLEET_SELECT"
slot0_0.ON_EXTRA_RANK = "BossRushKurskMediator:ON_EXTRA_RANK"
slot0_0.GO_ACT_SHOP = "BossRushKurskMediator:GO_ACT_SHOP"
slot0_0.ON_TASK_SUBMIT = "BossRushKurskMediator:ON_TASK_SUBMIT"
slot0_0.ON_PERFORM_COMBAT = "BossRushKurskMediator:ON_PERFORM_COMBAT"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot0_1:bind(slot0_0.ON_FLEET_SELECT, function (slot0, slot1)
		local slot2
		slot2 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

		if slot2 and slot2 ~= ChapterAutoProxy.TYPE.WORLD then
			slot0_1.viewComponent:CheckChapterAutoOccupied(slot2)

			return
		end

		slot0_1:addSubLayers(Context.New({
			mediator = BossRushFleetSelectMediator,
			viewComponent = BossRushFleetSelectView,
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
	slot0_1:bind(slot0_0.GO_ACT_SHOP, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = PtAwardMediator,
			viewComponent = PtAwardLayer,
			data = {
				ptData = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)

	slot1 = slot0_1.contextData.activityID

	assert(slot1, "activityID is required by BossRushVerZenkerMediator")

	slot2 = getProxy(ActivityProxy)
	slot2 = slot2:getActivityById(slot1)
	slot3 = slot0_1.viewComponent

	slot3:SetActivity(slot2)

	slot4 = slot0_1.viewComponent

	slot4:SetPtActivity(slot2:GetConfigClientPTActivity())

	slot4 = slot0_1.viewComponent

	slot4:addbubbleMsgBox(function (slot0)
		if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossRushTotalRewardPanelMediator) then
			return
		end

		slot0()
	end)

	slot4 = slot0_1.viewComponent

	slot4:addbubbleMsgBox(function (slot0)
		pg.GuildMsgBoxMgr.GetInstance():NotificationForBattle(slot0)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.BEGIN_STAGE_DONE,
		BossRushTotalRewardPanelMediator.ON_WILL_EXIT,
		GAME.START_CHAPTER_AUTO_DONE,
		GAME.END_CHAPTER_AUTO_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4_1 = slot1:getType()

	if slot2 == nil then
		-- Nothing
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		if not getProxy(ContextProxy):getContextByMediator(BossRushPreCombatMediator) then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
		end
	elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
		slot5 = slot3

		if slot5 then
			if slot5.id == slot0_1.viewComponent.activity.id then
				slot0_1.viewComponent:SetActivity(slot5)
				slot0_1.viewComponent:UpdateView()
			elseif slot5.id == slot0_1.viewComponent.ptActivity.id then
				slot0_1.viewComponent:SetPtActivity(slot5)
				slot0_1.viewComponent:UpdateView()
			end
		end
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot5 = slot0_1.viewComponent

		slot5:emit(BaseUI.ON_ACHIEVE, slot3.awards, function ()
			slot0_1.viewComponent:UpdateTasks(slot4_1)
		end)
	elseif slot2 == BossRushTotalRewardPanelMediator.ON_WILL_EXIT then
		slot0_1.viewComponent:resumeBubble()
		slot0_1.viewComponent:UpdateView()
	elseif slot2 == GAME.START_CHAPTER_AUTO_DONE then
		slot0_1.viewComponent:OnStartChapterAuto(slot3)
	elseif slot2 == GAME.END_CHAPTER_AUTO_DONE then
		slot0_1.viewComponent:OnEndChapterAuto(slot3)
		slot0_1:addSubLayers(Context.New({
			viewComponent = ChapterAutoTotalRewardLayer,
			mediator = ChapterAutoTotalRewardMediator,
			data = {
				rewards = slot3.awards,
				totalTimes = slot3.allCnt,
				finishTimes = slot3.finishCnt,
				proficiency = slot3.proficiency
			}
		}), true)
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
