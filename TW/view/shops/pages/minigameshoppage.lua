local slot0_0
slot0_0 = class("MiniGameShopPage", import(".BaseShopPage"))

slot0_0.CanOpen = function(slot0, slot1, slot2)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(slot2.level, "GameHallMediator")
end

slot0_0.CustomInit = function(slot0)
	slot0.purchaseWindow = MiniGameShopPurchasePanel.New(slot0._tf, slot0.event)
	slot0.multiWindow = MiniGameShopMultiWindow.New(slot0._tf, slot0.event)
end

slot0_0.OnSetUp = function(slot0)
	slot0:RefreshResItemList()
	slot0:RemoveTimer()
	slot0:AddTimer()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveTimer()
end

slot0_0.GetResDataList = function(slot0)
	return slot0.shop:GetResList()
end

slot0_0.OnUpdateAll = function(slot0)
	slot0:InitCommodities()
	slot0:OnSetUp()

	if slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:ExecuteAction("Hide")
	end

	if slot0.multiWindow:isShowing() then
		slot0.multiWindow:ExecuteAction("Hide")
	end
end

slot0_0.OnUpdateCommodity = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.goodsVO.id == slot1.id then
			slot2 = slot7

			break
		end
	end

	if slot2 then
		slot2:update(slot1)
	end
end

slot0_0.RefreshUI = function(slot0)
	setActive(slot0.tipTextGo, true)
	setActive(slot0.helpBtn, false)
	setActive(slot0.resolveBtn, false)
	setActive(slot0.refreshBtn, false)
	setText(slot0.tipText, i18n("game_ticket_current_month") .. getProxy(GameRoomProxy):getMonthlyTicket() .. "/" .. pg.gameset.game_ticket_month.key_value)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = MiniGameGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		if not slot2_1.goodsVO:CanPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		slot0_1:OnClickCommodity(slot2_1.goodsVO)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:update(slot0.displays[slot1 + 1])
end

slot0_0.OnClickCommodity = function(slot0_1, slot1)
	local slot4, slot2_1
	slot2_1 = slot1

	if slot2_1:Selectable() then
		slot0_1.purchaseWindow:ExecuteAction("Show", {
			id = slot2_1.id,
			count = slot2_1:GetMaxCnt(),
			type = slot2_1:getConfig("type"),
			price = slot2_1:getConfig("price"),
			displays = slot2_1:getConfig("goods"),
			num = slot2_1:getConfig("num"),
			confirm = function (slot0, slot1)
				slot0_1:emit(NewShopMainMediator.ON_MINI_GAME_SHOP_BUY, {
					id = slot0,
					list = slot1
				})
			end
		})
	elseif slot2_1:getConfig("goods_type") == 1 then
		if slot2_1:GetLimit() > 1 then
			slot4 = slot0_1.multiWindow

			slot4:ExecuteAction("Show", slot2_1, function (slot0)
				local slot1
				if not slot2_1:CanPurchaseCnt(slot0) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

					return
				end

				slot1 = {}

				table.insert(slot1, {
					num = slot0,
					id = slot2_1:getConfig("goods")[1]
				})
				slot0_1:emit(NewShopMainMediator.ON_MINI_GAME_SHOP_BUY, {
					id = slot2_1.id,
					list = slot1
				})
			end)
		else
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				yesText = "text_exchange",
				content = i18n("guild_shop_exchange_tip"),
				onYes = function ()
					local slot0, slot1
					if not slot2_1:CanPurchase() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

						return
					end

					slot0 = {}
					slot1 = slot2_1:GetFirstDropId()

					for slot5 = 1, #slot1 do
						table.insert(slot0, {
							num = 1,
							id = slot1[slot5]
						})
					end

					slot0_1:emit(NewShopMainMediator.ON_MINI_GAME_SHOP_BUY, {
						id = slot2_1.id,
						list = slot0
					})
				end
			})
		end
	end
end

slot0_0.AddTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = tonumber(os.date("%d", pg.TimeMgr.GetInstance():GetServerTime()))

		if not slot0_1.flush and slot0_1.day and slot0_1.day == slot0 then
			slot0_1:emit(NewShopMainMediator.ON_MINI_GAME_SHOP_FLUSH)

			slot0_1.flush = true
		end

		slot0_1.day = slot0
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:ExecuteAction("Hide")
	end

	if slot0.multiWindow:isShowing() then
		slot0.multiWindow:ExecuteAction("Hide")
	end

	slot0:RemoveTimer()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
