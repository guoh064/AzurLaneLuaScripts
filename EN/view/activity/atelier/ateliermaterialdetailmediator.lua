local slot0_0
slot0_0 = class("AtelierMaterialDetailMediator", import("view.base.ContextMediator"))
slot0_0.SHOW_DETAIL = "SHOW_DETAIL"
slot0_0.GO_RECIPE = "GO_RECIPE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(GAME.GO_SCENE, function (slot0, slot1, slot2)
		slot0_1.viewComponent:closeView()
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
	end)
	slot0_1:bind(slot0_0.GO_RECIPE, function (slot0, slot1)
		local slot2
		slot0_1.viewComponent:closeView()

		slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ATELIER_COMPOSITE, {
			formulaId = slot1,
			activityID = slot2.id
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == nil then
		-- Nothing
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
