local slot0_0
slot0_0 = class("ResolveEquipmentMediator", import("..base.ContextMediator"))
slot0_0.ON_RESOLVE = "ResolveEquipmentMediator:ON_RESOLVE"

slot0_0.register = function(slot0_1)
	local slot2
	slot0_1:bind(slot0_0.ON_RESOLVE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.DESTROY_EQUIPMENTS, {
			equipments = slot1
		})
	end)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())

	slot2 = slot0_1.contextData.Equipments

	assert(slot2, "equipmentVOs can not be nil")
	slot0_1.viewComponent:setEquipments(slot2)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.DESTROY_EQUIPMENTS_DONE,
		GAME.CANCEL_LIMITED_OPERATION
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.DESTROY_EQUIPMENTS_DONE then
		slot0_1.viewComponent:HideDestroyCondirm()

		slot4 = getProxy(ContextProxy):getCurrentContext()

		if slot4 and slot4.mediator.__cname ~= "EquipmentMediator" and table.getCount(slot3) ~= 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
				items = slot3,
				title = AwardInfoLayer.TITLE.ITEM,
				removeFunc = function ()
					slot0_1.viewComponent:OnResolveEquipDone()
				end
			})
		else
			slot0_1.viewComponent:OnResolveEquipDone()
		end
	elseif slot2 == GAME.CANCEL_LIMITED_OPERATION then
		-- Nothing
	end
end

return slot0_0
