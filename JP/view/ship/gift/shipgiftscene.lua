local slot0_0, slot1_0, slot2_0
slot0_0 = class("ShipGiftScene", import("view.base.BaseUI"))
slot1_0 = 0.3
slot2_0 = 3

slot0_0.getUIName = function(slot0)
	return "ShipGiftUI"
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.init = function(slot0)
	slot0.adapt = slot0._tf:Find("adapt")
	slot0.topPanel = slot0._tf:Find("adapt/top")
	slot0.backBtn = slot0._tf:Find("adapt/top/back_btn")
	slot0.homeBtn = slot0._tf:Find("adapt/top/option")
	slot0.bgTf = slot0._tf:Find("bgGo")
	slot0.imageGrass = slot0._tf:Find("bgGo/ImageGrass")
	slot0.character = slot0._tf:Find("adapt/content")
	slot0.chat = slot0._tf:Find("adapt/content/chat")
	slot0.chatBg = slot0._tf:Find("adapt/content/chat/chatbgtop")
	slot0.chatText = slot0._tf:Find("adapt/content/chat/Text")
	rtf(slot0.chat).localScale = Vector3.New(0, 0, 1)
	slot0.initChatBgH = slot0.chatBg.sizeDelta.y
	slot0.initChatTextH = slot0.chatText.sizeDelta.y
	slot0.initfontSize = slot0.chatText:GetComponent(typeof(Text)).fontSize
	slot0.namePanel = slot0._tf:Find("adapt/name")
	slot0.shipName = slot0._tf:Find("adapt/name/nameRect/name_mask/Text")
	slot0.shipNameEn = slot0._tf:Find("adapt/name/english_name")
	slot0.starts = slot0._tf:Find("adapt/name/stars")
	slot0.shipInfoStarTpl = slot0._tf:Find("adapt/name/star_tpl")
	slot0.shipType = slot0._tf:Find("adapt/name/type")
	slot0.intimacyIcon = slot0._tf:Find("adapt/intimacy/icon")
	slot0.intimacyValueText = slot0._tf:Find("adapt/intimacy/value")
	slot0.intimacyAddValueText = GetComponent(slot0._tf:Find("adapt/intimacy/addValue"), typeof(RectTransform))
	slot0.painting = slot0.adapt:Find("content/paint/fitter")
	slot0.l2dParent = slot0.adapt:Find("content/paint/live2d")
	slot0.spineParent = slot0.adapt:Find("content/paint/spinePainting")
	slot0.effectParent = slot0.adapt:Find("content/paint/effect")
	slot0.intimacyAddValuePos = slot0.intimacyAddValueText.localPosition
	slot0.rightPanel = slot0._tf:Find("adapt/right")
	slot0.scrollRect = GetComponent(slot0._tf:Find("adapt/right/scrollRect"), "LScrollRect")
	slot0.giftBtn = slot0._tf:Find("adapt/right/giftBtn")

	setText(slot0._tf:Find("adapt/right/titlePanel/title/text"), i18n("ship_gift"))
	setText(slot0.giftBtn:Find("label"), i18n("ship_gift2"))
	setActive(slot0.intimacyAddValueText, false)

	slot0.giftItemList = {}
	slot0.anim = slot0._tf:GetComponent(typeof(Animation))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3
	slot0_1._tf:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		slot0_1:closeView()
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1.anim:Play("anim_ShipGiftUI_out")
	end, SFX_CANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANEL)
	onButton(slot0_1, slot0_1.giftBtn, function ()
		local slot0, slot2, slot5, slot6, slot1_2, slot3_2
		if slot0_1.selectIndex == nil then
			pg.TipsMgr.GetInstance():ShowTips(i18n("shipyard_gift_non_existent"))

			return
		end

		slot0 = ShipGiftTools.GetShipNeedIntimacyValue(slot0_1.shipVO)

		if slot0 == 0 then
			if slot0_1.shipVO.propose then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shipyard_favorability_max"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("shipyard_favorability_threshold"))
			end

			return
		end

		if slot0_1.selectCnt == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("shipyard_gift_non_existent"))

			return
		end

		slot1_2 = slot0_1.selectCnt
		slot2 = slot0_1.giftList[slot0_1.selectIndex + 1]
		slot3_2 = slot2.id
		slot5 = ShipGiftTools.GetItemIntimacyValue(slot0_1.shipVO, slot2) * slot1_2 - slot0

		if slot5 > 0 then
			slot6 = pg.MsgboxMgr.GetInstance()

			slot6:ShowMsgBox({
				content = i18n("shipyard_favorability_exceed", math.floor(slot5 / 100)),
				onYes = function ()
					slot0_1:emit(ShipGiftMediator.SHIP_GIFT, slot3_2, slot1_2, slot0_1.shipVO.id)
				end
			})
		else
			slot0_1:emit(ShipGiftMediator.SHIP_GIFT, slot3_2, slot1_2, slot0_1.shipVO.id)
		end
	end, SFX_PANEL)

	slot0_1.scrollRect.onInitItem = handler(slot0_1, slot0_1.ScrollInit)
	slot0_1.scrollRect.onUpdateItem = handler(slot0_1, slot0_1.ScrollUpdate)
	slot0_1.scrollRect.onReturnItem = handler(slot0_1, slot0_1.ScrollReturn)
	slot1 = slot0_1.contextData.shipID
	slot0_1.shipVO = getProxy(BayProxy):getShipById(slot1)
	slot0_1.giftList = ShipGiftTools.GetGiftList(slot0_1.shipVO)
	slot0_1.shipLoadClass = ShipLoad.New(function (slot0)
		setParent(slot0.transform, slot0_1.painting)
	end)
	slot3 = slot0_1.shipLoadClass

	slot3:LoadShip(slot1)
	slot0_1:updatePreference()
	slot0_1:RefreshUI()
	slot0_1:OverlayPanel(slot0_1.bgTf, {
		pbList = {
			slot0_1.imageGrass
		}
	})
	slot0_1:OverlayPanel(slot0_1.adapt)

	slot0_1.selectIndex = nil
	slot0_1.eventList = {
		slot0_1:bind(ShipGiftItem.SELECT_ITEM, handler(slot0_1, slot0_1.OnSelectItem)),
		slot0_1:bind(ShipGiftItem.REFRESH_USE_ITEM_CNT, handler(slot0_1, slot0_1.OnRefreshUseItemCnt))
	}
