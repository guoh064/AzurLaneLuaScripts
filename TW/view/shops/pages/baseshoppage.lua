local slot0_0
slot0_0 = class("BaseShopPage", import("...base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot2)
	slot0:attach(slot1)

	slot0.event = slot1.event

	slot0:CustomInit()
end

slot0_0.init = function(slot0)
	slot0.canvasGroup = slot0._go:GetComponent(typeof(CanvasGroup))
	slot0.lScrollrect = GetComponent(slot0._tf:Find("scroll"), "LScrollRect")
	slot0.scrollbar = slot0._tf:Find("scroll/Scrollbar")
	slot0.tipTextGo = slot0._tf:Find("bg/tipBg")
	slot0.tipText = slot0._tf:Find("bg/tipBg/tipText"):GetComponent(typeof(Text))
	slot0.helpBtn = slot0._tf:Find("bg/resList/helpBtn")
	slot0.refreshBtn = slot0._tf:Find("timeBtn")
	slot0.timerText = slot0._tf:Find("timeBtn/Text"):GetComponent(typeof(Text))
	slot0.resolveBtn = slot0._tf:Find("resolveBtn")

	setText(slot0._tf:Find("resolveBtn/Text"), i18n("shop_fragment_resolve"))
end

slot0_0.CustomInit = function(slot0)
end

slot0_0.SetShop = function(slot0, slot1)
	slot0.shop = slot1
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0:OnUpdatePlayer()
end

slot0_0.SetItems = function(slot0, slot1)
	slot0.items = slot1

	slot0:OnUpdateItems()
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3)
	slot0:SetShop(slot1)
	slot0:Show()
	slot0:SetPlayer(slot2)
	slot0:SetItems(slot3)
	slot0:InitCommodities()
	slot0:OnSetUp()
	slot0:SetPainting()
	slot0:RefreshUI()
end

slot0_0.InitCommodities = function(slot0)
	local slot1
	slot1 = slot0.shop:GetCommodities()
	slot0.cards = {}
	slot0.displays = slot1
	slot0.lScrollrect.enabled = true

	slot0.lScrollrect:SetTotalCount(#slot0.displays, 0)
end

slot0_0.RefreshUI = function(slot0)
	setActive(slot0.tipTextGo, false)
	setActive(slot0.helpBtn, false)
	setActive(slot0.resolveBtn, false)
	setActive(slot0.refreshBtn, false)
end

slot0_0.Show = function(slot0_1)
	slot0_1.lScrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.lScrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.canvasGroup.alpha = 1
	slot0_1.canvasGroup.blocksRaycasts = true

	slot0_1:PlayBGM()
end

slot0_0.Hide = function(slot0)
	slot0:StopBGM()

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.displays = {}
	slot0.cards = {}

	ClearLScrollrect(slot0.lScrollrect)

	slot0.canvasGroup.alpha = 0
	slot0.canvasGroup.blocksRaycasts = false
end

slot0_0.GetResDataList = function(slot0)
	return {}
end

slot0_0.RefreshResItemList = function(slot0)
	slot0.parent:RefreshResItemList(slot0:GetResDataList() or {})
end

slot0_0.OnDestroy = function(slot0)
	slot0:detach()
end

slot0_0.SetPainting = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1, slot2, slot3 = slot0_1:GetPaintingName()

	if slot0_1.contextData.paintingView.name ~= slot1 then
		slot4 = slot0_1.contextData.paintingView

		slot4:Init(slot1, slot2, slot3, function ()
			local slot0, slot1, slot2
			slot0, slot1, slot2 = slot0_1:GetPaintingEnterVoice()

			slot0_1.contextData.paintingView:Chat(slot0, slot1, slot2, true)
		end, function ()
			local slot0, slot1, slot2
			slot0, slot1, slot2 = slot0_1:GetPaintingTouchVoice()

			slot0_1.contextData.paintingView:Chat(slot0, slot1, slot2, false)
		end)
	end
end

slot0_0.UpdateShop = function(slot0, slot1)
	slot0:SetShop(slot1)
	pg.MsgboxMgr.GetInstance():hide()

	if slot0.contextData.singleWindow:GetLoaded() and slot0.contextData.singleWindow:isShowing() then
		slot0.contextData.singleWindow:ExecuteAction("Close")
	end

	if slot0.contextData.multiWindow:GetLoaded() and slot0.contextData.multiWindow:isShowing() then
		slot0.contextData.multiWindow:ExecuteAction("Close")
	end

	slot0:OnUpdateAll()
end

slot0_0.UpdateCommodity = function(slot0, slot1, slot2)
	local slot3
	slot0:SetShop(slot1)

	slot3 = slot1:GetCommodityById(slot2)

	if DROP_TYPE_SHIP == slot3:getDropInfo().type then
		slot0:OnUpdateAll()
	else
		slot0:OnUpdateCommodity(slot3)
	end

	slot5, slot6, slot7 = nil

	if slot1:IsPurchaseAll() then
		slot5, slot6, slot7 = slot0:GetPaintingAllPurchaseVoice()
	else
		slot5, slot6, slot7 = slot0:GetPaintingCommodityUpdateVoice()
	end

	slot0.contextData.paintingView:Chat(slot5, slot6, slot7, true)
end

slot0_0.OnClickCommodity = function(slot0_1, slot1, slot2_1)
	local slot4, slot5, slot3_1
	slot3_1 = slot1:getDropInfo()

	if slot3_1.type == DROP_TYPE_VITEM and slot3_1:getConfig("virtual_type") == 22 then
		slot5 = getProxy(ActivityProxy):getActivityById(slot3_1:getConfig("link_id"))

		if not slot5 or slot5:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tip_build_ticket_exchange_expired", slot3_1:getName()))

			return
		end
	end

	slot4 = nil
	slot4 = (slot3_1.type ~= DROP_TYPE_EQUIPMENT_SKIN or slot0_1.contextData.singleWindowForESkin) and (slot1:getConfig("num_limit") ~= 1 and slot3_1.type ~= DROP_TYPE_SHIP and (not isa(slot1, QuotaCommodity) or slot1:GetLimitGoodCount() ~= 1) or slot0_1.contextData.singleWindow) and slot0_1.contextData.multiWindow

	slot4:ExecuteAction("Open", slot1, function (slot0_2, slot1_2, slot2_2)
		local slot3
		slot3 = {}

		if slot3_1.type == DROP_TYPE_SHIP or slot0_1.shop.type == ShopArgs.ShopActivity then
			table.insert(slot3, function (slot0)
				slot0_1:TipPurchase(slot0_2, slot1_2, slot2_2, slot0)
			end)
		else
			table.insert(slot3, function (slot0)
				if slot0_1:getSpecialRule(slot0_2) then
					slot0()
				end
			end)
		end

		table.insert(slot3, function (slot0)
			local slot1
			if not slot0_2:canPurchase() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

				return
			end

			slot1 = Drop.New({
				type = slot0_2:getConfig("resource_category"),
				id = slot0_2:getConfig("resource_type")
			})

			if slot1:getOwnedCount() < slot0_2:getConfig("resource_num") * slot1_2 then
				if not ItemTipPanel.ShowItemTip(slot0_2:getConfig("resource_category"), slot0_2:getConfig("resource_type")) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_x", slot1:getName()))
				end

				return
			end

			slot0()
		end)
		seriesAsync(slot3, function ()
			slot2_1(slot0_2, slot1_2)
		end)
	end)
end

slot0_0.TipPurchase = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = pg.MsgboxMgr.GetInstance()

	slot5:ShowMsgBox({
		content = i18n("pt_reconfirm", slot3 or "??"),
		onYes = slot4
	})
end

slot0_0.getSpecialRule = function(slot0, slot1)
	local slot2
	slot2 = slot1:getDropInfo()

	if slot2.type == DROP_TYPE_ITEM and slot0.shop.type == ShopArgs.ShopFragment and slot2:getConfig("type") == 7 and #slot2:getConfig("shiptrans_id") > 0 then
		local slot3_1
		slot3_1 = getProxy(BayProxy)

		if getProxy(BagProxy):getItemCountById(slot2.id) > 0 or underscore.any(slot2:getConfig("shiptrans_id"), function (slot0)
			return slot3_1:getConfigShipCount(slot0) > 0
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("special_transform_limit_reach"))

			return false
		end
	end

	return true
end

slot0_0.CanOpen = function(slot0, slot1, slot2)
	return true
end

slot0_0.GetPaintingName = function(slot0)
	return "buzhihuo_shop"
end

slot0_0.GetPaintingEnterVoice = function(slot0)
	slot2 = string.split(pg.navalacademy_shoppingstreet_template[1].words_enter, "|")
	slot3 = math.random(#slot2)

	return slot2[slot3], "enter_" .. slot3, false
end

slot0_0.GetPaintingCommodityUpdateVoice = function(slot0)
	slot2 = string.split(pg.navalacademy_shoppingstreet_template[1].words_buy, "|")
	slot3 = math.random(#slot2)

	return slot2[slot3], "buy_" .. slot3, false
end

slot0_0.GetPaintingAllPurchaseVoice = function(slot0)
	return nil, nil, nil
end

slot0_0.GetPaintingTouchVoice = function(slot0)
	slot2 = string.split(pg.navalacademy_shoppingstreet_template[1].words_touch, "|")
	slot3 = math.random(#slot2)

	return slot2[slot3], "touch_" .. slot3, false
end

slot0_0.GetBg = function(slot0, slot1)
end

slot0_0.OnSetUp = function(slot0)
end

slot0_0.getBGM = function(slot0)
	return nil
end

slot0_0.PlayBGM = function(slot0)
	local slot1, slot2
	slot1 = slot0:getBGM()
	slot2 = pg.voice_bgm[slot1]

	if slot1 and slot2 then
		pg.BgmMgr.GetInstance():Push(slot1, slot2.bgm)
	end
end

slot0_0.StopBGM = function(slot0)
	local slot1
	slot1 = slot0:getBGM()
	slot2 = pg.voice_bgm[slot1]

	if slot1 and slot2 then
		pg.BgmMgr.GetInstance():Pop(slot1)
	end
end

slot0_0.OnUpdateAll = function(slot0)
end

slot0_0.OnUpdateCommodity = function(slot0, slot1)
end

slot0_0.OnUpdatePlayer = function(slot0)
end

slot0_0.OnUpdateItems = function(slot0)
end

slot0_0.OnInitItem = function(slot0, slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
end

slot0_0.CanOpenPurchaseWindow = function(slot0, slot1)
	return slot1:canPurchase()
end

return slot0_0
