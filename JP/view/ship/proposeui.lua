local slot1, slot0_0
slot0_0 = class("ProposeUI", import("..base.BaseUI"))
slot1 = {
	1,
	2,
	3,
	4,
	4,
	5,
	5,
	7,
	7,
	7,
	7,
	6,
	7
}
slot0_0.nationSpriteIndex = {
	us = 1,
	de = 4,
	cm = 0,
	cn = 5,
	np = 9,
	um = 11,
	en = 2,
	jp = 3,
	mnf = 8,
	bili = 10,
	ff = 7,
	sn = 6
}

slot0_0.getUIName = function(slot0)
	return "ProposeUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.contextData
	slot2 = {}
	slot3 = nil

	if slot1.shipId then
		slot3 = getProxy(BayProxy):getShipById(slot1.shipId):getConfigTable().nationality
	elseif slot1.group then
		slot3 = slot1.group:getNation()
	elseif slot1.skinId then
		slot3 = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot1.skinId].ship_group).nationality
	end

	if slot3 then
		table.insert(slot2, string.lower("ui/Propose" .. Nation.Nation2Side(slot3) .. "UI"))
	end

	return table.insertto(slot2, slot0_0.super.getResource(slot0))
end

slot0_0.setShip = function(slot0, slot1)
	slot0.shipVO = slot1
	slot0.proposeType = slot0.shipVO:getProposeType()

	slot0:setShipGroupID(slot0.shipVO:getGroupId())
end

slot0_0.setShipGroupID = function(slot0, slot1)
	slot0.shipGroupID = slot1
end

slot0_0.setWeddingReviewSkinID = function(slot0, slot1)
	slot0.reviewSkinID = slot1
end

slot0_0.setBagProxy = function(slot0, slot1)
	slot0.bagProxy = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot5
	slot0_1.storybg = slot0_1._tf:Find("close/bg")
	slot0_1.bgAdd = slot0_1._tf:Find("add")

	setActive(slot0_1.storybg, false)
	setActive(slot0_1.bgAdd, false)

	slot0_1.targetActorTF = slot0_1._tf:Find("actor_middle")
	slot0_1.maskTF = slot0_1._tf:Find("mask")
	slot0_1.skipBtn = slot0_1._tf:Find("skip_button")
	slot0_1.actorPainting = nil
	slot0_1.materialFace = slot0_1._tf:Find("Resource/face"):GetComponent(typeof(Image)).material
	slot0_1.materialPaint = slot0_1._tf:Find("Resource/paint"):GetComponent(typeof(Image)).material
	slot0_1.finishCallback = slot0_1.contextData.finishCallback
	slot0_1.commonTF = GameObject.Find("OverlayCamera/Overlay/UIMain/common")
	slot0_1.exchangePanel = slot0_1._tf:Find("exchange_panel")
	slot1 = slot0_1.exchangePanel:Find("window/msg_panel/content")

	setText(slot1:Find("text"), i18n("word_propose_cost_tip2"))

	for slot6, slot7 in ipairs(pg.gameset.vow_prop_conversion.description) do
		local slot8_1
		slot8_1 = Drop.New({
			count = 1,
			type = DROP_TYPE_ITEM,
			id = slot7
		})

		updateDrop(slot1:Find("icon_" .. slot6), slot8_1)
		onButton(slot0_1, slot1:Find("icon_" .. slot6), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot8_1)
		end, SFX_PANEL)
	end

	slot5 = slot0_1.exchangePanel

	onButton(slot0_1, slot5:Find("bg"), function ()
		slot0_1:hideExchangePanel()
	end, SFX_CANCEL)

	slot5 = slot0_1.exchangePanel

	onButton(slot0_1, slot5:Find("window/top/btnBack"), function ()
		slot0_1:hideExchangePanel()
	end, SFX_CANCEL)

	slot5 = slot0_1.exchangePanel

	onButton(slot0_1, slot5:Find("window/button_container/cancel"), function ()
		slot0_1:hideExchangePanel()
	end, SFX_CANCEL)

	slot5 = slot0_1.exchangePanel

	onButton(slot0_1, slot5:Find("window/button_container/confirm"), function ()
		if getProxy(BagProxy):getItemCountById(ITEM_ID_FOR_PROPOSE) > 0 then
			slot0_1:emit(ProposeMediator.EXCHANGE_TIARA)
		else
			ItemTipPanel.ShowRingBuyTip()
		end

		slot0_1:hideExchangePanel()
	end, SFX_CONFIRM)

	slot0_1.tweenList = {}
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:emit(ProposeMediator.HIDE_SHIP_MAIN_WORD)

	if slot0_1.commonTF then
		setActive(slot0_1.commonTF, false)
	end

	if slot0_1.contextData.review then
		slot0_1.weddingReview = true
		slot0_1.proposeType = slot0_1.contextData.group:getProposeType()
		slot0_1.bgName = Nation.Nation2BG(slot0_1.contextData.group:getNation()) or Nation.Nation2BG(0)

		onButton(slot0_1, slot0_1.skipBtn, function ()
			slot0_1:closeView()
		end, SFX_CANCEL)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
		slot0_1:doPlay()
	else
		slot0_1:doMain()
	end
end

slot0_0.doPlay = function(slot0)
	setActive(slot0.skipBtn, slot0.weddingReview)
	slot0:setMask(true)
	pg.BgmMgr.GetInstance():TempPlay("wedding")
	slot0:showProposePanel()
end

