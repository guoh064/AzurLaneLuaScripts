local slot0_0
slot0_0 = class("SelectTechnologyMediator", import("..base.ContextMediator"))
slot0_0.ON_BLUEPRINT = "SelectTechnologyMediator:ON_BLUEPRINT"
slot0_0.ON_TECHNOLOGY = "SelectTechnologyMediator:ON_TECHNOLOGY"
slot0_0.ON_TRANSFORM_EQUIPMENT = "SelectTechnologyMediator:ON_TRANSFORM_EQUIPMENT"
slot0_0.ON_META = "SelectTechnologyMediator:ON_META"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TECHNOLOGY, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.TECHNOLOGY)
	end)
	slot0_1:bind(slot0_0.ON_BLUEPRINT, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPBLUEPRINT)
	end)
	slot0_1:bind(TechnologyConst.OPEN_TECHNOLOGY_TREE_SCENE, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.TECHNOLOGY_TREE_SCENE)
	end)
	slot0_1:bind(slot0_0.ON_TRANSFORM_EQUIPMENT, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EQUIPMENT_TRANSFORM)
	end)
	slot0_1:bind(slot0_0.ON_META, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER)
	end)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
	slot0_1.viewComponent:notifyTechnology(slot0_0.onTechnologyNotify())
	slot0_1.viewComponent:notifyBlueprint(slot0_0.onBlueprintNotify())
	slot0_1.viewComponent:notifyFleet(getProxy(TechnologyNationProxy):getShowRedPointTag())
	slot0_1.viewComponent:notifyMeta(MetaCharacterConst.isMetaMainEntRedPoint())
end

slot0_0.onTechnologyNotify = function()
	local slot0
	slot0 = getProxy(TechnologyProxy):getPlanningTechnologys()

	return #slot0 > 0 and slot0[#slot0]:isCompleted()
end

slot0_0.onBlueprintNotify = function()
	local slot0, slot1, slot3, slot2_1
	slot0 = getProxy(TechnologyProxy)

	if PlayerPrefs.GetString("technology_day_mark", "") ~= pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d", true) and slot0:CheckPursuingCostTip() then
		return true
	end

	slot1 = slot0:getBluePrints()
	slot2_1 = slot0:getBuildingBluePrint()

	if not slot2_1 then
		return _.any(_.values(slot1), function (slot0)
			slot2, slot3 = slot0:isFinishPrevTask()

			return slot0:getState() == ShipBluePrint.STATE_LOCK and slot2
		end)
	else
		if slot2_1:getState() == ShipBluePrint.STATE_DEV_FINISHED then
			return true
		end

		slot3 = false

		return _.any(slot2_1:getTaskIds(), function (slot0)
			local slot1, slot2
			slot1 = slot2_1:getTaskStateById(slot0)
			slot2 = getProxy(TaskProxy):isFinishPrevTasks(slot0)

			return slot1 == (ShipBluePrint.TASK_STATE_OPENING and slot2) or slot1 == ShipBluePrint.TASK_STATE_ACHIEVED
		end)
	end

	return false
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot3)
	end
end

return slot0_0
