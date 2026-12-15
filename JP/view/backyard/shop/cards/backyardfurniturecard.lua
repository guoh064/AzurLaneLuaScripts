slot0 = class("BackYardFurnitureCard")

slot0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.group = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0.icon = findTF(slot0._tf, "icon"):GetComponent(typeof(Image))
	slot0.comfortableTF = findTF(slot0._tf, "comfortable")
	slot0.comfortable = findTF(slot0._tf, "comfortable"):GetComponent(typeof(Text))
	slot0.name = findTF(slot0._tf, "name"):GetComponent(typeof(Text))
	slot0.themeName = findTF(slot0._tf, "theme"):GetComponent(typeof(Text))
	slot0.desc = findTF(slot0._tf, "desc"):GetComponent(typeof(Text))
	slot0.resGold = findTF(slot0._tf, "res/gold")
	slot0.resGoldTxt = findTF(slot0._tf, "res/gold/Text"):GetComponent(typeof(Text))
	slot0.resGemTxt = findTF(slot0._tf, "res/gem/Text"):GetComponent(typeof(Text))
	slot0.resGem = findTF(slot0._tf, "res/gem")
	slot0.cantPurchase = findTF(slot0._tf, "res/unopen")
	slot0.countTxt = findTF(slot0._tf, "count"):GetComponent(typeof(Text))
	slot0.maskTF = findTF(slot0._tf, "mask")
	slot0.hotTF = findTF(slot0._tf, "hot")
	slot0.newTF = findTF(slot0._tf, "new")
	slot0.skinMark = findTF(slot0._tf, "skin_mark")
	slot0.maskUnOpen = findTF(slot0._tf, "mask1")
	slot0.countDownTm = findTF(slot0._tf, "time/Text"):GetComponent(typeof(Text))
	slot0.timerTr = findTF(slot0._tf, "time")

	setActive(slot0.timerTr, false)
end

slot0.Update = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot7, slot10, slot11, slot13
	if slot0_1.group then
		slot0_1.group.alpha = 1
	end

	slot0_1.furniture = slot1
	slot0_1.name.text = shortenString(HXSet.hxLan(slot1:getConfig("name")), 9)
	slot0_1.themeName.text = shortenString(slot1:GetThemeName(), 7)
	slot0_1.desc.text = HXSet.hxLan(slot1:getConfig("describe"))
	slot0_1.comfortable.text = "+" .. slot1:getConfig("comfortable")

	GetSpriteFromAtlasAsync("furnitureicon/" .. slot1:getConfig("icon"), "", function (slot0)
		if IsNil(slot0_1.icon) then
			return
		end

		slot0_1.icon.sprite = slot0
	end)

	slot3 = slot1:getConfig("count")
	slot0_1.countTxt.text = slot3 > 1 and slot1.count .. "/" .. slot3 or ""
	slot5 = slot1:canPurchaseByGem()

	setActive(slot0_1.resGem, slot5)

	slot6 = slot1:canPurchaseByDormMoeny()

	setActive(slot0_1.resGold, slot6)

	slot7 = slot1:canPurchase()

	if slot0_1.maskUnOpen then
		setActive(slot0_1.maskUnOpen, slot7 and (not slot5 and not slot6 or not slot1:inTime()))
	end

	slot0_1.resGoldTxt.text = slot1:getPrice(PlayerConst.ResDormMoney)
	slot0_1.resGemTxt.text = slot1:getPrice(PlayerConst.ResDiamond)

	setActive(slot0_1.maskTF, not slot7)
	setActive(slot0_1.hotTF, false)
	setActive(slot0_1.newTF, slot1:IsNew() and slot7)

	slot10, slot11 = slot1:inTime()
	slot13 = slot1
	slot13 = slot1.isTimeLimit(slot13) and slot10

	if slot13 then
		slot0_1:UpdateCountdown(slot11)
	else
		slot0_1:DestoryTimer()

		slot0_1.countDownTm.text = ""
	end

	setActive(slot0_1.timerTr, slot13)
	slot0_1:UpdateSkinType()
end

slot0.UpdateSkinType = function(slot0)
	if IsNil(slot0.skinMark) then
		return
	end

	setActive(slot0.skinMark, Goods.ExistFurniture(Goods.FurnitureId2Id(slot0.furniture.id)))
end

slot0.UpdateCountdown = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = pg.TimeMgr.GetInstance()

	slot0_1:DestoryTimer()

	slot3_1 = slot2_1:Table2ServerTime(slot1)
	slot0_1.prevStr = ""
	slot0_1.updateTimer = Timer.New(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5
		slot0 = ""
		slot1 = slot2_1:GetServerTime()

		if slot3_1 < slot1 then
			slot0_1.countDownTm.text = ""

			setActive(slot0_1.timerTr, false)
			slot0_1:DestoryTimer()

			return
		end

		slot2 = slot3_1 - slot1

		if slot2 < 0 then
			slot2 = 0
		end

		slot3 = math.floor(slot2 / 86400)

		if slot3 > 0 then
			slot0 = slot3 .. i18n("word_date")
		else
			slot4 = math.floor(slot2 / 3600)

			if slot4 > 0 then
				slot0 = slot4 .. i18n("word_hour")
			else
				slot5 = math.floor(slot2 / 60)
				slot0 = slot5 > 0 and slot5 .. i18n("word_minute") or slot2 .. i18n("word_second")
			end
		end

		if slot0 ~= slot0_1.prevStr then
			slot0_1.prevStr = slot0
			slot0_1.countDownTm.text = slot0
		end
	end, 1, -1)

	slot0_1.updateTimer:Start()
	slot0_1.updateTimer.func()
end

slot0.DestoryTimer = function(slot0)
	if slot0.updateTimer then
		slot0.updateTimer:Stop()

		slot0.updateTimer = nil
	end
end

slot0.Clear = function(slot0)
	slot0:DestoryTimer()
end

return slot0
