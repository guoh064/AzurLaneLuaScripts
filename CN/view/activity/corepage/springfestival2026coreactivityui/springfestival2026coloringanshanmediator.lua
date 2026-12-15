local slot0_0
slot0_0 = class("SpringFestival2026ColoringAnshanMediator", import("view.base.ContextMediator"))
slot0_0.EVENT_GO_SCENE = "event go scene"
slot0_0.EVENT_COLORING_CELL = "event coloring cell"
slot0_0.EVENT_COLORING_CLEAR = "event coloring clear"

slot0_0.register = function(slot0_1)
	local slot3
	slot0_1:bind(slot0_0.EVENT_GO_SCENE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
	end)
	slot0_1:bind(slot0_0.EVENT_COLORING_CELL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COLORING_CELL, slot1)
	end)
	slot0_1:bind(slot0_0.EVENT_COLORING_CLEAR, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COLORING_CLEAR, slot1)
	end)
	slot0_1.viewComponent:setActivity(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_COLORING_ALPHA))

	slot3 = getProxy(ColoringProxy)

	slot0_1.viewComponent:setColorItems(slot3:getColorItems())
	slot0_1.viewComponent:setColorGroups(slot3:getColorGroups())
	slot0_1.viewComponent:DidMediatorRegisterDone()
	slot0_1:tryColoringAchieve()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.COLORING_CELL_DONE,
		GAME.COLORING_CLEAR_DONE,
		GAME.COLORING_ACHIEVE_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.COLORING_CELL_DONE then
		_.each(slot3.cells, function (slot0)
			slot0_1.viewComponent:updateCell(slot0.row, slot0.column)
		end)
		slot0_1.viewComponent:updateSelectedColoring()

		if slot3.stateChange then
			slot0_1.viewComponent:updatePage()
			slot0_1:tryColoringAchieve()
		end
	elseif slot2 == GAME.COLORING_CLEAR_DONE then
		slot0_1.viewComponent:updateSelectedColoring()
	elseif slot2 == GAME.COLORING_ACHIEVE_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3.drops, function ()
			slot0_1.viewComponent:updatePage()
		end)
	end
end

slot0_0.tryColoringAchieve = function(slot0)
	for slot6, slot7 in ipairs(getProxy(ColoringProxy):getColorGroups()) do
		if slot7:getState() == ColorGroup.StateFinish and slot7:getHasAward() then
			slot0:sendNotification(GAME.COLORING_ACHIEVE, {
				activityId = slot0.viewComponent.activity.id,
				id = slot7.id
			})

			break
		end
	end
end

return slot0_0
