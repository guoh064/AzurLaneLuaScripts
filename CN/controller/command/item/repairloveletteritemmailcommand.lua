slot0 = class("RepairLoveLetterItemMailCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot8, slot9, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.item_id
	slot4_1 = slot2.group_id
	slot5 = pg.ConnectionMgr.GetInstance()
	slot8 = {
		item_id = slot3_1
	}
	slot9 = slot2.year or 0
	slot8.year = slot9
	slot8.groupid = slot4_1 or 0

	slot5:Send(30018, slot8, 30019, function (slot0)
		if slot0.ret == 0 then
			getProxy(BagProxy):SetLoveLetterRepairInfo(slot3_1 .. "_" .. slot4_1, nil)
			getProxy(BagProxy):removeItemById(slot3_1, 1, slot4_1)

			getProxy(MailProxy).collectionIds = nil

			slot0_1:sendNotification(GAME.LOVE_ITEM_MAIL_REPAIR_DONE, {
				awards = underscore.filter(PlayerConst.addTranDrop(slot0.drop_list), function (slot0)
					return not slot0:isLoveLetter()
				end)
			})
		elseif slot0.ret == 6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_recover_tip5"))
		elseif slot0.ret == 7 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter_recover_tip3"))
		elseif slot0.ret == 40 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("player_harvestResource_error_fullBag"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.ret))
		end
	end)
end

return slot0