slot0_0.doMain = function(slot0_1)
	local slot1_1, slot2_1
	onButton(slot0_1, slot0_1.skipBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("close0"), function ()
		if slot0_1.proposeEndFlag then
			slot0_1:DisplayRenamePanel()
		else
			slot0_1:closeView()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("close_end"), function ()
		if slot0_1.proposeEndFlag then
			slot0_1:DisplayRenamePanel()
		else
			slot0_1:closeView()
		end
	end, SFX_CANCEL)

	slot1_1 = slot0_1.shipVO:getConfigTable().nationality
	slot2_1 = "Propose" .. Nation.Nation2Side(slot1_1) .. "UI"
	slot0_1.bgName = Nation.Nation2BG(slot1_1) or Nation.Nation2BG(0)

	PoolMgr.GetInstance():GetUI(slot2_1, true, function (slot0)
		local slot1, slot2, slot3, slot4, slot7, slot8, slot5_2, slot6_2
		if slot0_1.exited then
			PoolMgr.GetInstance():ReturnUI(slot2_1, slot0)

			return
		end

		slot0_1.window = tf(slot0)

		setParent(tf(slot0), slot0_1._tf:Find("window"))

		slot0_1.intimacyTF = slot0_1.window:Find("intimacy/icon")
		slot0_1.intimacyValueTF = slot0_1.window:Find("intimacy/value")
		slot0_1.button = slot0_1.window:Find("button")
		slot0_1.giftButton = slot0_1.window:Find("giftBtn")
		slot0_1.intimacyDesc = slot0_1.window:Find("desc")
		slot0_1.intimacydescTime = slot0_1.window:Find("descPic/desc_time")
		slot0_1.intimacyDescPic = slot0_1.window:Find("descPic")
		slot0_1.intimacyBuffDesc = slot0_1.window:Find("desc_buff")
		slot0_1._paintingTF = slot0_1.window:Find("paintMask/paint")
		slot0_1.intimacyAchieved = slot0_1.window:Find("intimacy/achieved")
		slot0_1.intimacyNoAchieved = slot0_1.window:Find("intimacy/no_achieved")
		slot0_1.ringAchieved = slot0_1.window:Find("ringCount/achieved")
		slot0_1.ringNoAchieved = slot0_1.window:Find("ringCount/no_achieved")
		slot0_1.ringValue = slot0_1.window:Find("ringCount/value")
		slot0_1.nameTF = slot0_1.window:Find("title1/Text")
		slot0_1.shipNameTF = slot0_1.window:Find("title2/Text")
		slot0_1.campTF = slot0_1.window:Find("Camp")
		slot0_1.doneTF = slot0_1.window:Find("done")
		slot0_1.CampSprite = slot0_1.window:Find("CampSprite")

		setActive(slot0_1.window, true)
		setText(slot0_1.nameTF, slot0_1.player.name)
		setText(slot0_1.shipNameTF, slot0_1.shipVO:getName())

		if slot0_1.CampSprite then
			slot1 = getImageSprite(slot0_1.CampSprite:Find(Nation.Nation2Print(slot1_1)))

			if not slot1 then
				warning("找不到印花, shipConfigId: " .. slot0_1.shipVO.configId)
				setActive(slot0_1.campTF, false)
			else
				setImageSprite(slot0_1.campTF, slot1, false)
				setActive(slot0_1.campTF, true)
			end
		end

		setIntimacyIcon(slot0_1.intimacyTF, slot0_1.shipVO:getIntimacyIcon())

		slot1, slot2 = slot0_1.shipVO:getIntimacyDetail()

		setText(slot0_1.intimacyValueTF, i18n("propose_intimacy_tip", slot2))

		if slot2 >= 100 then
			setTextColor(slot0_1.intimacyValueTF, Color.white)
		else
			setTextColor(slot0_1.intimacyValueTF, Color.New(0.5843137254901961, 0.5215686274509804, 0.40784313725490196))
		end

		setActive(slot0_1.intimacyAchieved, slot0_1.shipVO.propose or slot2 >= 100)
		setActive(slot0_1.intimacyNoAchieved, slot2 < 100 and not slot0_1.shipVO.propose)
		slot0_1:onUpdateItemCount()
		setActive(slot0_1.doneTF, slot0_1.shipVO.propose)

		slot3, slot4 = slot0_1.shipVO:getIntimacyInfo()

		if slot0_1.shipVO.propose then
			if slot0_1.intimacyDescPic then
				setActive(slot0_1.intimacyDescPic, true)
				slot0_1:onUpdateIntimacydescTime(slot0_1.shipVO.proposeTime)
			end

			if slot0_1.intimacyDesc then
				setActive(slot0_1.intimacyDesc, not slot0_1.intimacyDescPic)
				setText(slot0_1.intimacyDesc, slot0_1:getProposeText())
			end
		else
			if slot0_1.intimacyDesc and GetComponent(slot0_1.intimacyDesc, "VerticalText") then
				GetComponent(slot0_1.intimacyDesc, "VerticalText").enabled = false
			end

			if slot0_1.intimacyDescPic then
				setActive(slot0_1.intimacyDescPic, false)
			end

			if slot0_1.intimacyDesc then
				setActive(slot0_1.intimacyDesc, true)
				setText(slot0_1.intimacyDesc, i18n(slot4, slot0_1.shipVO.name))
			end
		end

		setText(slot0_1.intimacyBuffDesc, "*" .. i18n(slot4 .. "_buff"))
		slot0_1:loadChar()
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
		setActive(slot0_1.button, not slot0_1.shipVO:ShowPropose())

		slot5_2 = not slot0_1.shipVO.propose and slot1 <= slot2
		slot6_2 = slot0_1.shipVO.propose
		slot6_2 = slot6_2 and not slot0_1.shipVO:ShowPropose()
		slot7 = slot0_1.button
		slot8 = slot7
		slot7.GetComponent(slot8, typeof(Button)).interactable = slot5_2 or slot6_2

		onButton(slot0_1, slot0_1.button, function ()
			local slot1, slot2
			if slot5_2 then
				local slot0_3
				slot0_3 = slot0_1.bagProxy:getItemCountById(slot0_1:getProposeItemId())

				if slot0_3 < 1 then
					if slot0_1.proposeType == "imas" then
						slot0_1:showExchangePanel()
					else
						ItemTipPanel.ShowRingBuyTip()
					end

					return
				end

				slot1, slot2 = ShipStatus.ShipStatusCheck("onPropose", slot0_1.shipVO)

				if not slot1 then
					pg.TipsMgr.GetInstance():ShowTips(slot2)

					return
				end

				slot0_1:checkPaintingRes(slot0_1.shipVO, function ()
					local slot0
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						content = i18n("word_propose_cost_tip" .. (slot0_1.proposeType == "imas" and "1" or ""), slot0_3),
						onYes = function ()
							if slot0_1.intimacydescTime then
								slot0_1:onUpdateIntimacydescTime(pg.TimeMgr.GetInstance():GetServerTime())
							end

							slot0_1:hideWindow()
							setActive(slot0_1.window, false)
							slot0_1:doPlay()
						end
					})
				end)

				return
			end

			if slot6_2 then
				slot0_1.afterRegisterCall = function()
					slot0_1.afterRegisterCall = nil

					pg.TipsMgr.GetInstance():ShowTips(i18n("word_propose_switch_tip"))
					slot0_1:closeView()
				end

				slot0_1:emit(ProposeMediator.REGISTER_SHIP, slot0_1.shipVO.id)
			else
				slot0_1:closeView()
			end
		end, SFX_PANEL)
		setActive(slot0_1.giftButton, not LOCK_SHIP_GIFT)
		onButton(slot0_1, slot0_1.giftButton, function ()
			if LOCK_SHIP_GIFT then
				return
			end

			slot0_1:emit(ProposeMediator.GIFT_SHIP, slot0_1.shipVO.id)
		end, SFX_PANEL)
	end)
