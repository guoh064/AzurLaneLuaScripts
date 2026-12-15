slot0 = class("EquipCodeLikeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3 = slot2.groupId
	slot4_1 = slot2.shareId
	slot5_1 = getProxy(CollectionProxy)
	slot6_1 = slot5_1:getShipGroup(slot3)
	slot7_1 = underscore.detect(slot6_1:getEquipCodes(), function (slot0)
		return slot0.id == slot4_1
	end)
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(17605, {
		shipgroup = slot3,
		shareid = slot4_1
	}, 17606, function (slot0)
		if slot0.result == 0 then
			slot7_1.afterLike = true
			slot7_1.like = slot7_1.like + 1

			slot5_1:updateShipGroup(slot6_1)
			slot0_1:sendNotification(GAME.EQUIP_CODE_LIKE_DONE, {
				like = true,
				shareId = slot4_1
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_like_success"))
		elseif slot0.result == 7 then
			slot7_1.afterLike = true

			slot5_1:updateShipGroup(slot6_1)
			slot0_1:sendNotification(GAME.EQUIP_CODE_LIKE_DONE, {
				shareId = slot4_1
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_like_limited"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
