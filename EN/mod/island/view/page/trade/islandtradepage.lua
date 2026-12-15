local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("IslandTradePage", import("...base.IslandBasePage"))
slot0_0.OPEN_INVITE_PAGE = "IslandTradePage:OPEN_INVITE_PAGE"
slot0_0.OPEN_CONFIRM_PAGE = "IslandTradePage:OPEN_CONFIRM_PAGE"
slot0_0.MODE_SELL = 1
slot0_0.MODE_PURCHAS = 2
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4

slot0_0.getUIName = function(slot0)
	return "IslandTradeUI"
end

slot0_0.OnLoaded = function(slot0)
	local slot1
	slot0.closeBtn = slot0._tf:Find("adapt/top/closeBtn")
	slot0.helpBtn = slot0._tf:Find("adapt/top/help")
	slot0.itemCntTxt = slot0._tf:Find("adapt/shopPage/res/9900/Text"):GetComponent(typeof(Text))
	slot0.goldCntTxt = slot0._tf:Find("adapt/shopPage/res/1/Text"):GetComponent(typeof(Text))
	slot0.pageContainer = slot0._tf:Find("adapt/shopPage")
	slot0.pagesUIList = UIItemList.New(slot0._tf:Find("adapt/tags"), slot0._tf:Find("adapt/tags/1"))
	slot1 = slot0._tf:Find("adapt/shopPage/time/label")
	slot0.limitTxt = slot1:GetComponent(typeof(Text))
	slot0.pages = {
		[slot1_0] = IslandTradeProductListPage.New(slot0.pageContainer, slot0.event),
		[slot2_0] = IslandTradeProductList4SellPage.New(slot0.pageContainer, slot0.event),
		[slot3_0] = IslandTradePriceTrendPage.New(slot0.pageContainer, slot0.event),
		[slot4_0] = IslandTradeRankPage.New(slot0.pageContainer, slot0.event)
	}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.mode
		slot1 = ""

		if slot0 == IslandConst.TRADE_PURCHASE then
			slot1 = i18n("island_trade_help_1")
		elseif slot0 == IslandConst.TRADE_SELL then
			slot1 = i18n("island_trade_help_2")
		end

		assert(slot1)

		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot1
		})
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(slot0_0.OPEN_INVITE_PAGE, slot0.OnOpenInvitePage)
	slot0:AddListener(IslandTradegency.WEEK_NUM_UPDATE, slot0.OnWeekNumUpdate)
	slot0:AddListener(slot0_0.OPEN_CONFIRM_PAGE, slot0.OnOpenConfirmPage)
	slot0:AddListener(GAME.ISLAND_TRADE_DONE, slot0.OnTradeDone)
	slot0:AddListener(IslandTradegency.RESET_PRICE, slot0.OnReset)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(slot0_0.OPEN_INVITE_PAGE, slot0.OnOpenInvitePage)
	slot0:RemoveListener(IslandTradegency.WEEK_NUM_UPDATE, slot0.OnWeekNumUpdate)
	slot0:RemoveListener(slot0_0.OPEN_CONFIRM_PAGE, slot0.OnOpenConfirmPage)
	slot0:RemoveListener(GAME.ISLAND_TRADE_DONE, slot0.OnTradeDone)
	slot0:RemoveListener(IslandTradegency.RESET_PRICE, slot0.OnReset)
end

slot0_0.OnReset = function(slot0)
	slot0:Hide()
	pg.TipsMgr.GetInstance():ShowTips(i18n("island_trade_reset_label"))
end

slot0_0.OnTradeDone = function(slot0)
	slot0:UpdateResource()
	slot0:UpdateLimit()
end

slot0_0.OnOpenConfirmPage = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot4_1
	slot2 = slot0_1:GetIsland()
	slot3 = slot2:GetTradeAgency()
	slot4_1 = 0
	slot5 = 0

	if slot1_1 == IslandConst.TRADE_PURCHASE then
		slot4_1 = slot3:GetTodayPrice()
		slot5 = slot3:GetCanPurchaseCnt()
	elseif slot1_1 == IslandConst.TRADE_SELL then
		slot4_1 = slot3:GetTodaySellPrice()
		slot5 = slot3:GetCanSellCnt(slot2.id)
	end

	slot0_1:ShowMsgBox({
		type = IslandMsgBox.TYPE_TRADE_CONFRIM,
		mode = slot1_1,
		price = slot4_1,
		maxCnt = slot5,
		onYes = function (slot0)
			slot0_1:emit(IslandBaseMediator.TRADE_OP, slot1_1, slot0, slot4_1)
		end
	})
end

slot0_0.OnWeekNumUpdate = function(slot0)
	slot0:UpdateLimit()
end

slot0_0.OnOpenInvitePage = function(slot0)
	slot0:OpenPage(IslandTradeInvitePage)
end

slot0_0.OnShow = function(slot0, slot1)
	slot0.mode = slot1

	slot0:UpdateResource()
	slot0:InitPageSwitcher(slot1)
	slot0:UpdateLabels()
	slot0:UpdateLimit()
	slot0:UpdateTitle(slot1)
end

