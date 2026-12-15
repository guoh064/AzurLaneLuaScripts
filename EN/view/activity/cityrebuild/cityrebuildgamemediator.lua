local slot0_0
slot0_0 = class("CityRebuildGameMediator", import("view.base.ContextMediator"))
slot0_0.INIT_TIME = "CityRebuildGameMediator.INIT_TIME"
slot0_0.RESULT = "CityRebuildGameMediator.RESULT"
slot0_0.CHOOSE_LEVEL = "CityRebuildGameMediator.CHOOSE_LEVEL"
slot0_0.OPEN_BOOK = "CityRebuildGameMediator.OPEN_BOOK"
slot0_0.OPEN_TASKS = "CityRebuildGameMediator.OPEN_TASKS"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.INIT_TIME, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.INIT_TIME,
			activityId = slot1
		})
	end)
	slot0_1:bind(slot0_0.RESULT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.RESULT,
			activityId = slot1
		})
	end)
	slot0_1:bind(slot0_0.CHOOSE_LEVEL, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.CITY_REBUILD, {
			operation = CityRebuildProxy.CHOOSE_LEVEL,
			activityId = slot1,
			level = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_BOOK, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = CityRebuildBookMediator,
			viewComponent = CityRebuildBookLayer,
			data = {
				page = "buff"
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_TASKS, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = CityRebuildTasksMediator,
			viewComponent = CityRebuildTasksLayer
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CITY_REBUILD_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot3, slot7
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.CITY_REBUILD_DONE then
		if slot3.operation == CityRebuildProxy.CHOOSE_LEVEL or slot3.operation == CityRebuildProxy.INIT_TIME then
			slot0_1.viewComponent:Refresh()
		elseif slot3.operation == CityRebuildProxy.REBUILD_OR_START_RECRUIT or slot3.operation == CityRebuildProxy.END_RECRUIT or slot3.operation == CityRebuildProxy.UPGRADE_BUFF then
			slot0_1.viewComponent:Refresh(true)
		elseif slot3.operation == CityRebuildProxy.RESULT then
			local slot4_1, slot5_1
			slot0_1.viewComponent:Refresh(true)

			slot4_1 = slot3.awards
			slot5_1 = slot3.pt.k + slot3.pt.m * 1000000 + slot3.pt.b * 1000000000

			if #slot4_1 == 0 and slot5_1 == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ninja_game_cant_pickup"))

				return
			end

			slot7 = slot0_1.viewComponent

			slot7:Summary(function ()
				if slot5_1 > 0 then
					table.insert(slot4_1, {
						id = 65103,
						type = 2,
						count = slot5_1
					})
				end

				if #slot4_1 > 0 then
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot4_1)
				end
			end, slot5_1)
		end
	end
end

return slot0_0