end

slot0_0.willExit = function(slot0)
	slot0:StopPreVoice()

	for slot4, slot5 in ipairs(slot0.eventList) do
		slot0:disconnect(slot5)
	end

	slot0.eventList = nil

	slot0:StopWaitClickTimer()
	slot0:StopAutoClickTimer()
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.giftItemList) do
		slot5:willExit()
	end

	slot0.giftItemList = nil

	slot0.shipLoadClass:Dispose()

	slot0.shipLoadClass = nil

	slot0:UnOverlayPanel(slot0.bgTf, slot0._tf)
	slot0:UnOverlayPanel(slot0.adapt, slot0._tf)
end

slot0_0.ScrollInit = function(slot0, slot1)
	slot0.giftItemList[slot1] = ShipGiftItem.New(slot1, slot0)
end

slot0_0.ScrollUpdate = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.giftItemList[slot2]
	slot3 = slot3 or ShipGiftItem.New(slot2, slot0)

	slot3:didEnter(slot0.shipVO, slot0.giftList[slot1 + 1], slot1, slot0.selectCnt, slot0.selectIndex)
end

slot0_0.ScrollReturn = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.giftItemList[slot2]
	slot3 = slot3 or ShipGiftItem.New(slot2, slot0)

	slot3:willExit()
end

slot0_0.RefreshScroll = function(slot0)
	for slot4, slot5 in pairs(slot0.giftItemList) do
		slot5:RefreshUI(slot0.selectIndex, slot0.selectCnt)
	end
end

