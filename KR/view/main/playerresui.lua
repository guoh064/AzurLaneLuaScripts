local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("PlayerResUI", pm.Mediator)
slot0_0.GO_MALL = "PlayerResUI:GO_MALL"
slot0_0.CHANGE_TOUCH_ABLE = "PlayerResUI:CHANGE_TOUCH_ABLE"
slot0_0.HIDE = "PlayerResUI:HIDE"
slot0_0.SHOW = "PlayerResUI:SHOW"
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot0_0.TYPE_OIL = 2
slot0_0.TYPE_GOLD = 4
slot0_0.TYPE_GEM = 8
slot0_0.TYPE_ALL = bit.bor(2, 4, 8)
slot0_0.DEFAULT_MODE = {
	showType = slot0_0.TYPE_ALL
}

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)
	pg.DelegateInfo.New(slot0)
	pg.m02:registerMediator(slot0)

	slot0.state = slot1_0
	slot0.settingsDic = {}
	slot0.settingsStack = {}
end

slot0_0.GetPlayer = function(slot0)
	return getProxy(PlayerProxy):getRawData()
end

slot0_0.IsLoaded = function(slot0)
	return slot2_0 < slot0.state
end

slot0_0.IsEnable = function(slot0)
	return slot0.state == slot4_0
end

slot0_0.Load = function(slot0, slot1)
	if slot0.state ~= slot1_0 then
		return
	end

	slot0.state = slot2_0
	slot0.requestUI = slot0:GetLoader():GetPrefab("ui/ResPanel", "", true, slot1)
end

slot0_0.Init = function(slot0_1, slot1)
	local slot2
	slot0_1._go = slot1
	slot0_1.oilAddBtn = findTF(slot0_1._go, "oil")
	slot0_1.goldAddBtn = findTF(slot0_1._go, "gold")
	slot0_1.gemAddBtn = findTF(slot0_1._go, "gem")
	slot2 = findTF(slot0_1._go, "gold/gold_max_value")
	slot0_1.goldMax = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1._go, "gold/gold_value")
	slot0_1.goldValue = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1._go, "oil/oil_max_value")
	slot0_1.oilMax = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1._go, "oil/oil_value")
	slot0_1.oilValue = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1._go, "gem/gem_value")
	slot0_1.gemValue = slot2:GetComponent(typeof(Text))
	slot2 = slot0_1._go
	slot0_1.animation = slot2:GetComponent(typeof(Animation))
	slot0_1.gemPos = slot0_1.gemAddBtn.anchoredPosition
	slot0_1.oilPos = slot0_1.oilAddBtn.anchoredPosition
	slot0_1.foldableHelper = MainFoldableHelper.New(slot0_1._go.transform, Vector2(0, 1))

	onButton(slot0_1, slot0_1.goldAddBtn, function ()
		slot0_1:ClickGold()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.oilAddBtn, function ()
		slot0_1:ClickOil()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gemAddBtn, function ()
		slot0_1:ClickGem()
	end, SFX_PANEL)

	slot0_1.position = tf(slot0_1._go).anchoredPosition

	setActive(slot0_1._go, true)
end

slot0_0.SetSettings = function(slot0, slot1, slot2)
	slot0.settingsDic[slot1] = slot2

	slot0:Reflush()
end

slot0_0.RemoveSettings = function(slot0, slot1)
	slot0.settingsDic[slot1] = nil

	slot0:Reflush()
end

slot0_0.GetWeight = function(slot0, slot1)
	return pg.LayerWeightMgr.GetInstance().groupWeightDic[slot1]
end

slot0_0.Reflush = function(slot0)
	local slot1
	slot1 = nil

	for slot5, slot6 in pairs(slot0.settingsDic) do
		if not slot1 or slot0:GetWeight(slot1) < slot0:GetWeight(slot5) then
			slot1 = slot5
		end
	end

	if (slot1 and slot0.settingsDic[slot1] or nil) ~= slot0.topSettings then
		slot0.topSettings = slot1 and slot0.settingsDic[slot1] or nil

		if slot0.topSettings then
			slot0:Enable(slot0.topSettings)
		else
			slot0:Disable()
		end
	end
end

slot0_0.Enable = function(slot0_1, slot1_1)
	if not slot0_1:IsLoaded() then
		slot0_1:Load(function (slot0)
			slot0_1._tf = slot0.transform
			slot0_1.state = slot4_0

			slot0_1:Init(slot0_1._tf:Find("frame").gameObject)
			slot0_1:CustomSetting(slot1_1)
			slot0_1:Flush()
		end)
	elseif slot0_1.state == slot4_0 then
		slot0_1:CustomSetting(slot1_1)
	else
		slot0_1.state = slot4_0

		slot0_1:CustomSetting(slot1_1)
		setActive(slot0_1._go, true)

		if slot0_1:IsDirty() then
			slot0_1:Flush()
		end
	end
end

slot0_0.Disable = function(slot0)
	if pg.goldExchangeMgr then
		pg.goldExchangeMgr:exit()

		pg.goldExchangeMgr = nil
	end

	if slot0:IsLoaded() then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
		setActive(slot0._go, false)

		slot0.state = slot3_0
	end
end

