slot0 = class("EducateUpgradeFavorCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback
	slot4_1 = getProxy(EducateProxy):GetCharData():GetFavorPerformIds()

	pg.ConnectionMgr.GetInstance():Send(27006, {
		type = 0
	}, 27007, function (slot0)
		if slot0.result == 0 then
			EducateHelper.UpdateDropsData(slot0.drops)
			getProxy(EducateProxy):GetCharData():UpgradeFavor()
			slot0_1:sendNotification(GAME.EDUCATE_UPGRADE_FAVOR_DONE, {
				drops = slot0.drops,
				performs = slot4_1,
				cb = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate upgrad favor error: ", slot0.result))
		end
	end)
end

return slot0