end

slot0_0.getProposeText = function(slot0)
	slot1 = ""

	if PLATFORM_CODE == PLATFORM_CH or PLATFORM_CODE == PLATFORM_CHT then
		slot1 = i18n("intimacy_desc_propose", pg.TimeMgr.GetInstance():ChieseDescTime(slot0.shipVO.proposeTime, true))

		if not IsNil(GetComponent(slot0.intimacyDesc, "VerticalText")) then
			GetComponent(slot0.intimacyDesc, "VerticalText").enabled = true
			slot1 = i18n("intimacy_desc_propose_vertical", pg.TimeMgr.GetInstance():ChieseDescTime(slot0.shipVO.proposeTime, true))
		end
	elseif PLATFORM_CODE == PLATFORM_KR then
		slot1 = i18n("intimacy_desc_propose", pg.TimeMgr.GetInstance():STimeDescS(slot0.shipVO.proposeTime, "%Y년%m월%d일", true))

		if not IsNil(GetComponent(slot0.intimacyDesc, "VerticalText")) then
			GetComponent(slot0.intimacyDesc, "VerticalText").enabled = true
			slot1 = i18n("intimacy_desc_propose_vertical", pg.TimeMgr.GetInstance():STimeDescS(slot0.shipVO.proposeTime, "%Y년%m월%d일"))
		end
	else
		slot1 = i18n("intimacy_desc_propose", pg.TimeMgr.GetInstance():STimeDescS(slot0.shipVO.proposeTime, "%Y/%m/%d", true))

		if not IsNil(GetComponent(slot0.intimacyDesc, "VerticalText")) then
			GetComponent(slot0.intimacyDesc, "VerticalText").enabled = true
			slot1 = i18n("intimacy_desc_propose_vertical", pg.TimeMgr.GetInstance():STimeDescS(slot0.shipVO.proposeTime, "%Y/%m/%d"))
		end
	end

	return slot1
end

slot0_0.getProposeItemId = function(slot0)
	if slot0.proposeType == "imas" then
		return ITEM_ID_FOR_PROPOSE_IMAS
	else
		return ITEM_ID_FOR_PROPOSE
	end
end

slot0_0.onUpdateItemCount = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.bagProxy:getItemCountById(slot0_1:getProposeItemId())

	setActive(slot0_1.ringAchieved, slot0_1.shipVO.propose or slot1 > 0)
	setActive(slot0_1.ringNoAchieved, slot1 <= 0 and not slot0_1.shipVO.propose)
	setText(slot0_1.ringValue, i18n(slot0_1.proposeType == "imas" and "intimacy_desc_tiara" or "intimacy_desc_ring"))

	if slot0_1.shipVO.propose or slot1 > 0 then
		setTextColor(slot0_1.ringValue, Color.white)
	else
		setTextColor(slot0_1.ringValue, Color.New(0.5843137254901961, 0.5215686274509804, 0.40784313725490196))
	end

	if slot0_1.proposeType == "imas" then
		slot2 = not slot0_1.shipVO.propose and slot1 == 0

		setActive(slot0_1.window:Find("ringCount/bg_exchange"), slot2)
		setActive(slot0_1.window:Find("ringCount/icon/btn_exchange"), slot2)
		onButton(slot0_1, slot0_1.window:Find("ringCount/icon/btn_exchange"), function ()
			slot0_1:showExchangePanel()
		end, SFX_PANEL)
	else
		setActive(slot0_1.window:Find("ringCount/icon/base"), PLATFORM_CODE ~= PLATFORM_CH)
		setActive(slot0_1.window:Find("ringCount/icon/hx"), PLATFORM_CODE == PLATFORM_CH)
	end
end

slot0_0.onUpdateIntimacydescTime = function(slot0, slot1)
	slot2 = nil

	setText(slot0.intimacydescTime, pg.TimeMgr.GetInstance():STimeDescS(slot1, PLATFORM_CODE == PLATFORM_JP and (slot0.proposeType == "imas" and "%Y.%m.%d" or "%B.%d,    %y") or PLATFORM_CODE == PLATFORM_US and "%B %d, %Y" or slot0.proposeType == "imas" and i18n("intimacy_desc_day") .. " %Y.%m.%d" or "%B.%d,    %y"))
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.exchangePanel) then
		slot0:hideExchangePanel()

		return
	end

	if slot0.window and isActive(slot0.window) then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot0._tf:Find("close_end"))
	end
end

slot0_0.willExit = function(slot0)
	local slot1
	if slot0._currentVoice then
		slot0._currentVoice:PlaybackStop()
	end

	slot0._currentVoice = nil

	pg.BgmMgr.GetInstance():ContinuePlay()

	if not IsNil(slot0.actorPainting) then
		slot1 = tf(slot0.actorPainting)

		if slot1:Find("temp_mask") then
			Destroy(slot1:Find("temp_mask"))
		end

		slot1:GetComponent(typeof(Image)).material = nil

		PoolMgr.GetInstance():ReturnPainting(slot0.paintingName, slot0.actorPainting)

		slot0.actorPainting = nil
	end

	if slot0.delayTId then
		LeanTween.cancel(slot0.delayTId)
	end

	if slot0.commonTF then
		setActive(slot0.commonTF, true)
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.l2dChar then
		slot0.l2dChar:ClearPics()

		slot0.l2dChar = nil
	end

	if slot0.live2dRequestId then
		pg.Live2DMgr.GetInstance():StopLoadingLive2d(slot0.live2dRequestId)

		slot0.live2dRequestId = nil
	end

	if slot0._delayVoiceTweenID then
		LeanTween.cancel(slot0._delayVoiceTweenID)

		slot0._delayVoiceTweenID = nil
	end

	if slot0.tweenList then
		cancelTweens(slot0.tweenList)

		slot0.tweenList = nil
	end

	if slot0.contextData.callback then
		slot0.contextData.callback()
	end

	if slot0.finishCallback then
		slot0.finishCallback()

		slot0.finishCallback = nil
	end
end

slot0_0.setMask = function(slot0, slot1)
	setActive(slot0.maskTF, slot1)
end

slot0_0.bgAddAnimation = function(slot0, slot1)
	setActive(slot0.storybg, true)
	slot0:showbgAdd(true, slot1)
end

