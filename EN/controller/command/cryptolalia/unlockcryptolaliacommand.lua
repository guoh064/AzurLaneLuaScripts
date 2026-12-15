slot0 = class("UnlockCryptolaliaCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot7, slot10, slot3_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = slot2.costType
	slot5 = getProxy(PlayerProxy):getRawData()
	slot7 = nil

	for slot11, slot12 in ipairs(slot5:GetCryptolaliaList()) do
		if slot12.id == slot3_1 then
			slot7 = slot12

			break
		end
	end

	if not slot7 or not slot7:IsLock() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if not slot7:InTime() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot8_1 = slot7:GetCost(slot4)

	if slot5:getResById(slot8_1.id) < slot8_1.count then
		if slot4 == Cryptolalia.COST_TYPE_TICKET then
			pg.TipsMgr.GetInstance():ShowTips(i18n("cryptolalia_no_ticket"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))
		end

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(16205, {
		id = slot3_1,
		cost_type = slot4
	}, 16206, function (slot0)
		local slot1
		if slot0.ret == 0 then
			slot1 = getProxy(PlayerProxy):getData()

			slot1:UnlockCryptolalia(slot3_1)
			slot1:consume({
				[id2res(slot8_1.id)] = slot8_1.count
			})
			getProxy(PlayerProxy):updatePlayer(slot1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("cryptolalia_exchange_success"))
			slot0_1:sendNotification(GAME.UNLOCK_CRYPTOLALIA_DONE, {
				id = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.ret] .. slot0.ret)
		end
	end)
end

return slot0
