local slot2, slot0_0, slot1_0, slot3_0, slot4_0
slot0_0 = class("CgSkinShopLayer", import("...base.BaseUI"))
slot1_0 = 2
slot2 = 1
slot3_0 = 2
slot4_0 = {
	["2"] = "spine"
}

slot0_0.getResource = function(slot0)
	local slot1, slot2
	if not slot0.commodities or #slot0.commodities == 0 then
		slot0:GetAllCommodities()
	end

	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.commodities) do
		for slot12, slot13 in ipairs(slot7:GetResource()) do
			table.insert(slot1, slot13)
		end
	end

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), slot2, slot1))
end

slot0_0.getUIName = function(slot0)
	return "CgSkinShopUI"
end

slot0_0.init = function(slot0)
	slot0:GetAllCommodities()
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.charContainer = slot1:Find("charContainer")
	slot1 = slot0_1._tf
	slot0_1.paintingTF = slot1:Find("painting/paint")
	slot1 = slot0_1._tf
	slot0_1.adapt = slot1:Find("adapt")
	slot1 = slot0_1.adapt
	slot0_1.top = slot1:Find("top")
	slot1 = slot0_1.adapt
	slot0_1.bottom = slot1:Find("bottom")
	slot1 = slot0_1.adapt
	slot0_1.limitTimeTf = slot1:Find("top/title/limit_time/Text")
	slot1 = slot0_1.adapt
	slot0_1.scrollrectTf = slot1:Find("bottom/scroll/content")
	slot1 = slot0_1.adapt
	slot1 = slot1:Find("bottom/scroll/content")
	slot0_1.scrollrect = slot1:GetComponent("LScrollRect")
	slot1 = slot0_1._tf
	slot0_1.spBg = slot1:Find("painting/paintBg/spinePainting")
	slot1 = slot0_1._tf
	slot0_1.spTF = slot1:Find("painting/paint/spinePainting")
	slot1 = slot0_1.adapt
	slot0_1.hideUITg = slot1:Find("right/hideUITg")
	slot1 = slot0_1.adapt
	slot0_1.tag = slot1:Find("right/functionsAndTags/tags/tag")
	slot1 = slot0_1.adapt
	slot0_1.btns = slot1:Find("right/price/btns")
	slot2 = slot0_1.adapt

	setText(slot2:Find("right/price/btns/goumai_button/Text"), i18n("shop_new_purchase"))

	slot2 = slot0_1.adapt

	setText(slot2:Find("right/price/btns/yigoumai_button/Text"), i18n("shop_new_purchased"))

	slot3 = slot0_1.adapt

	onButton(slot0_1, slot3:Find("right/price/btns/goumai_button"), function ()
		if slot0_1.selectedId then
			pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
				shopId = slot0_1.selectedId
			})
		end
	end, SFX_CONFIRM)
	onToggle(slot0_1, slot0_1.hideUITg, function (slot0)
		setActive(slot0_1.top, not slot0)
		setActive(slot0_1.bottom, not slot0)
		setActive(slot0_1.btns, not slot0)
		setText(slot0_1.adapt:Find("top/title/skin_name_mask/skin_name"), slot0_1.showingCommodity:getCgConfig("name_illustration"))
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not slot0)
	end, SFX_PANEL)
	onDelayTick(function ()
		local slot0
		slot0 = {}

		table.insert(slot0, function (slot0)
			slot0_1:CheckDownloadSkinList(slot0)
		end)
		seriesAsync(slot0, function ()
			slot0_1:SetSkinScroll()
			slot0_1:Refresh(true)
		end)
	end, 0.001)
end

slot0_0.GetAllCommodities = function(slot0)
	local slot6, slot7
	slot0.commodities = {}
	slot1 = ipairs
	slot2 = pg.ship_skin_illustration.all or {}

	for slot4, slot5 in slot1(slot2) do
		slot6 = pg.ship_skin_illustration[slot5]

		if slot6 and slot6.pay_id > 0 then
			slot7 = pg.pay_data_display[slot6.pay_id]

			if slot7 then
				slot8, slot9 = pg.TimeMgr.GetInstance():inTime(slot7.time)

				if slot8 then
					table.insert(slot0.commodities, CgShopInfo.New(slot7, slot6))
				end
			end
		end
	end
end