slot0_0.RefreshUI = function(slot0)
	setImageSprite(slot0.intimacyIcon, GetSpriteFromAtlas("energy", slot0.shipVO:getIntimacyIcon()), true)

	slot1, slot2 = slot0.shipVO:getIntimacyDetail()

	setText(slot0.intimacyValueText, slot2)
	slot0.scrollRect:SetTotalCount(#slot0.giftList)
end

slot0_0.updatePreference = function(slot0)
	local slot1, slot2, slot4, slot6, slot11
	slot1 = slot0.shipVO
	slot2 = slot1:getConfigTable()

	setScrollText(slot0.shipName, slot0.shipVO:getName())
	setText(slot0.shipNameEn, slot2.english_name)

	slot4 = slot0.starts

	removeAllChildren(slot4)

	slot5 = slot1:getStar()
	slot6 = slot1:getMaxStar()

	for slot10 = 1, slot6 do
		slot11 = cloneTplTo(slot0.shipInfoStarTpl, slot4, "star_" .. slot10)

		setActive(slot11:Find("star_tpl"), slot10 <= slot5)
		setActive(slot11:Find("empty_star_tpl"), true)
	end

	setImageSprite(slot0.shipType, GetSpriteFromAtlas("shiptype", slot1:getShipType()), true)
end

slot0_0.OnGiftSuccess = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot8_1
	slot2 = slot0_1.giftList[slot0_1.selectIndex + 1]
	slot3 = ShipGiftTools.GetItemFavoriteState(slot0_1.shipVO, slot2)
	slot4 = ""

	if slot3 == ShipGiftConst.GIFT_FAVORITE_STATE.HATE then
		slot0_1:displayShipWord("gift_dislike", true)
		ShipExpressionHelper.SetExpression(slot0_1.painting:GetChild(0), slot0_1.shipVO:getPainting(), "gift_dislike")
	else
		slot0_1:displayShipWord("gift_prefer", true)
		ShipExpressionHelper.SetExpression(slot0_1.painting:GetChild(0), slot0_1.shipVO:getPainting(), "gift_prefer")
	end

	slot5 = (slot0_1.selectCnt - slot1) * ShipGiftTools.GetItemIntimacyValue(slot0_1.shipVO, slot2)

	if slot5 > 0 then
		setText(slot0_1.intimacyAddValueText, string.format("+%s", slot5 / 100))
		slot0_1:PlayAddValueAnimation()
		setActive(slot0_1.intimacyAddValueText, true)
	else
		setActive(slot0_1.intimacyAddValueText, false)
	end

	slot0_1:StopWaitClickTimer()

	slot0_1.waitClickTimer = FrameTimer.New(function ()
		if Input.anyKeyDown then
			slot0_1:ClickBackGift()
		end
	end, 1, -1)

	slot0_1.waitClickTimer:Start()
	slot0_1:StopAutoClickTimer()

	slot0_1.autoClickTimer = Timer.New(function ()
		slot0_1:ClickBackGift()
	end, 1.5, 1)

	slot0_1.autoClickTimer:Start()

	if slot5 > 0 then
		slot0_1:emit(ShipGiftMediator.ADD_SHIP_INTIMACY, slot0_1.shipVO, slot5)
	end

	slot0_1.shipVO = getProxy(BayProxy):getShipById(slot0_1.contextData.shipID)
	slot0_1.giftList = ShipGiftTools.GetGiftList(slot0_1.shipVO)
	slot0_1.selectIndex = nil
	slot0_1.selectCnt = 0

	slot0_1:RefreshUI()

	slot8_1 = slot3 == ShipGiftConst.GIFT_FAVORITE_STATE.HATE

	eachChild(slot0_1.adapt:Find("VX"), function (slot0, slot1)
		setActive(slot0, not slot8_1)
	end)
	slot0_1.anim:Play("anim_ShipGiftUI_success")
end

slot0_0.displayShipWord = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot11
	if slot2 or not slot0_1.chatFlag then
		local slot9_1, slot10_1
		slot0_1.chatFlag = true
		slot0_1.chat.localScale = Vector3.zero

		setActive(slot0_1.chat, true)

		slot4, slot5, slot6 = ShipWordHelper.GetWordAndCV(slot0_1.shipVO:getSkinId(), slot1, nil, nil, slot0_1.shipVO:getCVIntimacy())

		if slot6 == "" then
			slot6 = slot1 == "gift_dislike" and slot0_1.shipVO:getName() .. i18n("gift_giving_dislike") or slot0_1.shipVO:getName() .. i18n("gift_giving_prefer")
		end

		slot7 = slot0_1.chatText:GetComponent(typeof(Text))

		if PLATFORM_CODE ~= PLATFORM_US then
			setText(slot0_1.chatText, SwitchSpecialChar(slot6))
		else
			slot7.fontSize = slot0_1.initfontSize

			setTextEN(slot0_1.chatText, slot6)

			while slot0_1.initChatTextH < slot7.preferredHeight do
				slot7.fontSize = slot7.fontSize - 2

				setTextEN(slot0_1.chatText, slot6)

				if slot7.fontSize < 20 then
					break
				end
			end
		end

		if CHAT_POP_STR_LEN < #slot7.text then
			slot7.alignment = TextAnchor.MiddleLeft
		else
			slot7.alignment = TextAnchor.MiddleCenter
		end

		slot8 = slot7.preferredHeight + 120

		if slot0_1.initChatBgH < slot8 then
			slot0_1.chatBg.sizeDelta = Vector2.New(slot0_1.chatBg.sizeDelta.x, slot8)
		else
			slot0_1.chatBg.sizeDelta = Vector2.New(slot0_1.chatBg.sizeDelta.x, slot0_1.initChatBgH)
		end

		slot9_1 = slot2_0

		slot10_1 = function()
			local slot1
			if slot0_1.chatFlag then
				if slot0_1.chatani1Id then
					LeanTween.cancel(slot0_1.chatani1Id)
				end

				if slot0_1.chatani2Id then
					LeanTween.cancel(slot0_1.chatani2Id)
				end
			end

			slot1 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(1, 1, 1), slot1_0)
			slot1 = slot1:setEase(LeanTweenType.easeOutBack)
			slot0_1.chatani1Id = slot1:setOnComplete(System.Action(function ()
				local slot1
				slot1 = LeanTween.scale(rtf(slot0_1.chat.gameObject), Vector3.New(0, 0, 1), slot1_0)
				slot1 = slot1:setEase(LeanTweenType.easeInBack)
				slot1 = slot1:setDelay(slot1_0 + slot9_1)
				slot0_1.chatani2Id = slot1:setOnComplete(System.Action(function ()
					slot0_1.chatFlag = nil
				end)).uniqueId
			end)).uniqueId
		end

		if slot5 then
			slot0_1:StopPreVoice()

			slot11 = pg.CriMgr.GetInstance()

			slot11:PlaySoundEffect_V3(slot5, function (slot0)
				if slot0 then
					slot9_1 = slot0:GetLength() * 0.001
				end

				slot10_1()
			end)

			slot0_1.preVoiceContent = slot5
		else
			slot10_1()
		end
	end
