local slot0_0
slot0_0 = class("LevelDifficultySelMediator", import("..base.ContextMediator"))
slot0_0.GO_LEVEL_SENCE = "LevelDifficultySelMediator:GO_LEVEL_SENCE"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot4
	assert(slot0_1.contextData.activityId, "activityId can not be nil")

	slot1 = getProxy(ChapterProxy)
	slot2 = slot0_1.viewComponent

	slot2:setMaps(slot1:getMaps())

	slot2 = getProxy(PlayerProxy)
	slot4 = slot0_1.viewComponent

	slot4:setPlayerVO(slot2:getData())

	slot0_1.activityProxy = getProxy(ActivityProxy)

	slot0_1:bind(slot0_0.GO_LEVEL_SENCE, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.activityProxy:getActivityById(slot0_1.contextData.activityId)

		if not slot2 or slot2:isEnd() then
			pg.TipsMgr:GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			arg2 = 0,
			activity_id = slot2.id,
			arg1 = slot1
		})
	end)
end

slot0_0.removeContext = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ContextProxy)
	slot2 = slot1:getContextByMediator(ActivityMediator)
	slot2 = slot2 or slot1:getContextByMediator(MainUIMediator)

	if slot2 then
		slot2:removeChild(slot1:getContextByMediator(LevelDifficultySelMediator))
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_OPERATION_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot6
	slot3 = slot1:getBody()

	if slot1:getName() == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot5 = slot0.activityProxy:getActivityById(slot3)
		slot6 = getProxy(ChapterProxy):getUnlockActMapBytype(slot5.data1, slot5.id)

		assert(slot6, "map should exist")

		if getProxy(ContextProxy):getContextByMediator(LevelMediator2) then
			slot0.viewComponent:emit(BaseUI.ON_CLOSE)
		else
			slot0:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				mapIdx = slot6.id
			})
			slot0:removeContext()
		end
	end
end

return slot0_0
