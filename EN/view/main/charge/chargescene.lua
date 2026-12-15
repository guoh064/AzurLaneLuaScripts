local slot0_0
slot0_0 = class("ChargeScene", import("...base.BaseUI"))
slot0_0.TYPE_DIAMOND = 1
slot0_0.TYPE_GIFT = 2
slot0_0.TYPE_ITEM = 3
slot0_0.TYPE_PICK = 4

slot0_0.getUIName = function(slot0)
	return "ChargeShopUI"
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(ShopsProxy)

	slot3 = function()
		local slot0, slot1, slot2, slot3
		slot0 = slot2_1:getFirstChargeList()
		slot1 = slot2_1:getChargedList()
		slot2 = slot2_1:GetNormalList()
		slot3 = slot2_1:GetNormalGroupList()

		if slot0 then
			slot0_1:setFirstChargeIds(slot0)
		end

		if slot1 then
			slot0_1:setChargedList(slot1)
		end

		if slot2 then
			slot0_1:setNormalList(slot2)
		end

		if slot3 then
			slot0_1:setNormalGroupList(slot3)
		end

		slot1_1()
	end

	if slot2_1:ShouldRefreshChargeList() then
		pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
			callback = slot3
		})
	else
		slot3()
	end
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setFirstChargeIds = function(slot0, slot1)
	slot0.firstChargeIds = slot1
end

slot0_0.setChargedList = function(slot0, slot1)
	slot0.chargedList = slot1
end

slot0_0.setNormalList = function(slot0, slot1)
	slot0.normalList = slot1
end

