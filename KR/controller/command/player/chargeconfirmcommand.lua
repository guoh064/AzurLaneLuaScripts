slot0 = class("ChargeConfirmCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.payId
	slot4_1 = slot2.bsId
	slot4_1 = slot4_1 or ""
	slot5_1 = getProxy(ShopsProxy)

	pg.ConnectionMgr.GetInstance():Send(11504, {
		pay_id = slot3_1,
		pay_id_bili = slot4_1
	}, 11505, function (slot0)
		if slot0 then
			print("\\xcf\\xfbϢ11505\\xb7\\xb5\\xbbش\\xed\\xce\\xf3\\xc2\\xebΪ\\xa3\\xba" .. slot0.result)
		else
			print("\\xcf\\xfbϢ11505\\xb7\\xb5\\xbb\\xd8\\xca\\xfd\\xbe\\xddΪ\\xbf\\xd5")
		end

		if slot0.result == 0 then
			slot5_1:removeChargeTimer(slot3_1)
			slot0_1:sendNotification(GAME.CHARGE_SUCCESS, {
				shopId = slot0.shop_id,
				payId = slot3_1,
				gem = slot0.gem,
				gem_free = slot0.gem_free
			})
		elseif slot0.result == 4 then
			slot0_1:sendNotification(GAME.CHARGE_CONFIRM_FAILED, {
				payId = slot3_1,
				bsId = slot4_1
			})
		else
			slot5_1:removeChargeTimer(slot3_1)

			if slot0.result ~= 1 then
				pg.TipsMgr.GetInstance():ShowTips(errorTip("charge", slot0.result))
			end
		end
	end)
end

return slot0