slot0_0.showbgChurch = function(slot0_1)
	table.insert(slot0_1.tweenList, LeanTween.scale(slot0_1.storybg, Vector3(1, 1, 1), 6).uniqueId)
	setActive(slot0_1.churchLight, true)
	table.insert(slot0_1.tweenList, LeanTween.delayedCall(6, System.Action(function ()
		setActive(slot0_1.churchLight, false)
	end)).uniqueId)
end

slot0_0.showbgAdd = function(slot0, slot1, slot2)
	table.insert(slot0.tweenList, LeanTween.alphaCanvas(GetOrAddComponent(slot0.bgAdd, typeof(CanvasGroup)), slot1 and 0 or 1, slot2):setFrom(slot1 and 1 or 0).uniqueId)
	setActive(slot0.bgAdd, true)
end

slot0_0.showBlackBG = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot6
	slot6 = GetOrAddComponent(slot0_1.blackBG, typeof(CanvasGroup))

	setActive(slot0_1.blackBG, true)
	table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot6, slot1_1 and 0 or 1, slot2):setFrom(slot1_1 and 1 or 0):setOnComplete(System.Action(function ()
		if slot1_1 then
			setActive(slot0_1.blackBG, false)
		end

		if slot3_1 then
			slot3_1()
		end
	end)).uniqueId)
end

slot0_0.showPainting = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {}

	if slot1_1 then
		table.insert(slot4, function (slot0)
			slot0_1:loadChar(slot0_1.targetActorTF, "duihua", slot0)
		end)
	end

	seriesAsync(slot4, function ()
		table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(GetOrAddComponent(slot0_1.targetActorTF, typeof(CanvasGroup)), slot1_1 and 1 or 0, slot2_1):setFrom(slot1_1 and 0 or 1):setOnComplete(System.Action(function ()
			if slot3_1 then
				slot3_1()
			end
		end)).uniqueId)
	end)
end

slot0_0.Live2DProposeDelayTime = 2

slot0_0.showLive2D = function(slot0_1, slot1_1)
	local slot3, slot5
	slot3 = slot0_1.targetActorTF

	setActive(slot3:Find("fitter"), false)

	slot3 = slot0_1.targetActorTF

	setActive(slot3:Find("live2d"), true)

	slot5 = LeanTween.alphaCanvas(GetOrAddComponent(slot0_1.targetActorTF, typeof(CanvasGroup)), 1, slot0_0.Live2DProposeDelayTime)
	slot5 = slot5:setFrom(0)

	table.insert(slot0_1.tweenList, slot5:setOnComplete(System.Action(function ()
		slot0_1:changeParamaterValue("Paramring", 1)
		slot0_1.l2dChar:SetAction(pg.AssistantInfo.action2Id[slot1_1])
	end)).uniqueId)
end

slot0_0.changeParamaterValue = function(slot0, slot1, slot2)
	local slot3
	if not slot1 or string.len(slot1) == 0 then
		return
	end

	slot3 = slot0.l2dChar:GetCubismParameter(slot1)

	if not slot3 then
		return
	end

	slot0.l2dChar:AddParameterValue(slot3, slot2, CubismParameterBlendMode.Override)
end

slot0_0.hideWindow = function(slot0)
	local slot4, slot1_1
	slot1_1 = GetOrAddComponent(slot0.window, typeof(CanvasGroup))
	slot1_1.interactable = false
	slot4 = LeanTween.alphaCanvas(slot1_1, 0, 0.2)
	slot4 = slot4:setFrom(1)

	table.insert(slot0.tweenList, slot4:setOnComplete(System.Action(function ()
		slot1_1.interactable = true
	end)).uniqueId)
end

slot0_0.stampWindow = function(slot0_1)
	local slot5, slot1_1, slot2_1
	slot0_1.proposeEndFlag = true

	slot0_1:loadChar(nil, nil, function ()
	end)
	setActive(slot0_1.window, true)
	setActive(slot0_1.button, false)
	setActive(slot0_1.giftButton, false)
	setActive(slot0_1.targetActorTF:Find("live2d"), false)

	slot1_1 = nil

	if slot0_1.intimacyDescPic then
		setActive(slot0_1.intimacyDescPic, true)

		slot1_1 = GetOrAddComponent(slot0_1.intimacyDescPic, typeof(CanvasGroup))
	end

	if slot0_1.intimacyDesc then
		setActive(slot0_1.intimacyDesc, not slot0_1.intimacyDescPic)
		setText(slot0_1.intimacyDesc, slot0_1:getProposeText())

		slot1_1 = GetOrAddComponent(slot0_1.intimacyDesc, typeof(CanvasGroup))
	end

	setText(slot0_1.intimacyBuffDesc, "")
	setActive(slot0_1.doneTF, false)

	slot1_1.alpha = 0
	slot2_1 = GetOrAddComponent(slot0_1.window, typeof(CanvasGroup))
	slot2_1.interactable = false
	slot5 = LeanTween.alphaCanvas(slot2_1, 1, 0.8)

	table.insert(slot0_1.tweenList, slot5:setFrom(0).uniqueId)
	table.insert(slot0_1.tweenList, LeanTween.delayedCall(1.5, System.Action(function ()
		table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot1_1, 1, 2):setFrom(0).uniqueId)
	end)).uniqueId)

	slot0_1.delayTId = LeanTween.delayedCall(5, System.Action(function ()
		if not slot2_1 then
			return
		end

		slot2_1.interactable = true

		setActive(slot0_1.doneTF, true)
		slot0_1:setMask(false)
		setActive(slot0_1._tf:Find("close_end"), true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_SEAL)
	end)).id
end

