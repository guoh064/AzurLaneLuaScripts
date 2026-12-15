slot0 = class("CommanderChangeCatteryStyleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot8, slot4_1, slot7_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.styleId
	slot6 = getProxy(CommanderProxy):GetCommanderHome()

	if not slot6 then
		return
	end

	slot7_1 = slot6:GetCatteryById(slot3)

	if not slot7_1 then
		return
	end

	if slot7_1:GetStyle() == slot4_1 then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(25032, {
		slotidx = slot3,
		styleidx = slot4_1
	}, 25033, function (slot0)
		if slot0.result == 0 then
			slot7_1:UpdateStyle(slot4_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("cattery_style_change_success"))
			slot0_1:sendNotification(GAME.COMMANDER_CHANGE_CATTERY_STYLE_DONE, {
				id = slot7_1.id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