slot0_0.CustomSetting = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1.showType

	setActive(slot0.oilAddBtn, bit.band(slot2, slot0_0.TYPE_OIL) > 0)
	setActive(slot0.goldAddBtn, bit.band(slot2, slot0_0.TYPE_GOLD) > 0)
	setActive(slot0.gemAddBtn, bit.band(slot2, slot0_0.TYPE_GEM) > 0)

	if slot1.anim then
		slot0:DoAnimation()
	end

	slot3 = slot1.gemOffsetX
	slot3 = slot3 or 0
	slot0.gemAddBtn.anchoredPosition3D = Vector3(slot0.gemPos.x + slot3, slot0.gemPos.y, 1)
	slot0.oilAddBtn.anchoredPosition3D = Vector3(slot0.oilPos.x + slot3, slot0.oilPos.y, 1)
	slot4 = pg.UIMgr.GetInstance()

	slot4:OverlayPanel(slot0._tf, {
		groupName = slot1.groupName,
		groupDelta = slot1.groupDelta
	})
end

slot0_0.DoAnimation = function(slot0)
	slot0.foldableHelper:Fold(true, 0)
	slot0.foldableHelper:Fold(false, 0.5)
end

slot0_0.ClickGem = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetPlayer()

	slot2 = function()
		if not pg.m02:hasMediator(NewShopMainMediator.__cname) then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_DIAMOND
			})
		else
			pg.m02:sendNotification(slot0_0.GO_MALL)
		end
	end

	if PLATFORM_CODE == PLATFORM_JP then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			fontSize = 23,
			yesText = "text_buy",
			content = i18n("word_diamond_tip", slot1:getFreeGem(), slot1:getChargeGem(), slot1:getTotalGem()),
			onYes = slot2,
			alignment = TextAnchor.UpperLeft
		})
	else
		slot2()
	end
end

slot0_0.ClickGold = function(slot0)
	if not pg.goldExchangeMgr then
		pg.goldExchangeMgr = GoldExchangeView.New()
	end
end

slot0_0.ClickOil = function(slot0)
	local slot1, slot3, slot4, slot6, slot2_1
	slot1 = slot0:GetPlayer()
	slot2_1 = ShoppingStreet.getRiseShopId(ShopArgs.BuyOil, slot1.buyOilCount)

	if not slot2_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_today_buy_limit"))

		return
	end

	slot3 = ShopConst.GetShopConfig(slot2_1)
	slot4 = slot3.num

	if slot3.num == -1 and slot3.genre == ShopArgs.BuyOil then
		slot4 = ShopArgs.getOilByLevel(slot1.level)
	end

	if slot1.buyOilCount < pg.gameset.buy_oil_limit.key_value then
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			type = MSGBOX_TYPE_SINGLE_ITEM,
			windowSize = {
				y = 570
			},
			content = i18n("oil_buy_tip", slot3.resource_num, slot4, slot1.buyOilCount),
			drop = {
				id = 2,
				type = DROP_TYPE_RESOURCE,
				count = slot4
			},
			onYes = function ()
				pg.m02:sendNotification(GAME.SHOPPING, {
					isQuickShopping = true,
					count = 1,
					id = slot2_1
				})
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_PAY_OIL)
			end
		})
	else
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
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
end

slot0_0.Flush = function(slot0)
	slot0_0.StaticFlush(slot0:GetPlayer(), slot0.goldMax, slot0.goldValue, slot0.oilMax, slot0.oilValue, slot0.gemValue)
	slot0:SetDirty(false)
end

slot0_0.StaticFlush = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot7
	slot7 = slot0:getLevelMaxOil()
	slot1.text = "MAX: " .. slot0:getLevelMaxGold()
	slot2.text = slot0.gold
	slot3.text = "MAX: " .. slot7
	slot4.text = slot0.oil
	slot5.text = slot0:getTotalGem()
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Disable()
	pg.m02:removeMediator(slot0.__cname)

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end

	slot0.state = slot1_0
end

slot0_0.SetDirty = function(slot0, slot1)
	slot0.dirty = slot1
end

slot0_0.IsDirty = function(slot0)
	return slot0.dirty
end

slot0_0.Fold = function(slot0, slot1, slot2)
	if not slot0:IsLoaded() then
		return
	end

	slot0.foldableHelper:Fold(slot1, slot2)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.GUILD_GET_USER_INFO_DONE,
		GAME.GET_PUBLIC_GUILD_USER_DATA_DONE,
		PlayerResUI.CHANGE_TOUCH_ABLE,
		slot0_0.HIDE,
		slot0_0.SHOW
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()

	if slot2 == PlayerResUI.CHANGE_TOUCH_ABLE then
		slot3 = slot1:getBody()
		slot4 = GetComponent(tf(slot0._go), typeof(CanvasGroup))
		slot4.interactable = slot3
		slot4.blocksRaycasts = slot3

		return
	end

	slot0:updateResPanel(slot2)
end

slot0_0.updateResPanel = function(slot0, slot1)
	if not slot0:IsEnable() then
		slot0:SetDirty(true)

		return
	end

	if slot1 == PlayerProxy.UPDATED or slot1 == GAME.GUILD_GET_USER_INFO_DONE or slot1 == GAME.GET_PUBLIC_GUILD_USER_DATA_DONE then
		slot0:Flush()
	end
end

slot0_0.checkBackPressed = function(slot0)
	if pg.goldExchangeMgr then
		pg.goldExchangeMgr:exit()

		pg.goldExchangeMgr = nil

		return true
	else
		return false
	end
end

return slot0_0
