slot0 = class("ApartmentGiveGiftCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupId
	slot4_1 = slot2.giftId
	slot5_1 = slot2.count
	slot6_1 = getProxy(ApartmentProxy)

	if slot6_1:getGiftCount(slot4_1) < slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	slot7_1 = slot6_1:getApartment(slot3_1)
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(28009, {
		ship_group = slot3_1,
		gifts = {
			{
				gift_id = slot4_1,
				number = slot5_1
			}
		}
	}, 28010, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot6_1:addGiftGiveCount(slot4_1, slot5_1)
			slot6_1:changeGiftCount(slot4_1, -slot5_1)

			slot1 = pg.dorm3d_gift[slot4_1].favor_trigger_id
			slot2, slot3 = slot6_1:triggerFavor(slot3_1, slot1, slot5_1)

			slot0_1:sendNotification(GAME.APARTMENT_TRIGGER_FAVOR_DONE, {
				isGift = true,
				triggerId = slot1,
				cost = slot3,
				delta = slot2,
				apartment = slot7_1
			})
			slot0_1:sendNotification(GAME.APARTMENT_GIVE_GIFT_DONE, {
				groupId = slot3_1,
				giftId = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
