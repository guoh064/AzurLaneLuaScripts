local slot0_0
slot0_0 = class("CollectionMediator", import("..base.ContextMediator"))
slot0_0.EVENT_OBTAIN_SKIP = "CollectionMediator:EVENT_OBTAIN_SKIP"

slot0_0.register = function(slot0_1)
	slot0_1.collectionProxy = getProxy(CollectionProxy)

	slot0_1.viewComponent:setShipGroups(slot0_1.collectionProxy:getGroups())
	slot0_1.viewComponent:setAwards(slot0_1.collectionProxy:getAwards())
	slot0_1.viewComponent:setCollectionRate(slot0_1.collectionProxy:getCollectionRate())
	slot0_1.viewComponent:setLinkCollectionCount(slot0_1.collectionProxy:getLinkCollectionCount())
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getRawData())
	slot0_1.viewComponent:setProposeList(getProxy(BayProxy):getProposeGroupList())
	slot0_1:bind(CollectionScene.GET_AWARD, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.COLLECT_GET_AWARD, {
			id = slot1,
			index = slot2
		})
	end)
	slot0_1:bind(CollectionScene.SHOW_DETAIL, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIP_PROFILE, {
			showTrans = slot1,
			groupId = slot2
		})
	end)
	slot0_1:bind(CollectionScene.ACTIVITY_OP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, slot1)
	end)
	slot0_1:bind(CollectionScene.BEGIN_STAGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, slot1)
	end)
	slot0_1:bind(CollectionScene.ON_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1.viewComponent:updateCollectNotices(slot0_1.collectionProxy:hasFinish())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		CollectionProxy.AWARDS_UPDATE,
		GAME.COLLECT_GET_AWARD_DONE,
		PlayerProxy.UPDATED,
		GAME.BEGIN_STAGE_DONE,
		slot0_0.EVENT_OBTAIN_SKIP
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == CollectionProxy.AWARDS_UPDATE then
		slot0.viewComponent:setAwards(slot3)
	elseif slot2 == GAME.COLLECT_GET_AWARD_DONE then
		slot0.viewComponent:sortDisplay()
		slot0.viewComponent:updateCollectNotices(slot0.collectionProxy:hasFinish())
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.items)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot3)
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == slot0_0.EVENT_OBTAIN_SKIP then
		slot0.viewComponent:skipIn(slot3.toggle, slot3.displayGroupId)
	end
end

return slot0_0
