local slot0_0
slot0_0 = class("SnapshotSelectCharMediator", import("..base.ContextMediator"))
slot0_0.SELECT_CHAR = "SnapshotSelectCharMediator.SELECT_CHAR"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = getProxy(CollectionProxy)
	slot2 = slot0_1.viewComponent

	slot2:setShipGroups(slot1:getGroups())

	slot2 = getProxy(BayProxy)
	slot3 = slot0_1.viewComponent

	slot3:setProposeList(slot2:getProposeGroupList())
	slot0_1:bind(SnapshotSelectCharLayer.ON_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(SnapshotSelectCharLayer.SELECT_CHAR, function (slot0, slot1)
		slot0_1:sendNotification(slot0_0.SELECT_CHAR, slot1)
	end)
end

return slot0_0
