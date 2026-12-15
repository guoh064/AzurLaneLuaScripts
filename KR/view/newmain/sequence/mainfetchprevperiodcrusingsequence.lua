slot0 = class("MainFetchPrevPeriodCrusingSequence")

slot0.Execute = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot3 and not slot3:isEnd() then
		slot4 = slot3:GetPreviousPeriodAct()

		if slot4 and #slot4:GetCrusingUnreceiveAward() > 0 then
			slot0:GetAllAward(slot4, slot1)

			return
		end
	end

	slot1()
end

slot0.GetAllAward = function(slot0, slot1_1, slot2_1)
	local slot3, slot4
	slot3 = slot1_1:GetCrusingUnreceiveAward()

	if #slot3 > 0 then
		slot4 = {}

		if slot0:CheckLimitMax(slot3) then
			table.insert(slot4, function (slot0)
				local slot1
				slot1 = pg.NewStyleMsgboxMgr.GetInstance()

				slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
					contentText = i18n("player_expResource_mail_fullBag"),
					onConfirm = slot0
				})
			end)
		end

		seriesAsync(slot4, function ()
			pg.m02:sendNotification(GAME.PREV_CRUSING_CMD, {
				cmd = 5,
				activity_id = slot1_1.id,
				callback = slot2_1
			})
		end)
	end
end

slot0.CheckLimitMax = function(slot0, slot1)
	local slot2, slot8
	slot2 = getProxy(PlayerProxy):getRawData()

	for slot6, slot7 in ipairs(slot1) do
		if slot7.type == DROP_TYPE_RESOURCE then
			if slot7.id == 1 then
				if slot2:GoldMax(slot7.count) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))

					return true
				end
			elseif slot7.id == 2 and slot2:OilMax(slot7.count) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title"))

				return true
			end
		elseif slot7.type == DROP_TYPE_ITEM then
			slot8 = Item.getConfigData(slot7.id)

			if slot8.type == Item.EXP_BOOK_TYPE and slot8.max_num < getProxy(BagProxy):getItemCountById(slot7.id) + slot7.count then
				return true
			end
		end
	end

	return false
end

return slot0
