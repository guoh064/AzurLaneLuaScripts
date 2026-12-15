local slot0_0
slot0_0 = class("CityRebuildMapMediator", import("view.base.ContextMediator"))
slot0_0.GET_DATA = "CityRebuildMapMediator.GET_DATA"
slot0_0.OPEN_BOOK = "CityRebuildMapMediator.OPEN_BOOK"
slot0_0.OPEN_BATTLE = "CityRebuildMapMediator.OPEN_BATTLE"
slot0_0.OPEN_STORY = "CityRebuildMapMediator.OPEN_STORY"
slot0_0.OPEN_TASKS = "CityRebuildMapMediator.OPEN_TASKS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GET_DATA, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.GET_DATA,
			activityId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_BOOK, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = CityRebuildBookMediator,
			viewComponent = CityRebuildBookLayer,
			data = {
				page = slot1,
				showId = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_TASKS, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = CityRebuildTasksMediator,
			viewComponent = CityRebuildTasksLayer
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_BATTLE, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = CityRebuildGameMediator,
			viewComponent = CityRebuildGameLayer
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_STORY, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = CityRebuildStoryMediator,
			viewComponent = CityRebuildStoryLayer
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CITY_REBUILD_DONE,
		GAME.STORY_UPDATE_DONE,
		GAME.SUBMIT_TASK_AWARD_DOWN
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.CITY_REBUILD_DONE then
		if slot3.operation == CityRebuildProxy.GET_DATA or slot3.operation == CityRebuildProxy.REBUILD_OR_START_RECRUIT or slot3.operation == CityRebuildProxy.END_RECRUIT or slot3.operation == CityRebuildProxy.CHOOSE_LEVEL or slot3.operation == CityRebuildProxy.INIT_TIME then
			slot0.viewComponent:Refresh()
		end
	elseif slot2 == GAME.STORY_UPDATE_DONE or slot2 == GAME.SUBMIT_TASK_AWARD_DOWN then
		slot0.viewComponent:Refresh()
	end
end

return slot0_0
