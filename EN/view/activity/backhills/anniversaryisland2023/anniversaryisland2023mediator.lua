local slot0_0
slot0_0 = class("AnniversaryIsland2023Mediator", import("..TemplateMV.BackHillMediatorTemplate"))

slot0_0.register = function(slot0)
	slot0_0.super.register(slot0)
	slot0:sendNotification(GAME.ACTIVITY_OPERATION, {
		cmd = 2,
		activity_id = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2).id
	})
end

slot0_0.listNotificationInterests = function(slot0)
	local slot1
	slot1 = slot0_0.super.listNotificationInterests(slot0)

	table.insertto(slot1, {
		ActivityProxy.ACTIVITY_SHOW_AWARDS
	})

	return slot1
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3
	slot0_0.super.handleNotification(slot0, slot1)

	slot3 = slot1:getBody()

	if slot1:getName() == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0:addSubLayers(Context.New({
			mediator = AwardInfoMediator,
			viewComponent = AnniversaryIslandAwardLayer,
			data = {
				items = slot3.awards
			},
			onRemoved = slot3.callback
		}))
	end
end

slot0_0.CheckPreloadData = function(slot0, slot1)
	local slot3
	if getProxy(ContextProxy):getContextByMediator(AnniversaryIsland2023Mediator) then
		slot3 = getProxy(ContextProxy):getCurrentContext()
		slot0.prevContext = slot0.prevContext or slot3

		getProxy(ContextProxy):CleanUntilMediator(AnniversaryIsland2023Mediator)
	else
		slot2 = Context.New()

		SCENE.SetSceneInfo(slot2, SCENE.ANNIVERSARY_ISLAND_BACKHILL_2023)

		slot3 = getProxy(ContextProxy):getCurrentContext()

		slot2:extendData({
			fromMediatorName = slot3.mediator.__cname
		})
		getProxy(ContextProxy):pushContext(slot2)

		slot0.prevContext = slot0.prevContext or slot3
	end

	existCall(slot1)
end

return slot0_0