slot0_0.setNormalGroupList = function(slot0, slot1)
	slot0.normalGroupList = slot1

	slot0:addRefreshTimer(GetZeroTime())
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.init = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot0_1.blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.top = slot0_1.blurPanel:Find("adapt/top")
	slot0_1.frame = slot0_1._tf:Find("frame")
	slot0_1.viewContainer = slot0_1._tf:Find("viewContainer")
	slot0_1.bg = slot0_1._tf:Find("viewContainer/bg")
	slot0_1.painting = slot0_1._tf:Find("frame/painting")
	slot0_1.chat = slot0_1._tf:Find("viewContainer/chat")
	slot0_1.chatText = slot0_1.chat:Find("Text")
	slot0_1.switchBtn = slot0_1._tf:Find("blur_panel/adapt/switch_btn")
	slot0_1.skinShopBtn = slot0_1._tf:Find("blur_panel/adapt/skin_btn")

	setActive(slot0_1.skinShopBtn, not (LOCK_SKIN_SHOP_ENTER and getProxy(PlayerProxy):getData().level < LOCK_SKIN_SHOP_ENTER_LEVEL))

	slot0_1.itemToggle = slot0_1.viewContainer:Find("toggle_list/item_toggle")
	slot0_1.giftToggle = slot0_1.viewContainer:Find("toggle_list/gift_toggle")
	slot0_1.diamondToggle = slot0_1.viewContainer:Find("toggle_list/diamond_toggle")
	slot0_1.giftTip = slot0_1.giftToggle:Find("tip")
	slot0_1.pickToggle = slot0_1.viewContainer:Find("toggle_list/pick_toggle")
	slot0_1.pickTip = slot0_1.pickToggle:Find("tip")
	slot0_1.chargeTipWindow = ChargeTipWindow.New(slot0_1._tf, slot0_1.event)
	slot3 = slot0_1.diamondToggle:Find("dark/title")
	slot4 = slot0_1.giftToggle:Find("light/title")
	slot5 = slot0_1.giftToggle:Find("dark/title")
	slot6 = slot0_1.itemToggle:Find("light/title")
	slot7 = slot0_1.itemToggle:Find("dark/title")
	slot8 = slot0_1.pickToggle:Find("light/title")
	slot9 = slot0_1.pickToggle:Find("dark/title")

	setText(slot0_1.diamondToggle:Find("light/title"), i18n("shop_diamond_title"))
	setText(slot3, i18n("shop_diamond_title"))
	setText(slot4, i18n("shop_gift_title"))
	setText(slot5, i18n("shop_gift_title"))
	setText(slot6, i18n("shop_item_title"))
	setText(slot7, i18n("shop_item_title"))
	setText(slot8, i18n("shop_akashi_pick_title"))
	setText(slot9, i18n("shop_akashi_pick_title"))

	slot0_1.linkTitle = {
		slot0_1.top:Find("title/title_diamond"),
		slot0_1.top:Find("title/title_gift"),
		slot0_1.top:Find("title/title_item"),
		slot0_1.top:Find("title/title_pick")
	}
	slot0_1.toggleList = {
		slot0_1.diamondToggle,
		slot0_1.giftToggle,
		slot0_1.itemToggle,
		slot0_1.pickToggle
	}

	if Live2dConst.GetLive2DArm32MatchAble() then
		slot10 = Ship.New({
			configId = 312011
		})
		slot11 = slot10:getPainting()
		slot12 = slot0_1._loader

		slot12:GetPaintingPrefab({
			slot0_1.painting,
			slot11,
			"mainNormal"
		}, true, function ()
			slot0_1.loading = false
		end)
	else
		slot0_1:createLive2D()
	end

	slot0_1.live2dTimer = Timer.New(function ()
		local slot0, slot1
		slot0 = pg.ChargeShipTalkInfo.Actions
		slot1 = slot0[math.random(#slot0)]

		if slot0_1:checkBuyDone(slot1.action) then
			slot0_1:displayShipWord(nil, false, slot1.dialog_index)
		end
	end, 20, -1)

	slot0_1.live2dTimer:Start()
	slot0_1:jpUIInit()
	slot0_1:blurView()
	slot0_1:initSubView()
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot4_1
	setActive(slot0_1.chat, false)

	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("back_button"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot4_1 = function()
		slot0_1:displayShipWord()
		slot0_1:emit(ChargeMediator.CLICK_MING_SHI)
	end

	onButton(slot0_1, slot0_1.painting, slot4_1, SFX_PANEL)

	for slot4_1 = 1, #slot0_1.toggleList do
		local slot5_1
		slot5_1 = slot0_1.toggleList[slot4_1]

		onToggle(slot0_1, slot5_1, function (slot0)
			setActive(slot5_1:Find("dark"), not slot0)

			if slot0 then
				slot0_1:switchSubView(slot4_1)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.switchBtn, function ()
		slot0_1:emit(ChargeMediator.SWITCH_TO_SHOP, {
			warp = NewShopsScene.TYPE_SHOP_STREET
		})
		slot0_1:stopCV()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:emit(ChargeMediator.ON_SKIN_SHOP)
	end, SFX_PANEL)
	slot0_1:updateNoRes()

	if slot0_1.contextData.wrap ~= nil then
		slot0_1:switchSubViewByTogger(slot0_1.contextData.wrap)

		slot0_1.contextData.wrap = nil
	else
		slot0_1:switchSubViewByTogger(ChargeScene.TYPE_DIAMOND)
	end

	slot0_1:jpUIEnter()
end

slot0_0.OnChargeSuccess = function(slot0, slot1)
	slot0.chargeTipWindow:ExecuteAction("Show", slot1)
end

slot0_0.willExit = function(slot0)
	slot0:unBlurView()

	if slot0.chargeTipWindow then
		slot0.chargeTipWindow:Destroy()

		slot0.chargeTipWindow = nil
	end

	if slot0.heartsTimer then
		slot0.heartsTimer:Stop()

		slot0.heartsTimer = nil
	end

	if slot0.live2dChar then
		slot0.live2dChar:Dispose()
	end

	if slot0.live2dTimer then
		slot0.live2dTimer:Stop()

		slot0.live2dTimer = nil
	end

	if slot0.giftShopView then
		slot0.giftShopView:OnDestroy()
	end

	slot0:stopCV()
end

slot0_0.initSubView = function(slot0)
	slot1 = slot0.viewContainer
	slot0.subViewContainer = slot1:Find("SubView")
	slot0.diamondShopView = ChargeDiamondShopView.New(slot0.subViewContainer, slot0.event, slot0.contextData)
	slot0.giftShopView = ChargeGiftShopView.New(slot0.subViewContainer, slot0.event, slot0.contextData)
	slot0.itemShopView = ChargeItemShopView.New(slot0.subViewContainer, slot0.event, slot0.contextData)
	slot0.pickShopView = ChargePickShopView.New(slot0.subViewContainer, slot0.event, slot0.contextData)
	slot0.curSubViewNum = 0
	slot0.subViewList = {
		[ChargeScene.TYPE_DIAMOND] = slot0.diamondShopView,
		[ChargeScene.TYPE_GIFT] = slot0.giftShopView,
		[ChargeScene.TYPE_ITEM] = slot0.itemShopView,
		[ChargeScene.TYPE_PICK] = slot0.pickShopView
	}
end

slot0_0.switchSubView = function(slot0, slot1)
	local slot2
	if slot1 == slot0.curSubViewNum then
		return
	end

	slot0.subViewList[slot1]:setGoodData(slot0.firstChargeIds, slot0.chargedList, slot0.normalList, slot0.normalGroupList)
	slot0.subViewList[slot1]:Reset()
	slot0.subViewList[slot1]:Load()

	slot2 = slot0.subViewList[slot0.curSubViewNum]

	if slot2 then
		slot2:Destroy()
	end

	slot0.curSubViewNum = slot1

	if PLATFORM_CODE == PLATFORM_JP then
		setActive(slot0.userAgreeBtn3, slot1 == slot0_0.TYPE_DIAMOND)
		setActive(slot0.userAgreeBtn4, slot1 == slot0_0.TYPE_DIAMOND)
	end

	for slot6, slot7 in ipairs(slot0.linkTitle) do
		setActive(slot7, slot6 == slot1)
	end
end

slot0_0.switchSubViewByTogger = function(slot0, slot1)
	triggerToggle(slot0.toggleList[slot1], true)
end

slot0_0.updateCurSubView = function(slot0)
	slot1 = slot0.subViewList[slot0.curSubViewNum]

	slot1:setGoodData(slot0.firstChargeIds, slot0.chargedList, slot0.normalList, slot0.normalGroupList)
	slot1:reUpdateAll()
end

slot0_0.updateNoRes = function(slot0, slot1)
	local slot3, slot4
	if not slot1 then
		slot1 = slot0.contextData.noRes
	else
		slot0.contextData.noRes = slot1
	end

	if not slot1 or #slot1 <= 0 then
		return
	end

	slot0.contextData.noRes = {}
	slot3 = getProxy(BagProxy):getData()
	slot4 = ""

	for slot8, slot9 in ipairs(slot1) do
		if slot9[2] > 0 then
			if slot9[1] == 59001 then
				slot1[slot8][2] = slot9[3] - slot0.player.gold
			else
				slot1[slot8][2] = slot9[3] - (slot3[slot9[1]] and slot3[slot9[1]].count or 0)
			end
		end

		if slot1[slot8][2] > 0 then
			table.insert(slot0.contextData.noRes, slot1[slot8])
		end
	end

	for slot8, slot9 in ipairs(slot0.contextData.noRes) do
		slot4 = slot4 .. i18n(slot9[1] == 59001 and "text_noRes_info_tip" or "text_noRes_info_tip2", Item.getConfigData(slot9[1]).name, slot9[2])

		if slot8 < #slot0.contextData.noRes then
			slot4 = slot4 .. i18n("text_noRes_info_tip_link")
		end
	end

	if slot4 == "" then
		slot0:displayShipWord(i18n("text_shop_enoughRes_tip"), false)
	else
		slot0:displayShipWord(i18n("text_shop_noRes_tip", slot4), true)
	end
end

slot0_0.displayShipWord = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7
	if not slot0_1.chatFlag then
		if not slot1 and slot0_1.contextData.noRes and #slot0_1.contextData.noRes > 0 then
			setActive(slot0_1.chat, false)

			slot0_1.chat.transform.localScale = Vector3(0, 0, 1)
		end

		slot0_1.chatFlag = true

		if not slot0_1.isInitChatPosition then
			slot0_1.isInitChatPosition = true

			slot0_1:InitChatPosition()
		end

		setActive(slot0_1.chat, true)

		slot4 = slot0_1.player
		slot5 = slot4
		slot4 = slot4.getChargeLevel(slot5)
		slot5 = slot3 or math.random(1, slot4)
		slot6 = nil
		slot6 = (not slot3 or pg.pay_level_award[slot5].dialog) and (slot1 or pg.pay_level_award[slot5].dialog)

		if not slot1 then
			slot0_1:playCV(slot5)
		end

		setText(slot0_1.chatText, slot6)

		slot7 = slot0_1.chatText:GetComponent(typeof(Text))

		if CHAT_POP_STR_LEN_SHORT < #slot7.text then
			slot7.alignment = TextAnchor.MiddleLeft
		else
			slot7.alignment = TextAnchor.MiddleCenter
		end

		(function ()
			local slot2, slot0_2, slot1_2
			slot0_2 = 3
			slot1_2 = 0.3
			slot2 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(1, 1, 1), slot1_2)
			slot2 = slot2:setFrom(Vector3.New(0, 0, 0))
			slot2 = slot2:setEase(LeanTweenType.easeOutBack)

			slot2:setOnComplete(System.Action(function ()
				local slot0
				if not slot2_1 then
					slot0 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(0, 0, 1), slot1_2)
					slot0 = slot0:setEase(LeanTweenType.easeInBack)
					slot0 = slot0:setDelay(slot1_2 + slot0_2)

					slot0:setOnComplete(System.Action(function ()
						slot0_1.chatFlag = nil

						setActive(slot0_1.chat, false)

						if slot0_1.contextData.noRes and #slot0_1.contextData.noRes > 0 then
							slot0_1:updateNoRes()
						end
					end))
				else
					slot0_1.chatFlag = nil
				end
			end))
		end)()
	end
end

slot0_0.InitChatPosition = function(slot0)
	slot3 = slot0.chat.parent:InverseTransformPoint(slot0.painting.parent:TransformPoint(slot0.painting.localPosition + Vector3(-21, -176, 0)))
	slot0.chat.localPosition = Vector3(slot3.x, slot3.y, 0)
end

slot0_0.playHeartEffect = function(slot0)
	local slot1_1
	if slot0.heartsTimer then
		slot0.heartsTimer:Stop()
	end

	slot1_1 = slot0.painting:Find("heartsfly")

	setActive(slot1_1, true)

	slot0.heartsTimer = Timer.New(function ()
		setActive(slot1_1, false)
	end, 1, 1)

	slot0.heartsTimer:Start()
end

slot0_0.createLive2D = function(slot0)
	slot3 = slot0._tf
	slot0.live2dChar = Live2DPainting.New(Live2DPainting.GenerateData({
		ship = Ship.New({
			configId = 312011
		}),
		offset = {
			0,
			0,
			0,
			75
		},
		position = Vector3(0, 0, 0),
		parent = slot3:Find("frame/painting/live2d")
	}), function (slot0)
		slot0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
	end)
end

slot0_0.checkBuyDone = function(slot0, slot1)
	local slot2, slot3, slot5
	if not slot0.live2dChar or not slot0.live2dChar:IsLoaded() then
		return
	end

	slot2 = nil

	if type(slot1) == "string" then
		if slot1 == "damonds" then
			slot2 = "diamond"
		else
			slot2 = slot1
		end
	else
		slot3 = ShopConst.GetShopConfig(slot1)

		if slot3 and slot3.effect_args then
			slot5 = slot3.effect_args

			if type(slot5) == "table" then
				for slot7, slot8 in ipairs(slot3.effect_args) do
					if slot8 == 1 then
						slot2 = "gold"
					end
				end
			end
		end
	end

	slot3 = slot0.preAniName == "gold" or slot0.preAniName == "diamond"
	slot5 = slot3 and (slot2 == "gold" or slot2 == "diamond") or not slot3

	if slot2 then
		if slot0.preAniName == slot2 then
			slot5 = false
		end
	end

	if slot5 then
		slot0.preAniName = slot2

		slot0.live2dChar:TriggerAction(slot2, nil, true)
	end

	return slot5
end

slot0_0.playCV = function(slot0, slot1)
	local slot2, slot3
	slot2 = pg.pay_level_award[slot1]
	slot3 = nil

	if slot2 and slot2.cv_key ~= "" then
		slot3 = "event:/cv/chargeShop/" .. slot2.cv_key
	end

	if slot3 then
		slot0:stopCV()

		slot0._currentVoice = slot3

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3)
	end