slot0_0.showProposePanel = function(slot0_1)
	local slot1, slot2
	slot1 = {}
	slot0_1.proposeSkin = ShipGroup.getProposeSkin(slot0_1.shipGroupID)

	if slot0_1.proposeSkin and slot0_1.actorPainting then
		slot2 = tf(slot0_1.actorPainting)

		if slot2:Find("temp_mask") then
			Destroy(slot2:Find("temp_mask"))
		end

		slot2:GetComponent(typeof(Image)).material = nil

		PoolMgr.GetInstance():ReturnPainting(slot0_1.paintingName, slot0_1.actorPainting)

		slot0_1.actorPainting = nil
	end

	if not slot0_1.proposePanel then
		table.insert(slot1, function (slot0_2)
			local slot2, slot1_2
			slot1_2 = "ProposeRingUI"
			slot2 = PoolMgr.GetInstance()

			slot2:GetUI(slot1_2, true, function (slot0)
				local slot1, slot2, slot5, slot4_3
				if slot0_1.exited then
					PoolMgr.GetInstance():ReturnUI(slot1_2, slot0)

					return
				end

				slot0_1.proposePanel = tf(slot0)

				setParent(tf(slot0), slot0_1._tf:Find("contain"))
				eachChild(slot0_1.proposePanel:Find("ringBox"), function (slot0)
					setActive(slot0, slot0.name == slot0_1.proposeType)

					if slot0.name == slot0_1.proposeType then
						slot0_1.ringBoxTF = slot0
					end
				end)

				slot0_1.ringBoxCG = GetOrAddComponent(slot0_1.ringBoxTF, typeof(CanvasGroup))
				slot0_1.ringBoxFull = slot0_1.ringBoxTF:Find("full")
				slot0_1.churchBefore = slot0_1.proposePanel:Find("before")
				slot0_1.churchLight = slot0_1.churchBefore:Find("light")

				setParent(slot0_1.churchLight, slot0_1._tf)
				slot0_1.churchLight:SetSiblingIndex(2)

				slot0_1.blackBG = slot0_1.churchBefore:Find("blackbg")
				slot0_1.doorLightBG = slot0_1.churchBefore:Find("door_light")
				slot0_1.door = slot0_1.churchBefore:Find("door")
				slot0_1.doorAni = GetOrAddComponent(slot0_1.door, "SpineAnimUI")

				setParent(slot0_1.churchBefore, slot0_1._tf:Find("contain"))

				slot0_1.ringTipTF = slot0_1.proposePanel:Find("tip")
				slot0_1.ringTipCG = GetOrAddComponent(slot0_1.ringTipTF, typeof(CanvasGroup))

				setText(slot0_1.ringTipTF:Find("Text"), i18n(slot0_1.proposeType == "imas" and "word_propose_tiara_tip" or "word_propose_ring_tip"))
				setActive(slot0_1.ringTipTF:Find("finger"), false)
				LoadImageSpriteAsync(slot0_1.bgName, slot0_1.storybg)

				slot0_1.storybg.localScale = Vector3(1.2, 1.2, 1.2)
				slot1 = slot0_1.weddingReview and slot0_1.reviewSkinID
				slot1 = slot1 or slot0_1.shipVO:getSkinId()
				slot0_1.handId = pg.ship_skin_template[slot1].hand_id
				slot2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y%m%d", true)

				if SPECIAL_PROPOSE and SPECIAL_PROPOSE[1] == slot2 then
					for slot6, slot7 in ipairs(SPECIAL_PROPOSE[2]) do
						if slot7[1] == slot1 then
							slot0_1.handId = slot7[2]
						end
					end
				end

				slot4_3 = ({
					default = "",
					meta = "Meta_",
					imas = "Imas_"
				})[slot0_1.proposeType] .. "ProposeHand_" .. slot0_1.handId
				slot0_1.handName = slot4_3
				slot5 = PoolMgr.GetInstance()

				slot5:GetUI(slot4_3, true, function (slot0)
					if slot0_1.exited then
						PoolMgr.GetInstance():ReturnUI(slot4_3, slot0)

						return
					end

					slot0_1.transHand = tf(slot0)

					setActive(slot0_1.transHand, false)
					setParent(slot0_1.transHand, slot0_1.proposePanel)
					slot0_1.transHand:SetAsFirstSibling()

					slot0_1.handTF = slot0_1.transHand:Find("hand")
					slot0_1.ringTF = slot0_1.transHand:Find("ring")
					slot0_1.ringCG = GetOrAddComponent(slot0_1.ringTF, typeof(CanvasGroup))
					slot0_1.ringAnim = slot0_1.ringTF:GetComponent(typeof(Animator))
					slot0_1.ringAnim.enabled = false
					slot0_1.ringLight = slot0_1.ringTF:Find("ring_light")
					slot0_1.ringLightCG = GetOrAddComponent(slot0_1.ringLight, typeof(CanvasGroup))

					slot0_2()
				end)
			end)
		end)
	end

	table.insert(slot1, function (slot0_2)
		table.insert(slot0_1.tweenList, LeanTween.scale(slot0_1.door, Vector3(2.1, 2.1, 2.1), 4).uniqueId)
		slot0_1.doorAni:SetActionCallBack(function (slot0)
			if slot0 == "FINISH" then
				slot0_1.doorAni:SetActionCallBack(nil)
				setActive(slot0_1.door, false)
				slot0_1:showBlackBG(true, 0.1)
				setActive(slot0_1.doorLightBG, false)
				slot0_2()
			end
		end)
		table.insert(slot0_1.tweenList, LeanTween.delayedCall(2, System.Action(function ()
			slot0_1:showbgAdd(false, 2)
		end)).uniqueId)
		table.insert(slot0_1.tweenList, LeanTween.alpha(rtf(slot0_1.doorLightBG), 1, 2):setFrom(0).uniqueId)
		slot0_1:showBlackBG(false, 0.1)
		slot0_1.doorAni:SetAction("OPEN", 0)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOOR)
	end)
	table.insert(slot1, function (slot0_2)
		local slot1
		slot1 = slot0_1.handTF
		slot1:GetComponent(typeof(Image)).color = Color.New(1, 1, 1, 0)
		slot1 = slot0_1

		slot1:bgAddAnimation(2)
		table.insert(slot0_1.tweenList, LeanTween.delayedCall(2, System.Action(function ()
			local slot0
			slot0 = slot0_1

			slot0:showPainting(true, 1.5, function ()
				table.insert(slot0_1.tweenList, LeanTween.delayedCall(1.5, System.Action(slot0_2)).uniqueId)
			end)
		end)).uniqueId)
	end)
	table.insert(slot1, function (slot0)
		slot0_1:showBlackBG(false, 1.2, function ()
			slot0_1:showBlackBG(true, 1.2)
		end)
		slot0_1:showPainting(false, 1, slot0)
	end)
	table.insert(slot1, function (slot0)
		setAnchoredPosition(slot0_1.handTF, {
			y = slot0_1.handTF.rect.height
		})
		setAnchoredPosition(slot0_1.ringTF, {
			y = 0
		})
		setActive(slot0_1.proposePanel, true)
		setActive(slot0_1.transHand, true)

		slot0_1.ringBoxCG.alpha = 0
		slot0_1.ringCG.alpha = 0

		slot0()
	end)

	if slot0_1.proposeType ~= "imas" then
		table.insert(slot1, function (slot0_2)
			local slot3
			table.insert(slot0_1.tweenList, LeanTween.alpha(rtf(slot0_1.handTF), 1, 1.2).uniqueId)

			slot3 = LeanTween.moveY(rtf(slot0_1.handTF), 0, 2)

			table.insert(slot0_1.tweenList, slot3:setOnComplete(System.Action(function ()
				table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot0_1.ringBoxCG, 1, 1.5):setFrom(0):setOnComplete(System.Action(slot0_2)).uniqueId)
			end)).uniqueId)
		end)
		table.insert(slot1, function (slot0)
			table.insert(slot0_1.tweenList, LeanTween.alpha(rtf(slot0_1.ringBoxFull), 0, 0.6):setOnComplete(System.Action(slot0)).uniqueId)
			table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot0_1.ringCG, 1, 0.6).uniqueId)
		end)
	end

	table.insert(slot1, function (slot0)
		slot0_1.ringCG.alpha = 1

		slot0_1:setMask(false)
		table.insert(slot0_1.tweenList, LeanTween.delayedCall(0.1, System.Action(slot0)).uniqueId)
	end)
	table.insert(slot1, function (slot0)
		slot0_1.ringAnim.enabled = true

		slot0_1.ringAnim:Play("movein")
		table.insert(slot0_1.tweenList, LeanTween.delayedCall(slot0_1.proposeType == "imas" and 1 or 0.5, System.Action(slot0)).uniqueId)
	end)
	seriesAsync(slot1, function ()
		local slot0, slot2
		slot0 = slot0_1.ringAnim

		slot0:Play("blink")

		slot2 = LeanTween.alphaCanvas(slot0_1.ringTipCG, 1, 1.5)
		slot2 = slot2:setFrom(0)

		table.insert(slot0_1.tweenList, slot2:setOnComplete(System.Action(function ()
			setActive(slot0_1.ringTipTF:Find("finger"), true)
			slot0_1:enableRingDrag(true)
		end)).uniqueId)
	end)
