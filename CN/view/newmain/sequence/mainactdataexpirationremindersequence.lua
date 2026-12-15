slot0 = class("MainActDataExpirationReminderSequence")

slot0.Execute = function(slot0_1, slot1)
	seriesAsync({
		function (slot0)
			slot0_1:CheckSkinCouponActivity(slot0)
		end
	}, slot1)
end

slot0.CheckSkinCouponActivity = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SKIN_COUPON)

	if not slot2 or #slot2 == 0 then
		slot1()

		return
	end

	slot3 = {}

	for slot7, slot8_1 in ipairs(slot2) do
		if slot8_1:ShouldTipUsage() then
			table.insert(slot3, function (slot0)
				slot8_1:SaveTipTime()
				slot0_1:ShowTipMsg(slot8_1, slot0)
			end)
		end
	end

	seriesAsync(slot3, slot1)
end

slot0.ShowTipMsg = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8
	slot3 = slot1:GetCanUsageCnt()
	slot4 = slot1:GetItemConfig()
	slot6 = slot1:GetItemName()
	slot7 = pg.TimeMgr.GetInstance():STimeDescS(slot1.stopTime, "%m.%d")
	slot8 = pg.MsgboxMgr.GetInstance()

	slot8:ShowMsgBox({
		hideNo = true,
		type = MSGBOX_TYPE_ITEM_BOX,
		content = i18n("skin_discount_timelimit", slot6, slot7),
		items = {
			{
				type = DROP_TYPE_ITEM,
				id = slot4.id,
				count = slot3
			}
		},
		onYes = slot2
	})
end

return slot0