slot0_0.UpdateTitle = function(slot0, slot1)
	if slot1 == slot0_0.MODE_SELL then
		setText(slot0._tf:Find("adapt/toggles/tpl/shop2List/shop2Tpl/selected/name"), i18n("island_trade_sell_sub_label"))
		setText(slot0._tf:Find("adapt/toggles/tpl/shop1Tg/name"), i18n("island_trade_sell_sub_label"))
		setText(slot0._tf:Find("adapt/toggles/tpl/shop1Tg/name/en"), "SELL")
		setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_trade_title2"))
		setText(slot0._tf:Find("adapt/shopPage/time/Text"), i18n("island_trade_tip_label2"))
	elseif slot1 == slot0_0.MODE_PURCHAS then
		setText(slot0._tf:Find("adapt/toggles/tpl/shop2List/shop2Tpl/selected/name"), i18n("island_trade_purchase_sub_label"))
		setText(slot0._tf:Find("adapt/toggles/tpl/shop1Tg/name"), i18n("island_trade_purchase_sub_label"))
		setText(slot0._tf:Find("adapt/toggles/tpl/shop1Tg/name/en"), "PURCHASE")
		setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_trade_title"))
		setText(slot0._tf:Find("adapt/shopPage/time/Text"), i18n("island_trade_tip_label"))
	end
end

slot0_0.UpdateLabels = function(slot0, slot1)
	local slot2
	slot2 = slot0:IsSellMode(slot1) and i18n("island_trade_sell_sub_label")
	slot2 = slot2 or i18n("island_trade_purchase_sub_label")

	setText(slot0._tf:Find("adapt/toggles/tpl/shop1Tg/name"), slot2)
	setText(slot0._tf:Find("adapt/toggles/tpl/shop2List/shop2Tpl/selected/name"), slot2)
end

slot0_0.UpdateResource = function(slot0)
	slot2 = slot0:GetSelfIsland():GetInventoryAgency()
	slot0.itemCntTxt.text = slot2:GetOwnCount(IslandItem.PEARL_ID)
	slot0.goldCntTxt.text = slot2:GetOwnCount(IslandItem.GOLD_ID)
end

slot0_0.UpdateLimit = function(slot0)
	local slot2, slot3, slot5
	slot2 = slot0:GetSelfIsland():GetTradeAgency()

	if slot0.mode == slot0_0.MODE_PURCHAS or slot0:IsSelfIsland() then
		slot3 = slot2:GetWeekNumMax()
		slot0.limitTxt.text = i18n("island_trade_limit_label", slot3 - slot2:GetWeekNum() .. "/" .. slot3)

		if slot0.mode == slot0_0.MODE_SELL then
			slot0.limitTxt.text = ""
		end
	elseif slot0.mode == slot0_0.MODE_SELL then
		slot5 = slot2:GetSellLimitMax()
		slot0.limitTxt.text = i18n("island_trade_sell_tip_label", math.max(0, slot5 - slot2:GetSellLimit(slot0:GetIsland().id)) .. "/" .. slot5)
	end
end

slot0_0.IsSellMode = function(slot0, slot1)
	return slot1 == slot0_0.MODE_SELL
end

slot0_0.Page2Name = function(slot0, slot1)
	if not slot0_0.CH_NAMES then
		slot0_0.CH_NAMES = {
			[slot1_0] = i18n("island_trade_purchase_label"),
			[slot2_0] = i18n("island_trade_sell_label"),
			[slot3_0] = i18n("island_trade_trend_label"),
			[slot4_0] = i18n("island_trade_rank_label")
		}
	end

	return slot0_0.CH_NAMES[slot1]
end

slot0_0.InitPageSwitcher = function(slot0_1, slot1)
	local slot2_1
	if slot0_1:IsSellMode(slot1) then
		slot2_1 = {
			slot2_0,
			slot3_0,
			slot4_0
		}

		if not slot2_1 then
			slot2_1 = {
				slot1_0,
				slot3_0,
				slot4_0
			}
		end
	end

	slot0_1.pagesUIList:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2
			slot3_2 = slot2_1[slot1 + 1]
			slot4 = slot0_1:Page2Name(slot3_2)

			setText(slot2:Find("name"), slot4)
			setText(slot2:Find("selected/name"), slot4)

			slot5_2 = slot2:GetComponent(typeof(Animation))

			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1:SwitchPage(slot3_2)
				end

				if slot0 then
					slot5_2:Play("anim_IslandTradeUI_selected_in")
				else
					slot5_2:Play("anim_IslandTradeUI_selected_out")
				end
			end, SFX_PANEL)

			if slot1 == 0 then
				triggerToggle(slot2, true)
			end
		end
	end)
	slot0_1.pagesUIList:align(#slot2_1)
end

slot0_0.SwitchPage = function(slot0, slot1)
	if slot0.page then
		slot0.page:ExecuteAction("Hide")
	end

	slot2 = slot0.pages[slot1]

	slot2:ExecuteAction("Show", slot0:GetIsland(), slot0.mode)

	slot0.page = slot2
end

slot0_0.OnHide = function(slot0)
end

slot0_0.OnDestory = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()
	end

	slot0.pages = nil
end

return slot0_0