slot0_0.SetSkinScroll = function(slot0_1)
	slot0_1.scrollrect.isNewLoadingMethod = true

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.scrollrect.enabled = true
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = NewShopCgCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if not slot2_1.commodity then
			return
		end

		if slot0_1.selectedId == slot2_1.commodity.id then
			return
		end

		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(false)
		end

		slot0_1.selectedId = slot2_1.commodity.id

		slot2_1:UpdateSelected(true)
		slot0_1:UpdateMainView(slot2_1.commodity)

		slot0_1.pendingSelectId = slot0_1.selectedId
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]

	if not slot4 then
		return
	end

	slot3:Update(slot4, slot0.selectedId == slot4.id)

	if slot0.pendingSelectId and slot0.pendingSelectId == slot4.id then
		slot0.pendingSelectId = nil

		triggerButton(slot3._go)
	end

	if slot0.triggerFirstCard and slot1 == 0 then
		slot0.triggerFirstCard = false

		triggerButton(slot3._go)
	end
end

slot0_0.GetCardByCommodityId = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.commodity and slot6.commodity.id == slot1 then
			return slot6
		end
	end

	return nil
end

slot0_0.UpdateMainView = function(slot0, slot1)
	local slot2
	if slot1 then
		slot0.cgId = slot1.id
		slot0.showingCommodity = slot1
	elseif not slot0.showingCommodity then
		return
	end

	slot1 = slot0.showingCommodity

	slot0:FlushTimeLimit(slot1)
	slot0:FlushPainting(slot1)
	slot0:FlushPrice(slot1)
	slot0:FlushObtainBtn(slot1)
	slot0:FlushName(slot1)
	slot0:FlushTag(slot1)

	slot2 = slot0:GetCardByCommodityId(slot1.id)

	if slot2 then
		slot2:Update(slot1, true)
	end
end

slot0_0.FlushTag = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot4_0[tostring(slot1_1:getCgConfig("tag"))]

	if not slot2 then
		setActive(slot0_1.tag, false)

		return
	end

	LoadSpriteAtlasAsync("SkinIcon", "type_" .. slot2, function (slot0)
		if slot0_1._isExit or IsNil(slot0_1.tag) or not slot0_1.showingCommodity then
			return
		end

		if slot0_1.showingCommodity:getCgConfig("id") ~= slot1_1:getCgConfig("id") then
			return
		end

		slot0_1.tag:GetComponent(typeof(Image)).sprite = slot0

		setActive(slot0_1.tag, true)
	end)
end

slot0_0.FlushTimeLimit = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = false
	slot3 = nil
	slot4, slot5 = pg.TimeMgr.GetInstance():inTime(slot1:getPayConfig("time"))
	slot2 = slot5

	if slot2 then
		local slot6_1
		slot6_1 = pg.TimeMgr.GetInstance()
		slot6_1 = slot6_1:Table2ServerTime(slot5)

		slot3 = function()
			return skinCommdityTimeStamp(slot6_1)
		end
	end

	setActive(slot0.top:Find("title/limit_time"), slot2)
	slot0:ClearTimer()

	if slot2 then
		slot0:AddTimer(slot3)
	end
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		setText(slot0_1.limitTimeTf, slot1_1())
	end, 1, -1)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0_0.ClearTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.FlushPainting = function(slot0_1, slot1)
	local slot3, slot6, slot7, slot2_1, slot4_1
	slot0_1:clearPainting()

	slot2_1 = slot1:getCgConfig("painting")
	slot3 = slot1:getCgConfig("tag")
	slot4_1 = slot1:getCgConfig("shop_offset")

	if checkABExist("spinepainting/" .. slot2_1) and slot1_0 == slot3_0 then
		slot6 = SpinePainting.GenerateData({
			ship = VirtualCgCharShip.New(slot1:getCgConfig("id")),
			position = Vector3(0, 0, 0),
			parent = slot0_1.spTF,
			effectParent = slot0_1.spBg
		})
		slot0_1.loadingPaintingName = slot2_1
		slot7 = pg.UIMgr.GetInstance()

		slot7:LoadingOn()
		SpinePainting.New(slot6, function (slot0)
			pg.UIMgr.GetInstance():LoadingOff()

			if slot0_1._isExit or slot0_1.loadingPaintingName ~= slot2_1 then
				slot0:Dispose()

				return
			end

			slot0_1.loadingPaintingName = nil
			slot0_1.spinePainting = slot0
			slot0_1.paintingName = slot2_1
			slot0_1.loadPaintingTF = slot0:GetSpineTransform()

			if slot4_1 and #slot4_1 >= 3 then
				slot0_1.loadPaintingTF.anchoredPosition = Vector2(slot4_1[1], slot4_1[2])
				slot0_1.loadPaintingTF.localScale = Vector3(slot4_1[3], slot4_1[3], slot4_1[3])
			end

			slot0:SetShopHx(true)
		end)
	else
		local slot5_1
		slot5_1 = findTF(slot0_1.paintingTF, "fitter")
		slot6 = GetOrAddComponent(slot5_1, "PaintingScaler")
		slot6.FrameName = "chuanwu"
		slot6.Tween = 1
		slot0_1.loadingPaintingName = slot2_1
		slot7 = pg.UIMgr.GetInstance()

		slot7:LoadingOn()

		slot7 = PoolMgr.GetInstance()

		slot7:GetPainting(slot2_1, true, function (slot0)
			pg.UIMgr.GetInstance():LoadingOff()

			if slot0_1._isExit or IsNil(slot5_1) or slot0_1.loadingPaintingName ~= slot2_1 then
				PoolMgr.GetInstance():ReturnPainting(slot2_1, slot0)

				return
			end

			slot0_1.loadingPaintingName = nil

			setParent(slot0, slot5_1, false)

			slot0_1.paintingName = slot2_1
			slot0_1._meshPaintingGO = slot0
		end)
	end
