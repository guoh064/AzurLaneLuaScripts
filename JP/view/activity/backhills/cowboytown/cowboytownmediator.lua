local slot0_0
slot0_0 = class("CowboyTownMediator", import("..TemplateMV.BackHillMediatorTemplate"))
slot0_0.MINI_GAME = "MINI_GAME"
slot0_0.TASK = "TASK"
slot0_0.EXPANSION = "EXPANSION"
slot0_0.STORY = "STORY"
slot0_0.SKIN = "SKIN"
slot0_0.MINI_GAME_ID = 28

slot0_0.register = function(slot0)
	slot0:BindEvent()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN)

	assert(slot1, "Building Activity Not Found")

	slot0.activity = slot1

	slot0.viewComponent:UpdateActivity(slot1)
end

slot0_0.BindEvent = function(slot0_1)
	slot0_0.super.BindEvent(slot0_1)
	slot0_1:bind(slot0_0.MINI_GAME, function ()
		slot0_1:sendNotification(GAME.GO_MINI_GAME, slot0_0.MINI_GAME_ID)
	end)
	slot0_1:bind(slot0_0.STORY, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = TownSkinMediator,
			viewComponent = TownSkinPage
		}))
	end)
	slot0_1:bind(slot0_0.SKIN, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:bind(slot0_0.EXPANSION, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.TOWN)
	end)
	slot0_1:bind(slot0_0.TASK, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = SixYearUsTaskMediator,
			viewComponent = SixYearUsTaskScene
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		ActivityPageSyncCommand.PAGE_ADD,
		ActivityPageSyncCommand.PAGE_REMOVE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TownSkinStory then
			slot0.viewComponent:UpdateStoryView()
		end
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot0.viewComponent:UpdateTaskTips()
	elseif (slot2 == ActivityPageSyncCommand.PAGE_ADD or slot2 == ActivityPageSyncCommand.PAGE_REMOVE) and table.contains(slot3, CowboyTownBackHillScene.STORY_ACT_ID) then
		slot0.viewComponent:UpdateStoryView()
	end
end

return slot0_0
