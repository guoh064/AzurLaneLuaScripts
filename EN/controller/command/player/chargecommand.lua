slot0 = class("ChargeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot8, slot3_1, slot4_1, slot6_1, slot7_1
	if (PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US) and not pg.SdkMgr.GetInstance():YoStarCheckCanBuy() then
		originalPrint("wait for a second, Do not click quickly~")

		return
	end

	slot3_1 = slot1:getBody().shopId
	slot4_1 = getProxy(ShopsProxy)
	slot5 = slot4_1:getFirstChargeList() or {}

	if not slot3_1 then
		return
	end

	slot6_1 = not table.contains(slot5, slot3_1)
	slot7_1 = Goods.Create({
		shop_id = slot3_1
	}, Goods.TYPE_CHARGE)
	slot8 = pg.TrackerMgr.GetInstance()

	slot8:Tracking(TRACKING_PURCHASE_CLICK, slot3_1)
	print("=================ChargeCommand test======================")
	print(tostring(PLATFORM))

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(11501, {
		shop_id = slot3_1,
		device = PLATFORM
	}, 11502, function (slot0)
		local slot1, slot2, slot3, slot5, slot6, slot7, slot8
		if slot0.result == 0 then
			if slot4_1.tradeNoPrev ~= slot0.pay_id then
				if (PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US) and pg.SdkMgr.GetInstance():GetIsPlatform() then
					slot1 = slot7_1:getConfig("airijp_id")
					slot2 = slot0.url
					slot3 = slot0.pay_id

					originalPrint("请求购买的productId：" .. slot1)
					originalPrint("请求购买的url：" .. slot2)
					originalPrint("请求购买的id为：" .. slot3)
					pg.SdkMgr.GetInstance():YoStarPay(slot1, slot2, slot3)
				else
					slot1 = slot7_1:firstPayDouble() and slot6_1
					slot3 = getProxy(PlayerProxy):getData()
					slot5 = slot7_1:RawGetConfig("money") * 100
					slot6 = slot7_1:getConfig("name")

					if PLATFORM_CODE == PLATFORM_CH and pg.SdkMgr.GetInstance():GetChannelUID() == "21" and slot3_1 == 1001 then
						slot6 = "特许巡游凭证(202111)"
					end

					slot7 = 0
					slot8 = slot0.pay_id

					pg.SdkMgr.GetInstance():SdkPay(slot7_1:getConfig("id_str"), slot5, slot6, slot1 and slot7_1:getConfig("gem") * 2 or slot7_1:getConfig("gem") + slot7_1:getConfig("extra_gem"), slot8, slot7_1:getConfig("subject"), "-" .. slot3.id .. "-" .. slot8, slot3.name, slot0.url or "", slot0.order_sign or "")
				end

				slot4_1.tradeNoPrev = slot0.pay_id

				pg.TrackerMgr.GetInstance():Tracking(TRACKING_PURCHASE, slot3_1)
				getProxy(ShopsProxy):addWaitTimer()
				slot0_1:sendNotification(GAME.CHARGE_OPERATION_DONE, {
					shopId = slot3_1
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("charge_trade_no_error"))
			end
		else
			if slot0.result == 9999 then
				slot0_1:sendNotification(GAME.CHARGE_OPERATION_DONE, {
					shopId = slot3_1
				})
			end

			if slot0.result == 6 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("charge_error_count_limit"))
			elseif slot0.result == 5002 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("charge_error_disable"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("charge", slot0.result))
			end
		end
	end)
end

return slot0
