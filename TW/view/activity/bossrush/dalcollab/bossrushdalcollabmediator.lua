local slot0_0
slot0_0 = class("BossRushDALCollabMediator", import("view.base.ContextMediator"))
slot0_0.ON_FLEET_SELECT = "BossRushDALCollabMediator:ON_FLEET_SELECT"
slot0_0.ON_PERFORM_COMBAT = "BossRushDALCollabMediator:ON_PERFORM_COMBAT"
slot0_0.ON_UPGRADE = "BossRushDALCollabMediator:ON_UPGRADE"
slot0_0.GO_SHOPS_LAYER = "BossRushDALCollabMediator:GO_SHOPS_LAYER"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot0_1:bind(slot0_0.ON_FLEET_SELECT, function (slot0, slot1)
		local slot2
		slot2 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

		if slot2 and slot2 ~= ChapterAutoProxy.TYPE.WORLD then
			slot0_1.viewComponent:CheckChapterAutoOccupied(slot2)

			return
		end

		slot0_1:addSubLayers(Context.New({
			mediator = BossRushFleetSelectMediator,
			viewComponent = BossRushDALFleetSelectView,
			data = {
				seriesData = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.GO_SHOPS_LAYER, function (slot0, slot1)
		if not getProxy(ActivityProxy):getActivityById(slot1.actId) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHOP, slot1 or {
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end)

	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB)
	slot3 = slot0_1.viewComponent

	slot3:SetActivity(slot2)

	slot4 = slot0_1.viewComponent

	slot4:SetUpgradeActvity(slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF))

	slot5 = slot0_1.viewComponent

	slot5:SetPTActivity(slot2:GetConfigClientPTActivity())
	slot0_1:sendNotification(GAME.COLLABRATE_BOSS_RUSH_REQUEST_DATA, {
		actId = slot2.id
	})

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
	slot0_1:bind(slot0_0.ON_UPGRADE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.BEGIN_STAGE_DONE,
		BossRushTotalRewardPanelMediator.ON_WILL_EXIT,
		GAME.COLLABRATE_BOSS_RUSH_REQUEST_DATA_DONE,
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
			end

			if slot5:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF then
				slot0_1.viewComponent.upgradeView:SetData(slot5)
				slot0_1.viewComponent.upgradeView:UpdateView()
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
	elseif slot2 == GAME.COLLABRATE_BOSS_RUSH_REQUEST_DATA_DONE then
		slot0_1.viewComponent:SetActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB))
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
