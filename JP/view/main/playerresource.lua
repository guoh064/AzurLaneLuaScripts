local slot1, slot0_0
slot0_0 = class("PlayerResource", import("..base.BaseUI"))
slot1 = 12
slot0_0.GO_MALL = "PlayerResource:GO_MALL"

slot0_0.Ctor = function(slot0_1)
	local slot1
	slot0_0.super.Ctor(slot0_1)

	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("ResPanel", false, function (slot0)
		slot0.transform:SetParent(pg.UIMgr.GetInstance().UIMain.transform, false)
		slot0_1:onUILoaded(slot0)
	end)
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.oilAddBtn = slot0_1:findTF("oil")
	slot0_1.goldAddBtn = slot0_1:findTF("gold")
	slot0_1.gemAddBtn = slot0_1:findTF("gem")
	slot0_1.goldMax = slot0_1:findTF("gold/gold_max_value")
	slot0_1.goldValue = slot0_1:findTF("gold/gold_value")
	slot0_1.oilMax = slot0_1:findTF("oil/oil_max_value")
	slot0_1.oilValue = slot0_1:findTF("oil/oil_value")
	slot0_1.gemValue = slot0_1:findTF("gem/gem_value")
	slot1 = pg.shop_template

	onButton(slot0_1, slot0_1.goldAddBtn, function ()
		if not pg.goldExchangeMgr then
			pg.goldExchangeMgr = GoldExchangeView.New()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.oilAddBtn, function ()
		local slot1, slot2, slot4, slot0_2
		slot0_2 = ShoppingStreet.getRiseShopId(ShopArgs.BuyOil, slot0_1.player.buyOilCount)

		if not slot0_2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_today_buy_limit"))

			return
		end

		slot1 = pg.shop_template[slot0_2]
		slot2 = slot1.num

		if slot1.num == -1 and slot1.genre == ShopArgs.BuyOil then
			slot2 = ShopArgs.getOilByLevel(slot0_1.player.level)
		end

		if slot0_1.player.buyOilCount < pg.gameset.buy_oil_limit.key_value then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				type = MSGBOX_TYPE_SINGLE_ITEM,
				windowSize = {
					y = 570
				},
				content = i18n("oil_buy_tip", slot1.resource_num, slot2, slot0_1.player.buyOilCount),
				drop = {
					id = 2,
					type = DROP_TYPE_RESOURCE,
					count = slot2
				},
				onYes = function ()
					pg.m02:sendNotification(GAME.SHOPPING, {
						count = 1,
						id = slot0_2
					})
				end,
				weight = LayerWeightConst.TOP_LAYER
			})
		else
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("help_oil_buy_limit"),
				custom = {
					{
						text = "text_iknow",
						sound = SFX_CANCEL
					}
				}
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gemAddBtn, function ()
		local slot0, slot1
		slot0 = function()
			if not pg.m02:hasMediator(ChargeMediator.__cname) then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
					wrap = ChargeScene.TYPE_DIAMOND
				})
			else
				pg.m02:sendNotification(slot0_0.GO_MALL)
			end
		end

		if PLATFORM_CODE == PLATFORM_JP then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				fontSize = 32,
				yesText = "text_buy",
				content = i18n("word_diamond_tip", slot0_1.player:getFreeGem(), slot0_1.player:getChargeGem(), slot0_1.player:getTotalGem()),
				onYes = slot0,
				alignment = TextAnchor.UpperLeft,
				weight = LayerWeightConst.TOP_LAYER
			})
		else
			slot0()
		end
	end, SFX_PANEL)
end

slot0_0.setParent = function(slot0, slot1, slot2)
	setParent(slot0._go, slot1, slot2)
end

slot0_0.setResources = function(slot0, slot1, slot2)
	local slot4
	assert(isa(slot1, Player), "should be an instance of Player")

	slot0.player = slot1
	slot4 = slot1:getLevelMaxOil()

	setText(slot0.goldMax, "MAX: " .. slot1:getLevelMaxGold())
	setText(slot0.goldValue, slot1.gold)
	setText(slot0.oilMax, "MAX: " .. slot4)
	setText(slot0.oilValue, slot1.oil)
	setText(slot0.gemValue, slot1:getTotalGem())

	slot2 = slot2 or {
		true,
		true,
		true
	}

	setActive(slot0.oilAddBtn, slot2[1])
	setActive(slot0.goldAddBtn, slot2[2])
	setActive(slot0.gemAddBtn, slot2[3])
end

slot0_0.willExit = function(slot0)
	if pg.goldExchangeMgr then
		pg.goldExchangeMgr:exit()

		pg.goldExchangeMgr = nil
	end

	PoolMgr.GetInstance():ReturnUI("ResPanel", slot0._go)
end

return slot0_0
