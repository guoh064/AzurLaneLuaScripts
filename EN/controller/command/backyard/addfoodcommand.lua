slot0 = class("AddFoodCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.count
	slot5 = Item.getConfigData(slot3)
	slot6 = getProxy(DormProxy)
	slot7 = slot6:getData()
	slot8 = slot7:getConfig("capacity") + slot7:GetFoodMax()

	if slot8 < slot7.food + slot5.usage_arg[1] * slot4 then
		slot7.food = slot8
	else
		slot7.food = slot7.food + slot5.usage_arg[1] * slot4
	end

	slot6:updateDrom(slot7, BackYardConst.DORM_UPDATE_TYPE_USEFOOD)
	slot0:sendNotification(GAME.ADD_FOOD_DONE, {
		id = slot3
	})
end

return slot0
