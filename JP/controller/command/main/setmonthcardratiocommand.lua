slot0 = class("SetMonthCardRatioCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11601, {
		ratio = slot2_1
	}, 11602, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = getProxy(PlayerProxy)
			slot2 = slot1:getData()
			slot3 = slot2:getCardById(VipCard.MONTH)

			if slot3 and not slot3:isExpire() then
				slot3.data = slot2_1

				slot2:addVipCard(slot3)
				slot1:updatePlayer(slot2)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("month_card_set_ratio_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("month_card_set_ratio_fail", slot0.result))
		end
	end)
end

return slot0
