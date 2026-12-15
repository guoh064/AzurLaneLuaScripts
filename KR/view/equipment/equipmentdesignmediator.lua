local slot0_0
slot0_0 = class("EquipmentDesignMediator", import("..base.ContextMediator"))
slot0_0.MAKE_EQUIPMENT = "EquipmentDesignMediator:MAKE_EQUIPMENT"
slot0_0.OPEN_EQUIPMENTDESIGN_INDEX = "EquipmentDesignMediator:OPEN_EQUIPMENTDESIGN_INDEX"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot0_1.bagProxy = getProxy(BagProxy)
	slot1 = slot0_1.viewComponent
	slot3 = slot0_1.bagProxy

	slot1:setItems(slot3:getData())

	slot0_1.equipmentProxy = getProxy(EquipmentProxy)
	slot1 = slot0_1.equipmentProxy
	slot2 = slot0_1.viewComponent

	slot2:setCapacity(slot1:getCapacity())

	slot0_1.playerProxy = getProxy(PlayerProxy)
	slot2 = slot0_1.playerProxy
	slot3 = slot0_1.viewComponent

	slot3:setPlayer(slot2:getData())

	slot3 = slot0_1:getFacade()
	slot3 = slot3:retrieveMediator(EquipmentMediator.__cname)
	slot4 = slot3:getViewComponent()
	slot5 = slot0_1.viewComponent

	slot5:SetParentTF(slot4._tf)

	slot5 = slot0_1.viewComponent

	slot5:SetTopContainer(slot4.topPanel)
	slot0_1:bind(slot0_0.MAKE_EQUIPMENT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.COMPOSITE_EQUIPMENT, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENTDESIGN_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.COMPOSITE_EQUIPMENT_DONE,
		BagProxy.ITEM_UPDATED,
		PlayerProxy.UPDATED,
		EquipmentProxy.EQUIPMENT_UPDATED,
		GAME.TOGGLE_ALL_DESIGN_EQUIPMENT
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.COMPOSITE_EQUIPMENT_DONE then
		slot0.viewComponent:filter(slot0.contextData.index or 1, true)
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_newEquipLayer_getNewEquip", slot3.equipment:getConfig("name") .. " X" .. slot3.count))
	elseif slot2 == BagProxy.ITEM_UPDATED then
		slot0.viewComponent:setItems(slot0.bagProxy:getData())
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayer(slot0.playerProxy:getData())
	elseif slot2 == EquipmentProxy.EQUIPMENT_UPDATED then
		slot0.viewComponent:setCapacity(slot0.equipmentProxy:getCapacity())
	elseif slot2 == GAME.TOGGLE_ALL_DESIGN_EQUIPMENT then
		slot0.contextData.isShowAllDesign = slot3

		slot0.viewComponent:filter(slot0.contextData.index or 1, true)
	end
end

return slot0_0
