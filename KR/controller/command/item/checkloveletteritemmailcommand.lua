slot0 = class("CheckLoveLetterItemMailCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.item_id
	slot4_1 = slot2.group_id
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(30016, {
		item_id = slot3_1,
		groupid = slot4_1
	}, 30017, function (slot0)
		local slot1
		slot1 = underscore.to_array(slot0.years)

		getProxy(BagProxy):SetLoveLetterRepairInfo(slot3_1 .. "_" .. slot4_1, slot1)

		if #slot1 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_recover_tip7"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_recover_tip6", table.concat(slot1, "、")))
		end

		slot0_1:sendNotification(GAME.LOVE_ITEM_MAIL_CHECK_DONE, {
			itemId = slot3_1,
			groupId = slot4_1,
			list = slot1
		})
	end)
end

return slot0