end

slot0_0.StopPreVoice = function(slot0)
	if slot0.preVoiceContent ~= nil then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0.preVoiceContent)
	end
end

slot0_0.ShowPanel = function(slot0)
	slot0.anim:Play("anim_ShipGiftUI_success_re")
end

slot0_0.PlayAddValueAnimation = function(slot0_1)
	local slot1
	setActive(slot0_1.intimacyAddValueText, true)

	slot0_1.intimacyAddValueText.localPosition = Vector2(slot0_1.intimacyAddValuePos.x, slot0_1.intimacyAddValuePos.y)
	slot1 = slot0_1:managedTween(LeanTween.moveY, nil, slot0_1.intimacyAddValueText, slot0_1.intimacyAddValuePos.y + 20, 0.35)

	slot1:setOnComplete(System.Action(function ()
		setActive(slot0_1.intimacyAddValueText, false)
	end))
end

slot0_0.ClickBackGift = function(slot0)
	slot0:StopWaitClickTimer()
	slot0:StopAutoClickTimer()
	slot0:ShowPanel()
	ShipExpressionHelper.SetExpression(slot0.painting:GetChild(0), slot0.shipVO:getPainting())
end

slot0_0.StopWaitClickTimer = function(slot0)
	if slot0.waitClickTimer then
		slot0.waitClickTimer:Stop()

		slot0.waitClickTimer = nil
	end
end

slot0_0.StopAutoClickTimer = function(slot0)
	if slot0.autoClickTimer then
		slot0.autoClickTimer:Stop()

		slot0.autoClickTimer = nil
	end
end

slot0_0.OnSelectItem = function(slot0, slot1, slot2)
	slot0.selectIndex = slot2
	slot0.selectCnt = ShipGiftTools.GetNeedMinCnt(slot0.shipVO, slot0.giftList[slot2 + 1])

	slot0:RefreshScroll()
end

slot0_0.OnRefreshUseItemCnt = function(slot0, slot1, slot2)
	slot0.selectCnt = slot2
end

slot0_0.onBackPressed = function(slot0)
	if slot0.waitClickTimer then
		slot0:ClickBackGift()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

return slot0_0