end

slot0_0.ringOn = function(slot0_1)
	if slot0_1.isRingOn then
		return
	end

	setActive(slot0_1.ringTipTF, false)

	slot0_1.isRingOn = true

	slot0_1.ringTF:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
		slot0_1.ringAnim.enabled = false
		slot0_1.isRingOn = false

		if not slot0_1.weddingReview then
			slot0_1:emit(ProposeMediator.ON_PROPOSE, slot0_1.shipVO.id)
		else
			slot0_1:RingFadeout()
		end
	end)

	slot0_1.ringAnim.enabled = true

	slot0_1.ringAnim:Play("wear")

	if slot0_1.handId == "101" then
		table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(GetOrAddComponent(slot0_1.handTF, typeof(CanvasGroup)), 0, 2).uniqueId)
	end
end

slot0_0.enableRingDrag = function(slot0, slot1)
	if not slot0.press then
		slot0:addRingDragListenter()
	end

	slot0.press.enabled = slot1
end

slot0_0.addRingDragListenter = function(slot0_1)
	local slot2, slot1_1
	slot0_1.press = GetOrAddComponent(slot0_1.proposePanel, "EventTriggerListener")
	slot1_1 = nil
	slot2 = slot0_1.press

	slot2:AddBeginDragFunc(function ()
	end)

	slot2 = slot0_1.press

	slot2:AddDragFunc(function (slot0, slot1)
		local slot2
		slot2 = slot1.position

		if not slot1_1 then
			slot1_1 = slot2
		end

		if slot2.y - slot1_1.y > 100 then
			slot0_1:setMask(true)
			slot0_1:ringOn()
			slot0_1:enableRingDrag(false)
		end
	end)

	slot2 = slot0_1.press

	slot2:AddDragEndFunc(function (slot0, slot1)
	end)
end

slot0_0.RingFadeout = function(slot0_1)
	local slot1
	slot1 = {}

	if slot0_1.proposeType == "imas" then
		table.insert(slot1, function (slot0_2)
			local slot1_2
			slot1_2 = slot0_1.ringLight
			slot1_2 = slot1_2:GetChild(0)

			setActive(slot1_2, true)
			table.insert(slot0_1.tweenList, LeanTween.delayedCall(3.5, System.Action(function ()
				setActive(slot1_2, false)
				slot0_2()
			end)).uniqueId)
		end)
	else
		table.insert(slot1, function (slot0)
			table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot0_1.ringLightCG, 0.7, 0.5):setFrom(0).uniqueId)
			table.insert(slot0_1.tweenList, LeanTween.scale(slot0_1.ringLight, Vector3(8, 8, 8), 1).uniqueId)
			table.insert(slot0_1.tweenList, LeanTween.rotate(slot0_1.ringLight, 90, 3):setOnComplete(System.Action(slot0)).uniqueId)
		end)
		table.insert(slot1, function (slot0)
			table.insert(slot0_1.tweenList, LeanTween.delayedCall(0.5, System.Action(slot0)).uniqueId)
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1:displayShipWord("propose")
	end)
	table.insert(slot0_1.tweenList, LeanTween.delayedCall(1.2, System.Action(function ()
		slot0_1:showbgAdd(false, 1.8)
	end)).uniqueId)
	table.insert(slot0_1.tweenList, LeanTween.delayedCall(3.2, System.Action(function ()
		setActive(slot0_1.proposePanel, false)
		slot0_1:showbgAdd(true, 2)
	end)).uniqueId)
end

slot0_0.displayShipWord = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot9, slot4_1, slot7_1
	slot3, slot4_1, slot5 = ShipWordHelper.GetWordAndCV(ShipGroup.getDefaultSkin(slot0_1.shipGroupID).id, slot1)
	slot6 = nil
	slot7_1 = ShipWordHelper.GetL2dCvCalibrate((not slot0_1.reviewSkinID or slot0_1.reviewSkinID) and (not slot0_1.proposeSkin or slot0_1.proposeSkin.id) and slot0_1.shipVO:getSkinId(), slot1)

	slot0_1:showStoryUI(slot5)

	if slot4_1 then
		local slot8_1
		slot8_1 = function()
			if slot0_1._currentVoice then
				slot0_1._currentVoice:PlaybackStop()
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_1, function (slot0)
				slot0_1._currentVoice = slot0
			end)
		end

		slot9 = slot0_0.Live2DProposeDelayTime

		if not slot0_1:useL2dOrPainting() then
			slot9 = 0
		end

		table.insert(slot0_1.tweenList, LeanTween.delayedCall(slot9, System.Action(function ()
			if slot0_1.l2dChar and slot7_1 and slot7_1 ~= 0 then
				slot0_1._delayVoiceTweenID = LeanTween.delayedCall(slot7_1, System.Action(function ()
					slot8_1()

					slot0_1._delayVoiceTweenID = nil
				end)).uniqueId
			else
				slot8_1()
			end
		end)).uniqueId)
	end
end

