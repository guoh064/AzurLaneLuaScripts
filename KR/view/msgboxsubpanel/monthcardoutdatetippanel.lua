local slot0_0
slot0_0 = class("MonthCardOutDateTipPanel", import(".MsgboxSubPanel"))

slot0_0.SetMonthCardEndDateLocal = function()
	local slot0, slot1
	slot0 = getProxy(PlayerProxy):getRawData()

	if not slot0 or not slot0.id then
		return
	end

	slot1 = slot0:getCardById(VipCard.MONTH)

	if not slot1 or slot1.leftDate == 0 then
		return
	end

	PlayerPrefs.SetInt("MonthCardEndDate" .. slot0.id, slot1:getLeftDate())
	PlayerPrefs.Save()
end

slot0_0.GetMonthCardEndDate = function()
	local slot0
	slot0 = getProxy(PlayerProxy):getRawData()

	if not slot0 or not slot0.id then
		return 0
	end

	return PlayerPrefs.GetInt("MonthCardEndDate" .. slot0.id, 0)
end

slot0_0.SetMonthCardTipDate = function(slot0)
	local slot1
	if not slot0 then
		return
	end

	slot1 = getProxy(PlayerProxy):getRawData()

	if not slot1 or not slot1.id then
		return
	end

	PlayerPrefs.SetInt("MonthCardTipDate" .. slot1.id, slot0)
	PlayerPrefs.Save()
end

slot0_0.GetMonthCardTipDate = function()
	local slot0
	slot0 = getProxy(PlayerProxy):getRawData()

	if not slot0 or not slot0.id then
		return 0
	end

	return PlayerPrefs.GetInt("MonthCardTipDate" .. slot0.id, 0)
end

slot0_0.SetMonthCardTagDate = function()
	local slot0
	slot0 = getProxy(PlayerProxy):getRawData()

	if not slot0 or not slot0.id then
		return
	end

	PlayerPrefs.SetInt("MonthCardTagDate" .. slot0.id, pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0))
	PlayerPrefs.Save()
end

slot0_0.GetShowMonthCardTag = function()
	local slot0, slot1, slot2, slot3
	slot0 = getProxy(PlayerProxy):getRawData()

	if not slot0 or not slot0.id then
		return false
	end

	slot1 = slot0:getCardById(VipCard.MONTH)

	if not slot1 or slot1.leftDate == 0 then
		return false
	end

	slot2 = pg.TimeMgr.GetInstance():GetServerTime()
	slot3 = slot1:getLeftDate()

	if slot2 < slot3 - 259200 or slot3 < slot2 then
		return false
	end

	return PlayerPrefs.GetInt("MonthCardTagDate" .. slot0.id, 0) < slot2
end

slot0_0.TryShowMonthCardTipPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot7, slot10
	slot1 = function()
		if slot0_1 then
			slot0_1()
		end
	end

	slot2 = slot0_0.GetMonthCardEndDate()

	if slot2 == 0 then
		slot1()

		return
	end

	slot3 = pg.TimeMgr.GetInstance():GetServerTime()
	slot4 = slot0_0.GetMonthCardTipDate()

	if slot3 >= slot2 - 259200 and slot4 < slot2 - 259200 then
		slot0_0.SetMonthCardTipDate(slot3)

		slot5 = pg.TimeMgr.GetInstance():STimeDescS(math.min(slot3, slot2), "*t")
		slot7 = pg.TimeMgr.GetInstance():STimeDescS(slot2, "*t")
		slot10 = pg.MsgboxMgr.GetInstance()

		slot10:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_MONTH_CARD_TIP,
			title = pg.MsgboxMgr.TITLE_INFORMATION,
			content = i18n(slot2 <= slot3 and "trade_card_tips2" or "trade_card_tips3", i18n("trade_card_tips4", slot7.year, slot7.month, slot7.day)),
			dateText = i18n("trade_card_tips4", slot5.year, slot5.month, slot5.day),
			yesText = i18n("trade_card_tips1"),
			onClose = slot1,
			onYes = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
					confirmMonthCard = true,
					wrap = ChargeScene.TYPE_DIAMOND
				})
			end
		})

		return
	end

	slot1()
end

slot0_0.getUIName = function(slot0)
	return "Msgbox4MonthCardTip"
end

slot0_0.Init = function(slot0)
	slot0_0.super.Init(slot0)
	setText(slot0._tf:Find("NameText"), pg.ship_data_statistics[312011].name)
end

slot0_0.UpdateView = function(slot0, slot1)
	slot0:PreRefresh(slot1)

	rtf(slot0.viewParent._window).sizeDelta = Vector2.New(960, 685)

	setText(slot0._tf:Find("Desc"), slot1.content)
	setText(slot0._tf:Find("Date"), slot1.dateText)
	slot0:PostRefresh(slot1)
end

return slot0_0
