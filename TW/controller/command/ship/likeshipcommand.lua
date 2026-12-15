slot0 = class("LikeShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(17107, {
		ship_group_id = slot2_1
	}, 17108, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(CollectionProxy)
			slot2 = slot1:getShipGroup(slot2_1)

			if slot2 then
				slot2.iheart = true
				slot2.hearts = slot2.hearts + 1
				slot2.evaluation.hearts = slot2.evaluation.hearts + 1

				slot1:updateShipGroup(slot2)
				slot0_1:sendNotification(CollectionProxy.GROUP_INFO_UPDATE, slot2_1)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("like_ship_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("like_ship", slot0.result))
		end
	end)
end

return slot0