slot0_0.useL2dOrPainting = function(slot0)
	return checkABExist("live2d/" .. string.lower(slot0.paintingName))
end

slot0_0.showStoryUI = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if not slot0_1.storyTF then
		table.insert(slot2, function (slot0_2)
			local slot2, slot1_2
			slot1_2 = "ProposeStoryUI"
			slot2 = PoolMgr.GetInstance()

			slot2:GetUI(slot1_2, true, function (slot0)
				local slot2, slot3
				if slot0_1.exited then
					PoolMgr.GetInstance():ReturnUI(slot1_2, slot0)

					return
				end

				slot0_1.storyTF = tf(slot0)
				slot3 = slot0_1._tf

				setParent(tf(slot0), slot3:Find("contain"))

				slot0_1.storyCG = GetOrAddComponent(slot0_1.storyTF, typeof(CanvasGroup))
				slot2 = slot0_1.storyTF
				slot0_1.storyContent = slot2:Find("dialogue/content")
				slot2 = slot0_1.storyContent
				slot0_1.typeWriter = slot2:GetComponent(typeof(Typewriter))
				slot2 = slot0_1.storyTF
				slot0_1.targetNameTF = slot2:Find("dialogue/content/name")
				slot2 = slot0_1.storyTF
				slot0_1._renamePanel = slot2:Find("changeName_panel")

				setText(findTF(slot0_1._renamePanel, "frame/name_field/Placeholder"), i18n("rename_input"))
				setActive(slot0_1._renamePanel, false)
				onButton(slot0_1, slot0_1.storyTF, function ()
					local slot0, slot2
					if slot0_1.inTypeWritter then
						slot0_1.typeWriter:setSpeed(slot0_1.typeWritterSpeedUp)

						return
					end

					if not slot0_1.initStory then
						return
					end

					slot2 = LeanTween.alphaCanvas(slot0_1.storyCG, 0, 1)
					slot2 = slot2:setFrom(1)

					table.insert(slot0_1.tweenList, slot2:setOnComplete(System.Action(function ()
						setActive(slot0_1.storyTF, false)
					end)).uniqueId)

					if slot0_1._currentVoice then
						slot0_1._currentVoice:PlaybackStop()
					end

					slot0_1._currentVoice = nil
					slot0 = slot0_1

					slot0:setMask(true)
					table.insert(slot0_1.tweenList, LeanTween.delayedCall(0.5, System.Action(function ()
						if slot0_1.weddingReview then
							slot0_1:closeView()
						else
							slot0_1:initChangeNamePanel()
							slot0_1:stampWindow()
						end
					end)).uniqueId)
				end)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		local slot2, slot3
		if slot0_1:useL2dOrPainting() then
			slot0_1:showLive2D("wedding")
		else
			slot0_1:showPainting(true, 2)
		end

		slot2 = slot0_1.targetNameTF

		setText(slot2:Find("Text"), ShipGroup.getDefaultShipNameByGroupID(slot0_1.shipGroupID))
		setText(slot0_1.storyContent, "")

		slot0_1.storyCG.alpha = 0

		setActive(slot0_1.storyTF, true)

		slot0_1.initStory = false
		slot3 = LeanTween.alphaCanvas(slot0_1.storyCG, 1, 1)
		slot3 = slot3:setFrom(0)
		slot3 = slot3:setDelay(1)

		table.insert(slot0_1.tweenList, slot3:setOnComplete(System.Action(function ()
			if findTF(slot0_1.targetActorTF, "fitter").childCount > 0 then
				ShipExpressionHelper.SetExpression(findTF(slot0_1.targetActorTF, "fitter"):GetChild(0), slot0_1.paintingName, "propose")
			end

			setText(slot0_1.storyContent, slot1_1)

			slot0_1.onWords = true

			if slot1_1 and slot1_1 ~= "" then
				slot0_1:TypeWriter()
			end

			slot0_1.initStory = true

			slot0_1:setMask(false)

			if not slot0_1.weddingReview then
				slot0_1:showTip()
			end
		end)).uniqueId)
	end)
end

slot0_0.TypeWriter = function(slot0_1)
	local slot2
	slot0_1.inTypeWritter = true
	slot0_1.typeWritterSpeedUp = 0.01
	slot2 = slot0_1.typeWriter

	slot2:setSpeed(0.1)

	slot2 = slot0_1.typeWriter

	slot2:Play()

	slot0_1.typeWriter.endFunc = function()
		slot0_1.inTypeWritter = false
		slot0_1.typeWritterSpeedUp = nil
	end
end

slot0_0.loadChar = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot1_1 = slot1_1 or slot0_1._paintingTF
	slot2_1 = slot2_1 or "wedding"
	slot4 = {}

	if not slot0_1.actorPainting then
		table.insert(slot4, function (slot0_2)
			local slot1, slot2
			if slot0_1.reviewSkinID then
				slot0_1.paintingName = pg.ship_skin_template[slot0_1.reviewSkinID].painting
			elseif slot0_1.proposeSkin then
				slot0_1.paintingName = slot0_1.proposeSkin.painting
			else
				slot0_1.paintingName = slot0_1.shipVO:getPainting()
			end

			slot1 = slot0_1.paintingName

			if checkABExist("painting/" .. slot1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1, 0) ~= 0 then
				slot1 = slot1 .. "_n"
			end

			slot2 = PoolMgr.GetInstance()

			slot2:GetPainting(slot1, true, function (slot0)
				local slot1
				slot1 = findTF(slot0, "Touch")

				if not IsNil(slot1) then
					setActive(slot1, false)
				end

				slot0_1.actorPainting = slot0

				ShipExpressionHelper.SetExpression(slot0_1.actorPainting, slot0_1.paintingName, (slot0_1.weddingReview or slot0_1.shipVO and slot0_1.shipVO.propose) and "propose" or nil)
				slot0_2()
			end)

			if checkABExist("live2d/" .. string.lower(slot0_1.paintingName)) then
				slot0_1:createLive2D(slot0_1.paintingName)
			end
		end)
	end

	seriesAsync(slot4, function ()
		local slot0, slot1
		if not IsNil(slot1_1) then
			slot0 = findTF(slot1_1, "fitter")

			assert(slot0, "请添加子物体fitter")

			slot1 = GetOrAddComponent(slot0, "PaintingScaler")
			slot1.FrameName = slot2_1
			slot1.Tween = 1

			setParent(slot0_1.actorPainting, slot0)
		end

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.createLive2D = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.Live2DMgr.GetInstance()
	slot0_1.live2dRequestId = slot2:GetLive2DModelAsync(slot1_1, function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot5_2
		slot1 = slot0.transform

		GetOrAddComponent(slot1, typeof(DftAniEvent))

		slot2 = slot0_1.targetActorTF:Find("live2d")

		HotfixHelper.SetLayerRecursively(slot0, LayerMask.NameToLayer("UI"))
		slot1:SetParent(slot2, true)

		slot3 = nil
		slot3 = (not slot0_1.reviewSkinID or slot0_1.reviewSkinID) and (not slot0_1.proposeSkin or slot0_1.proposeSkin.id) and slot0_1.shipVO:getSkinId()

		Live2DPainting.SetL2dSortingLayer(slot0, LayerWeightConst.L2D_DEFAULT_LAYER)

		slot1.localPosition = BuildVector3(pg.ship_skin_template[slot3].live2d_offset) + Vector3(0, 0, 100)
		slot4 = 52

		if pg.ship_skin_template[slot3].live2d_offset and #pg.ship_skin_template[slot3].live2d_offset >= 4 then
			slot4 = pg.ship_skin_template[slot3].live2d_offset[4]
		end

		slot1.localScale = Vector3(slot4, slot4, slot4)
		slot0_1.l2dChar = GetComponent(slot0, "Live2dChar")
		slot0_1.l2dChar.name = slot1_1
		slot5_2 = pg.AssistantInfo.action2Id.idle

		slot0_1.l2dChar.FinishAction = function(slot0)
			if slot5_2 ~= slot0 then
				slot0_1.l2dChar:SetAction(slot5_2)
			end
		end

		slot0_1.l2dChar:SetAction(slot5_2)

		slot6 = pg.ship_skin_template[slot3]
		slot7 = slot6.lip_sync_gain
		slot8 = slot6.lip_smoothing

		if slot7 and slot7 ~= 0 then
			slot2:GetChild(0):GetComponent("CubismCriSrcMouthInput").Gain = slot7
		end

		if slot1_1 == "mojiaduoer_4" then
			slot0_1.l2dChar:AddParameterValue(slot0_1.l2dChar:GetCubismParameter("ParamAngleX1"), 3, CubismParameterBlendMode.Override)
			slot0_1.l2dChar:AddParameterValue(slot0_1.l2dChar:GetCubismParameter("touch_drag45"), 7, CubismParameterBlendMode.Override)
		end

		slot9 = slot0_1.l2dChar:GetCubismParameter("l2d_hx")

		if slot9 then
			if HXSet.isHx() then
				slot0_1.l2dChar:AddParameterValue(slot9, 1, CubismParameterBlendMode.Override)
			else
				slot0_1.l2dChar:AddParameterValue(slot9, 0, CubismParameterBlendMode.Override)
			end
		end

		if slot8 and slot8 ~= 0 then
			slot2:GetChild(0):GetComponent("CubismCriSrcMouthInput").Smoothing = slot8
		end
	end)
end

slot0_0.showTip = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = slot0_1.proposeSkin

	if not slot1 then
		return
	end

	slot2 = slot0_1.storyTF:Find("tip")

	setText(slot2:Find("Image_bg/Text"), i18n("achieve_propose_tip", slot1.name))
	eachChild(slot2:Find("Image_bg/Image"), function (slot0)
		setActive(slot0, slot0.name == slot0_1.proposeType)
	end)

	slot4 = GetOrAddComponent(slot2, typeof(CanvasGroup))

	setActive(slot2, true)
	table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot4, 1, 0.01):setFrom(0).uniqueId)
	table.insert(slot0_1.tweenList, LeanTween.alphaCanvas(slot4, 0, 1.5):setFrom(1):setDelay(4).uniqueId)