end

slot0_0.stopCV = function(slot0)
	if slot0._currentVoice then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0._currentVoice)
	end

	slot0._currentVoice = nil
end

slot0_0.blurView = function(slot0)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0.viewContainer, {
		pbList = {
			slot0.viewContainer:Find("blurBg")
		}
	})
end

slot0_0.unBlurView = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.viewContainer, slot0.frame)
end

slot0_0.jpUIInit = function(slot0)
	if PLATFORM_CODE ~= PLATFORM_JP then
		return
	end

	slot0.userAgreeBtn3 = slot0._tf:Find("frame/raw1Btn")
	slot0.userAgreeBtn4 = slot0._tf:Find("frame/raw2Btn")
end

slot0_0.jpUIEnter = function(slot0_1)
	if PLATFORM_CODE ~= PLATFORM_JP then
		return
	end

	onButton(slot0_1, slot0_1.userAgreeBtn3, function ()
		slot0_1:emit(ChargeMediator.OPEN_USER_AGREE, require("ShareCfg.UserAgreement3") or "")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.userAgreeBtn4, function ()
		slot0_1:emit(ChargeMediator.OPEN_USER_AGREE, require("ShareCfg.UserAgreement4") or "")
	end, SFX_PANEL)
end

slot0_0.addRefreshTimer = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = function()
		if slot0_1.refreshTimer then
			slot0_1.refreshTimer:Stop()

			slot0_1.refreshTimer = nil
		end
	end

	slot2_1()

	slot0_1.refreshTimer = Timer.New(function ()
		local slot0, slot1
		slot0 = slot1_1 + 1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= 0 then
			slot2_1()
			slot0_1:emit(ChargeMediator.GET_CHARGE_LIST)
		else
			slot1 = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end
	end, 1, -1)

	slot0_1.refreshTimer:Start()
	slot0_1.refreshTimer.func()
end

slot0_0.checkFreeGiftTag = function(slot0)
	TagTipHelper.FreeGiftTag({
		slot0.giftTip
	})
end

return slot0_0
