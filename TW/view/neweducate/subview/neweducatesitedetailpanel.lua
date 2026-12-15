local slot0_0
slot0_0 = class("NewEducateSiteDetailPanel", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewEducateSiteDetailPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.rootTF = slot0._tf:Find("root")
	slot0.shopTF = slot0.rootTF:Find("shop")
	slot1 = slot0.shopTF:Find("goods/content")
	slot0.goodsUIList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot0.shopRefreshTF = slot0.shopTF:Find("refresh")
	slot0.normalTF = slot0.rootTF:Find("normal")
	slot0.titleTF = slot0.normalTF:Find("title/Text")
	slot0.picTF = slot0.normalTF:Find("content/icon_bg/icon_mask/icon")
	slot0.nameTF = slot0.normalTF:Find("content/name")
	slot0.descTF = slot0.normalTF:Find("content/desc_view/mask/desc")
	slot2 = slot0.normalTF
	slot0.enterTF = slot2:Find("options/enter")

	setScrollText(slot0.normalTF:Find("options/exit/mask/Text"), i18n("child2_site_exit"))

	slot0.imageColorTFs = {
		slot0.normalTF:Find("title"),
		slot0.normalTF:Find("line"),
		slot0.normalTF:Find("content/azurlane"),
		slot0.normalTF:Find("content/name/Image")
	}
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1.rootTF

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1.shopTF

	onButton(slot0_1, slot3:Find("close_btn"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1.normalTF

	onButton(slot0_1, slot3:Find("close_btn"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1.normalTF

	onButton(slot0_1, slot3:Find("options/exit"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shopRefreshTF, function ()
		slot0_1:emit(NewEducateMapMediator.ON_REFRESH_SHOP)
	end, SFX_PANEL)

	slot1 = slot0_1.goodsUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateGoodsItem(slot1, slot2)
		end
	end)

	slot0_1.shopRefreshCost = pg.gameset.child2_shop_refresh_price.key_value
	slot0_1.shopRefreshSellCnt = pg.gameset.child2_shop_refresh_count.key_value
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.siteId = slot1

	slot0:Flush()
end

slot0_0.Flush = function(slot0)
	local slot1
	slot1 = pg.child2_site_display[slot0.siteId]

	if slot1.type == NewEducateConst.SITE_TYPE.SHOP then
		setText(slot0.shopTF:Find("title"), slot1.title)
		setText(slot0.shopRefreshTF:Find("cost/Text"), slot0.shopRefreshCost)
		slot0:ShowShop()
	else
		slot0:ShowNormal(slot1)
	end
end

slot0_0.UpdateCost = function(slot0, slot1, slot2)
	LoadImageSpriteAsync("neweducateicon/" .. NewEducateHelper.GetDropConfig(slot2).icon, "", slot1:Find("Image"))
	setText(slot1:Find("Text"), "-" .. slot2.number)
end

slot0_0.ShowNormal = function(slot0_1, slot1_1)
	local slot3, slot7, slot2_1, slot4_1, slot5_1, slot6_1
	setActive(slot0_1.shopTF, false)
	setActive(slot0_1.normalTF, true)
	setText(slot0_1.titleTF, slot1_1.title)
	LoadImageSpriteAsync("neweducateicon/" .. slot1_1.banner, "", slot0_1.picTF, true)
	setText(slot0_1.nameTF, slot1_1.title)
	setText(slot0_1.descTF, slot1_1.desc)

	slot2_1, slot3 = NewEducateHelper.GetSiteColors(slot1_1.id)

	setTextColor(slot0_1.nameTF, slot3)
	underscore.each(slot0_1.imageColorTFs, function (slot0)
		setImageColor(slot0, slot2_1)
	end)

	slot4_1 = {}
	slot5_1 = ""

	slot6_1 = function()
	end

	switch(slot1_1.type, {
		[NewEducateConst.SITE_TYPE.WORK] = function ()
			local slot1_2
			slot1_2 = pg.child2_site_normal[slot0_1.contextData.char:GetNormalIdByType(NewEducateConst.SITE_NORMAL_TYPE.WORK)]
			slot5_1 = slot1_2.title
			slot4_1 = NewEducateHelper.Config2Drop(slot1_2.cost)

			slot6_1 = function()
				slot0_1:emit(NewEducateMapMediator.ON_SITE_NORMAL, slot1_2.id)
			end
		end,
		[NewEducateConst.SITE_TYPE.TRAVEL] = function ()
			local slot1_2
			slot1_2 = pg.child2_site_normal[slot0_1.contextData.char:GetNormalIdByType(NewEducateConst.SITE_NORMAL_TYPE.TRAVEL)]
			slot5_1 = slot1_2.title
			slot4_1 = NewEducateHelper.Config2Drop(slot1_2.cost)

			slot6_1 = function()
				slot0_1:emit(NewEducateMapMediator.ON_SITE_NORMAL, slot1_2.id)
			end
		end,
		[NewEducateConst.SITE_TYPE.SHIP] = function ()
			local slot0_2
			slot0_2 = pg.child2_site_character[slot1_1.param]
			slot5_1 = slot0_2.option_name
			slot4_1 = NewEducateHelper.Config2Drop(slot0_2.cost)

			slot6_1 = function()
				slot0_1:emit(NewEducateMapMediator.ON_SITE_SHIP, slot0_2.id)
			end
		end,
		[NewEducateConst.SITE_TYPE.EVENT] = function ()
			local slot0_2
			slot0_2 = pg.child2_site_event_group[slot1_1.param]
			slot5_1 = slot0_2.option_word
			slot4_1 = NewEducateHelper.Config2Drop(slot0_2.event_cost)

			slot6_1 = function()
				slot0_1:emit(NewEducateMapMediator.ON_SITE_EVENT, slot0_2.id)
			end
		end
	})
	setScrollText(slot0_1.enterTF:Find("mask/Text"), slot5_1)
	slot0_1:UpdateCost(slot0_1.enterTF:Find("cost"), slot4_1)

	slot4_1.operator = ">="
	slot7 = not slot0_1.contextData.char:IsMatch(slot4_1)

	setImageColor(slot0_1.enterTF, Color.NewHex(slot7 and "C8CAD5" or "FFFFFF"))
	setTextColor(slot0_1.enterTF:Find("mask/Text"), Color.NewHex(slot7 and "717171" or "393A3C"))

	if not slot7 then
		onButton(slot0_1, slot0_1.enterTF, function ()
			slot6_1()
			slot0_1:Hide(true)
		end, SFX_PANEL)
	else
		removeOnButton(slot0_1.enterTF)
	end
end

slot0_0.ShowShop = function(slot0)
	slot0.discountInfos = slot0.contextData.char:GetGoodsDiscountInfos()
	slot1 = slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP)
	slot0.goods = slot1:GetGoodList()

	table.sort(slot0.goods, CompareFuncs({
		function (slot0)
			slot1 = pg.child2_shop[slot0.id].limit_num

			return slot0:GetRemainCnt() > 0 and 0 or 1
		end,
		function (slot0)
			return slot0:IsLimitCnt() and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))
	setActive(slot0.shopTF, true)
	setActive(slot0.normalTF, false)
	slot0.goodsUIList:align(#slot0.goods)
	slot0:UpdateShopRefreshInfos(slot1:GetRefreshShopCnt())
end

slot0_0.UpdateShopRefreshInfos = function(slot0, slot1)
	local slot2
	slot2 = slot0.contextData.char:GetResByType(NewEducateChar.RES_TYPE.REFRESH_SHOP)

	setText(slot0.shopRefreshTF:Find("Text"), slot2)
	setActive(slot0.shopRefreshTF, slot2 > 0 or slot1 < slot0.shopRefreshSellCnt)
	setActive(slot0.shopRefreshTF:Find("Text"), slot2 > 0)
	setActive(slot0.shopRefreshTF:Find("cost"), slot2 <= 0 and slot1 < slot0.shopRefreshSellCnt)
end

slot0_0.UpdateGoodsItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot3_1, slot6_1
	slot3_1 = slot0_1.goods[slot1 + 1]
	slot2.name = slot3_1.id

	LoadImageSpriteAsync("neweducateicon/" .. slot3_1:getConfig("icon"), "", slot2:Find("frame/icon"))
	setText(slot2:Find("name"), slot3_1:getConfig("name"))
	setText(slot2:Find("frame/count_bg/count"), "x" .. slot3_1:getConfig("goods_num"))
	setText(slot2:Find("desc"), slot3_1:getConfig("desc"))
	setActive(slot2:Find("limit_time"), slot3_1:IsLimitTime())
	setActive(slot2:Find("limit_cnt"), slot3_1:IsLimitCnt())

	if slot3_1:IsLimitCnt() then
		setText(slot2:Find("limit_cnt"), i18n("child2_shop_limit_cnt") .. slot3_1:GetRemainCnt() .. "/" .. slot3_1:GetLimitCnt())
	end

	slot4 = slot3_1:GetRemainCnt() <= 0

	setActive(slot2:Find("sold_out"), slot4)

	slot5 = slot3_1:GetCostCondition()
	slot6_1 = slot3_1:GetCostWithBenefit(slot0_1.discountInfos)

	setText(slot2:Find("price"), slot5.number .. (slot6_1.number ~= slot5.number and "(" .. slot6_1.number .. ")" or ""))

	if slot4 then
		removeOnButton(slot2)
	else
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(NewEducateBaseUI.ON_SHOP, {
				shopId = slot3_1.id,
				price = slot6_1.number,
				onBuy = function ()
					slot0_1:OnClickBuy(slot3_1)
				end
			})
		end, SFX_PANEL)
	end
end

slot0_0.SendBuyProto = function(slot0, slot1)
	slot0:emit(NewEducateMapMediator.ON_SHOPPING, slot1.id)
end

slot0_0.OnClickBuy = function(slot0, slot1)
	local slot2
	slot2 = slot1:getConfig("goods_type")

	if slot2 == NewEducateGoods.TYPE.BENEFIT then
		slot0:ClickBenefitGood(slot1)
	elseif slot2 == NewEducateGoods.TYPE.RES then
		slot0:ClickResGood(slot1)
	elseif slot2 == NewEducateGoods.TYPE.UP_ENTRY then
		existCall(slot0.contextData.onClickUpEntryGood, slot1)
	else
		slot0:SendBuyProto(slot1)
	end
end

slot0_0.ClickBenefitGood = function(slot0_1, slot1_1)
	local slot2, slot3, slot4
	slot2 = {}
	slot3 = slot1_1:getConfig("goods_id")
	slot4 = slot0_1.contextData.char:GetStatus(slot1_1:getConfig("goods_id"))

	if slot4 and slot4:getConfig("is_tip") == 0 then
		local slot5_1, slot6_1
		slot5_1 = slot4:GetEndRound() - slot0_1.contextData.char:GetRoundData().round
		slot6_1 = slot4:getConfig("during_time") == -1 and "child2_shop_benefit_sure2" or "child2_shop_benefit_sure"

		table.insert(slot2, function (slot0)
			slot0_1:emit(NewEducateBaseUI.ON_BOX, {
				content = i18n(slot6_1, slot5_1),
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:SendBuyProto(slot1_1)
	end)
end

slot0_0.ClickResGood = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = {}
	slot3 = slot0_1.contextData.char:GetResIdByType(NewEducateChar.RES_TYPE.ACTION)

	if slot1_1:getConfig("goods_id") == slot3 and pg.child2_resource[slot3].max_value < slot0_1.contextData.char:GetPoint(slot3) + slot1_1:getConfig("goods_num") then
		table.insert(slot2, function (slot0)
			slot0_1:emit(NewEducateBaseUI.ON_BOX, {
				content = i18n("child2_shop_point_sure"),
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:SendBuyProto(slot1_1)
	end)
end

slot0_0.FlushShop = function(slot0)
	slot0:ShowShop()
end

slot0_0.Hide = function(slot0, slot1)
	if not slot1 then
		existCall(slot0.contextData.onHide)
	end

	slot0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