end

slot0_0.initChangeNamePanel = function(slot0_1)
	local slot1, slot2, slot5
	slot2 = slot0_1._renamePanel
	slot5 = slot0_1.shipVO

	setText(slot2:Find("frame/border/title"), i18n("word_propose_changename_title", slot5:getName()))

	slot2 = slot0_1._renamePanel

	setText(slot2:Find("frame/setting_ship_name/text"), i18n("word_propose_changename_tip1"))

	slot2 = slot0_1._renamePanel

	setText(slot2:Find("frame/text"), i18n("word_propose_changename_tip2"))

	slot1 = slot0_1._renamePanel
	slot0_1._renameConfirmBtn = slot1:Find("frame/queren")
	slot1 = slot0_1._renamePanel
	slot0_1._renameCancelBtn = slot1:Find("frame/cancel")
	slot1 = findTF(slot0_1._renamePanel, "frame/setting_ship_name")
	slot0_1._renameToggle = slot1:GetComponent(typeof(Toggle))
	slot1 = slot0_1._renamePanel
	slot0_1._renameRevert = slot1:Find("frame/revert_button")
	slot1 = slot0_1._renamePanel
	slot0_1._closeBtn = slot1:Find("frame/close_btn")

	onButton(slot0_1, slot0_1._renameConfirmBtn, function ()
		local slot0
		slot0 = getInputText(findTF(slot0_1._renamePanel, "frame/name_field"))

		pg.PushNotificationMgr.GetInstance():setSwitchShipName(slot0_1._renameToggle.isOn)
		slot0_1:emit(ProposeMediator.RENAME_SHIP, slot0_1.shipVO.id, slot0)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1._renameRevert, function ()
		setInputText(findTF(slot0_1._renamePanel, "frame/name_field"), slot0_1.shipVO:isRemoulded() and pg.ship_skin_template[slot0_1.shipVO:getRemouldSkinId()].name or pg.ship_data_statistics[slot0_1.shipVO.configId].name)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._renameCancelBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
end

slot0_0.DisplayRenamePanel = function(slot0)
	if slot0.shipVO:IsXIdol() then
		slot0:closeView()
	else
		setParent(slot0._renamePanel, slot0._tf)
		setActive(slot0._renamePanel, true)
		setInputText(findTF(slot0._renamePanel, "frame/name_field"), slot0.shipVO:getName())
		setIntimacyIcon(slot0.intimacyTF, slot0.shipVO:getIntimacyIcon())
	end
end

slot0_0.showExchangePanel = function(slot0)
	setActive(slot0.exchangePanel, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0.exchangePanel)
end

slot0_0.hideExchangePanel = function(slot0)
	setActive(slot0.exchangePanel, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.exchangePanel, slot0._tf)
end

slot0_0.checkPaintingRes = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = {}
	slot4 = slot1:getProposeSkin()

	if slot4 and slot4.id > 0 then
		PaintingGroupConst.AddPaintingNameBySkinID(slot3, slot4.id)
	end

	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = slot3,
		finishFunc = slot2
	})
end

return slot0_0
