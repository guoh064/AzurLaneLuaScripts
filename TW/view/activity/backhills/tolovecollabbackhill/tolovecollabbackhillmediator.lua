local slot0_0
slot0_0 = class("ToLoveCollabBackHillMediator", import("..TemplateMV.BackHillMediatorTemplate"))
slot0_0.MINI_GAME = "MINI_GAME"
slot0_0.TASK = "TASK"
slot0_0.PUZZLE = "PUZZLE"
slot0_0.TROPHY = "TROPHY"
slot0_0.MINI_GAME_ID = 69

slot0_0.register = function(slot0)
	slot0:BindEvent()
end

slot0_0.BindEvent = function(slot0_1)
	slot0_0.super.BindEvent(slot0_1)
	slot0_1:bind(slot0_0.MINI_GAME, function ()
		slot0_1:sendNotification(GAME.GO_MINI_GAME, slot0_0.MINI_GAME_ID)
	end)
	slot0_1:bind(slot0_0.PUZZLE, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.PUZZLE_CONNECT, {})
	end)
	slot0_1:bind(slot0_0.TASK, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ToLoveCollabTaskMediator,
			viewComponent = ToLoveCollabTaskScene
		}))
	end)
	slot0_1:bind(slot0_0.TROPHY, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = MedalCollectionTemplateMediator,
			viewComponent = ToLoveCollabMedalView
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_ACTIVITY_TASK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_UPDATED then
		-- Nothing
	elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot0.viewComponent:UpdateView()
	end
end

return slot0_0
