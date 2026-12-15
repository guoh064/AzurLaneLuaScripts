local slot0_0
slot0_0 = class("IslandTradePriceTrendPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandTradePriceTrendUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uiPriceList = UIItemList.New(slot0._tf:Find("frame/prices"), slot0._tf:Find("frame/prices/tpl"))
	slot0.uiDateList = UIItemList.New(slot0._tf:Find("frame/date"), slot0._tf:Find("frame/date/tpl"))
	slot0.tpl = slot0._tf:Find("frame/tpl")
	slot0.dotContainer = slot0._tf:Find("frame/dots")
	slot0.dots = {}
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	slot0_0.super.Show(slot0_1)

	slot0_1.mode = slot2
	slot0_1.island = slot1

	slot0_1:InitPrices()
	slot0_1:InitDate()
	onNextTick(function ()
		slot0_1:UpdateCurve()
	end)
end

slot0_0.InitPrices = function(slot0_1)
	local slot2, slot1_1
	slot0_1.priceList = {}
	slot1_1 = pg.island_set.treasure_price_scale_y.key_value_varchar
	slot2 = slot0_1.uiPriceList

	slot2:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			setText(slot2:Find("Text"), slot3)
			table.insert(slot0_1.priceList, {
				slot3,
				slot2
			})
		end
	end)

	slot2 = slot0_1.uiPriceList

	slot2:align(#slot1_1)
	table.sort(slot0_1.priceList, function (slot0, slot1)
		return slot0[1] < slot1[1]
	end)
end

slot0_0.CollectDate = function(slot0)
	local slot2, slot3, slot4
	slot2 = GetZeroTime()

	if pg.TimeMgr.GetInstance():GetServerHour() <= 2 then
		slot2 = slot2 - 86400
	end

	slot3 = slot2 - 86400 + 10800
	slot4 = {}
	slot5 = 0

	for slot9 = 6, 1, -1 do
		if slot0.island:GetTradeAgency():ExistTrade(slot3 - slot9 * 86400) then
			slot5 = slot9

			break
		end
	end

	for slot9 = slot5, 1, -1 do
		table.insert(slot4, slot3 - slot9 * 86400)
	end

	table.insert(slot4, slot3)

	for slot9 = 1, 7 - #slot4 do
		table.insert(slot4, slot3 + slot9 * 86400)
	end

	return slot4
end

slot0_0.InitDate = function(slot0_1)
	local slot1_1
	slot0_1.dateList = {}
	slot1_1 = slot0_1:CollectDate()

	assert(#slot1_1 == 7)
	slot0_1.uiDateList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			setText(slot2:Find("Text"), pg.TimeMgr.GetInstance():STimeDescS(slot3, "%m.%d"))

			slot0_1.dateList[slot3] = slot2
		end
	end)
	slot0_1.uiDateList:align(#slot1_1)
end

slot0_0.UpdateCurve = function(slot0)
	local slot1, slot3, slot9, slot10, slot11, slot12
	eachChild(slot0.dotContainer, function (slot0)
		setActive(slot0, false)
	end)

	slot1 = slot0.island:GetTradeAgency()
	slot2 = nil

	if slot0.mode == IslandTradePage.MODE_SELL then
		slot2 = slot1:GetSellPriceTrend()
	elseif slot0.mode == IslandTradePage.MODE_PURCHAS then
		slot2 = slot1:GetPriceTrend()
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot0.dateList) do
		slot9 = slot2[slot7]

		if slot9 then
			slot10 = slot0:UpdateCurveItem(slot7, slot8, slot9)

			table.insert(slot3, {
				slot7,
				slot10
			})
		end
	end

	table.sort(slot3, function (slot0, slot1)
		return slot0[1] < slot1[1]
	end)

	slot4 = _.map(slot3, function (slot0)
		return slot0[2]
	end)

	for slot8, slot9 in ipairs(slot3) do
		slot11 = slot0.dots[slot9[1]]:Find("line")
		slot12 = slot3[slot8 + 1]

		if slot11 and slot12 and slot12[1] - slot9[1] == 86400 then
			slot11.sizeDelta = Vector2(4, Vector2.Distance(slot9[2].localPosition, slot12[2].localPosition))
			slot11.up = (slot12[2].position - slot9[2].position).normalized

			setActive(slot11, true)
		elseif slot11 then
			setActive(slot11, false)
		end
	end

	slot0:PlayDotAnimations(slot4)
end

slot0_0.PlayDotAnimations = function(slot0, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		onDelayTick(slot0, 0.33)
	end)

	for slot6, slot7_1 in ipairs(slot1) do
		setActive(slot7_1, false)
		table.insert(slot2, function (slot0)
			local slot1
			if IsNil(slot7_1) then
				return
			end

			setActive(slot7_1, true)

			slot1 = slot7_1:GetComponent("Animation")

			if not slot1 then
				return
			end

			slot1:Play("anim_IslandTradePriceTrendUI_res_tpl_in")
			onDelayTick(slot0, 0.33)
		end)
	end

	seriesAsync(slot2)
end

slot0_0.UpdateCurveItem = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0.dots[slot1]

	if not slot4 then
		slot4 = cloneTplTo(slot0.tpl, slot0.dotContainer)
		slot0.dots[slot1] = slot4
	end

	setActive(slot4, true)
	setLocalPosition(slot4, Vector3(slot0.dotContainer:InverseTransformPoint(slot2:Find("Text").position).x, slot0:GetPriceYScale(slot3), 0))
	setActive(slot4:Find("dot/current"), pg.TimeMgr.GetInstance():IsSameDay(slot1, pg.TimeMgr.GetInstance():GetServerTime()))

	return slot4
end

slot0_0.GetPriceYScale = function(slot0, slot1)
	local slot5, slot7
	slot4 = slot0.priceList[2][2].localPosition.y - slot0.priceList[1][2].localPosition.y
	slot5 = nil

	for slot9, slot10 in ipairs(slot0.priceList) do
		if slot10[1] <= slot1 then
			slot5 = slot9
		end
	end

	if not slot5 then
		return
	end

	slot6 = 0
	slot7 = 0

	if slot5 == #slot0.priceList then
		slot6 = slot0.priceList[slot5][1] + 1000
		slot7 = slot0.priceList[slot5][1]
	else
		slot6 = slot0.priceList[slot5 + 1][1]
		slot7 = slot0.priceList[slot5][1]
	end

	return slot0.dotContainer:InverseTransformPoint(slot0.priceList[slot5][2]:Find("Text").position).y + slot4 * (slot1 - slot7) / (slot6 - slot7)
end

return slot0_0