end

slot0_0.clearPainting = function(slot0)
	if slot0._meshPaintingGO then
		if slot0.paintingName and not IsNil(slot0._meshPaintingGO) then
			PoolMgr.GetInstance():ReturnPainting(slot0.paintingName, slot0._meshPaintingGO)
		end

		slot0._meshPaintingGO = nil
	end

	if slot0.spinePainting then
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end

	slot0.paintingName = nil
end

slot0_0.FlushPrice = function(slot0, slot1)
	setText(slot0.adapt:Find("right/price/btns/goumai_button/consume/Text"), GetMoneySymbol() .. GetChargePrice(slot1:getPayConfig("money")))
end

slot0_0.FlushObtainBtn = function(slot0, slot1)
	slot5 = getProxy(PlayerProxy):getRawData():ExistCgId(slot1:getCgConfig("id"))

	if slot1:getBuyCount() == 0 and not slot5 then
		setActive(slot0.adapt:Find("right/price/btns/goumai_button"), true)
		setActive(slot0.adapt:Find("right/price/btns/yigoumai_button"), false)
	else
		setActive(slot0.adapt:Find("right/price/btns/goumai_button"), false)
		setActive(slot0.adapt:Find("right/price/btns/yigoumai_button"), true)
	end
end

slot0_0.FlushName = function(slot0, slot1)
	setText(slot0.adapt:Find("top/title/skin_name_mask/skin_name"), slot1:getCgConfig("name_illustration"))
	setScrollText(slot0.adapt:Find("top/title/name_mask/name"), ShipGroup.getDefaultShipConfig(slot1:getCgConfig("ship_id")).name)
end

slot0_0.Refresh = function(slot0, slot1)
	slot0.displays = {}
	slot0.cards = {}

	slot0:updateCommodityBuyCount()

	for slot5, slot6 in ipairs(slot0.commodities) do
		table.insert(slot0.displays, slot6)
	end

	setActive(slot0.scrollrectTf, false)

	if not (#slot0.displays == 0) then
		if slot1 then
			slot0.triggerFirstCard = true

			slot0.scrollrect:SetTotalCount(#slot0.displays, 0)
		else
			slot0.scrollrect:SetTotalCount(#slot0.displays)
		end
	end

	setActive(slot0.scrollrectTf, true)
end

slot0_0.updateCommodityBuyCount = function(slot0)
	local slot1
	slot1 = getProxy(ShopsProxy):getChargedList()

	for slot5, slot6 in ipairs(slot0.commodities) do
		if slot1 and slot1[slot6.id] then
			slot6:setBuyCount(slot1[slot6.id].buyCount)
		end
	end
end

slot0_0.CheckDownloadSkinList = function(slot0, slot1)
	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = {},
		finishFunc = slot1
	})
end

slot0_0.ClearCards = function(slot0)
	if not slot0.cards then
		return
	end

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(slot0_0.ON_HOME)
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	slot0:ClearTimer()
	slot0:ClearCards()
	slot0:clearPainting()
	ClearLScrollrect(slot0.scrollrect)

	slot0._isExit = true
end

return slot0_0
