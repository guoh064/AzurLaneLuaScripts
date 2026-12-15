slot0 = class("TechnologyTreeMediator", import("..base.ContextMediator"))

slot0.register = function(slot0_1)
	slot0_1:bind(TechnologyConst.OPEN_SHIP_BUFF_DETAIL, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = SingleBuffDetailMediator,
			viewComponent = SingleBuffDetailLayer,
			data = {
				groupID = slot1,
				maxLV = slot2,
				star = slot3
			}
		}))
	end)
	slot0_1:bind(TechnologyConst.CLOSE_TECHNOLOGY_NATION_LAYER, function (slot0)
		slot0_1:sendNotification(TechnologyConst.CLOSE_TECHNOLOGY_NATION_LAYER_NOTIFICATION)
	end)
	slot0_1:bind(TechnologyConst.OPEN_TECHNOLOGY_NATION_LAYER, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = TechnologyTreeNationMediator,
			viewComponent = TechnologyTreeNationScene,
			data = {}
		}))
	end)
	slot0_1:bind(TechnologyConst.OPEN_ALL_BUFF_DETAIL, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = AllBuffDetailMediator,
			viewComponent = AllBuffDetailLayer,
			data = {}
		}))
	end)
end

slot0.listNotificationInterests = function(slot0)
	return {
		TechnologyConst.UPDATE_REDPOINT_ON_TOP
	}
end

slot0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == TechnologyConst.UPDATE_REDPOINT_ON_TOP then
		slot0.viewComponent:updateRedPoint(getProxy(TechnologyNationProxy):getShowRedPointTag())
	end
end

return slot0
