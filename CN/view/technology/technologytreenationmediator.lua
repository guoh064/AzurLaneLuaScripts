slot0 = class("TechnologyTreeNationMediator", import("..base.ContextMediator"))

slot0.register = function(slot0_1)
	slot0_1:bind(TechnologyConst.CLICK_UP_TEC_BTN, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.START_CAMP_TEC, {
			tecID = slot1,
			levelID = slot2
		})
	end)
	slot0_1:bind(TechnologyConst.FINISH_UP_TEC, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.FINISH_CAMP_TEC, {
			tecID = slot1,
			levelID = slot2
		})
	end)
	slot0_1:bind(TechnologyConst.OPEN_ALL_BUFF_DETAIL, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = AllBuffDetailMediator,
			viewComponent = AllBuffDetailLayer,
			data = {}
		}))
	end)
end

slot0.listNotificationInterests = function(slot0)
	return {
		TechnologyConst.START_TEC_BTN_SUCCESS,
		TechnologyConst.FINISH_TEC_SUCCESS,
		TechnologyConst.CLOSE_TECHNOLOGY_NATION_LAYER_NOTIFICATION,
		TechnologyConst.GOT_TEC_CAMP_AWARD,
		TechnologyConst.GOT_TEC_CAMP_AWARD_ONESTEP
	}
end

slot0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	getProxy(TechnologyNationProxy):refreshRedPoint()

	if slot2 == TechnologyConst.START_TEC_BTN_SUCCESS then
		slot0.viewComponent:updateTecListData()
		slot0.viewComponent:updateTecItem(slot3)
		slot0.viewComponent:updateAllTecItemRp()
	elseif slot2 == TechnologyConst.FINISH_TEC_SUCCESS then
		slot0.viewComponent:updateTecListData()
		slot0.viewComponent:updateTecItem(slot3)
		slot0.viewComponent:updateAllTecItemRp()
	elseif slot2 == TechnologyConst.CLOSE_TECHNOLOGY_NATION_LAYER_NOTIFICATION then
		slot0.viewComponent:closeMyself()
	elseif slot2 == TechnologyConst.GOT_TEC_CAMP_AWARD then
		slot6 = slot3.tecID

		slot0.viewComponent:updateTecItem(slot3.groupID)
		slot0.viewComponent:updateOneStepBtn()
		slot0.viewComponent:updateAllTecItemRp()
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awardList)
	elseif slot2 == TechnologyConst.GOT_TEC_CAMP_AWARD_ONESTEP then
		slot0.viewComponent:updateTecItemList()
		slot0.viewComponent:updateOneStepBtn()
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awardList)
	end
end

return slot0
