local slot1, slot0_0
slot0_0 = class("NewSkinLayer", import("..base.BaseUI"))
slot0_0.PAINT_DURATION = 0.35
slot0_0.STAR_DURATION = 0.5
slot1 = 19

slot0_0.getUIName = function(slot0)
	return "NewSkinUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		ShipSkin.GetBgPrint(slot0.contextData.skinId)
	}, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0, slot1)
	GetSpriteFromAtlasAsync(ShipSkin.GetBgPrint(slot0.contextData.skinId), "", slot1)
end

slot0_0.init = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1._shake = slot1:Find("shake_panel")
	slot1 = slot0_1._tf
	slot0_1._shade = slot1:Find("shade")
	slot1 = slot0_1._shake
	slot0_1._bg = slot1:Find("bg")
	slot1 = slot0_1._bg
	slot0_1._staticBg = slot1:Find("static_bg")
	slot1 = slot0_1._shake
	slot0_1._paintingTF = slot1:Find("paint")
	slot1 = slot0_1._shake
	slot0_1._dialogue = slot1:Find("dialogue")
	slot1 = slot0_1._dialogue
	slot1 = slot1:Find("name")
	slot0_1._skinName = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._shake
	slot0_1._left = slot1:Find("left_panel")
	slot1 = slot0_1._left
	slot0_1._viewBtn = slot1:Find("view_btn")
	slot1 = slot0_1._left
	slot0_1._shareBtn = slot1:Find("share_btn")
	slot1 = slot0_1._shake
	slot0_1.clickTF = slot1:Find("click")
	slot1 = slot0_1._shake
	slot0_1.newTF = slot1:Find("New")
	slot1 = slot0_1._shake
	slot0_1.timelimit = slot1:Find("timelimit")

	setActive(slot0_1.newTF, false)

	slot1 = slot0_1._shake
	slot0_1.changeSkinBtn = slot1:Find("set_skin_btn")
	slot1 = slot0_1._tf
	slot0_1.selectPanel = slot1:Find("select_ship_panel")
	slot0_1.isTimeLimit = slot0_1.contextData.timeLimit

	setActive(slot0_1.timelimit, slot0_1.isTimeLimit)

	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1._tf)

	slot0_1.isLoadBg = false
	slot0_1.selectShipPage = ChangeShipSkinPage.New(slot0_1._parentTf, slot0_1.event)
	slot0_1.selectShipPage.isNew = true

	slot0_1.selectShipPage.hideCallback = function()
		slot0_1:closeView()
	end
end

slot0_0.voice = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:stopVoice()

	slot0._currentVoice = slot1

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1)
end

slot0_0.stopVoice = function(slot0)
	if slot0._currentVoice then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0._currentVoice)
	end

	slot0._currentVoice = nil
end

slot0_0.setSkin = function(slot0_1, slot1_1)
	local slot2
	slot0_1.cg = GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup))
	slot0_1.cg.alpha = 0

	setActive(slot0_1._shade, true)

	slot0_1._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 1)
	slot2 = "star_level_unlock_anim_" .. slot1_1

	if checkABExist("ui/skinunlockanim/" .. slot2) then
		slot0_1:playOpening(function ()
			slot0_1:setSkinPri(slot1_1)
		end, slot2)
	else
		slot0_1:setSkinPri(slot1_1)
	end
end

slot0_0.setSkinPri = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot9, slot2_1, slot8_1
	slot2_1 = slot0_1:loadUISync("getrole")
	slot2_1.layer = LayerMask.NameToLayer("UI")
	slot2_1.transform.localPosition = Vector3(0, 0, -10)

	setParent(slot2_1, slot0_1._tf, false)
	setActive(slot2_1, false)
	onNextTick(function ()
		setActive(slot2_1, true)
	end)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_CHARGET)

	slot0_1.cg.alpha = 1
	slot0_1._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)

	slot0_1:recyclePainting()

	slot0_1._skinConfig = pg.ship_skin_template[slot1]
	slot3 = pg.ship_skin_template[slot1].ship_group
	slot4 = pg.ship_data_statistics[slot0_1._skinConfig.ship_group * 10 + 1]
	slot5 = nil
	slot5 = (not slot0_1._skinConfig.bg_sp or slot0_1._skinConfig.bg_sp == "" or slot0_1._skinConfig.bg_sp) and (slot0_1._skinConfig.bg and #slot0_1._skinConfig.bg > 0 and slot0_1._skinConfig.bg or slot0_1._skinConfig.rarity_bg and #slot0_1._skinConfig.rarity_bg > 0 and slot0_1._skinConfig.rarity_bg)

	if slot5 then
		slot6 = pg.DynamicBgMgr.GetInstance()

		slot6:LoadBg(slot0_1, slot5, slot0_1._bg, slot0_1._staticBg, function (slot0)
			slot0_1.isLoadBg = true
		end, function (slot0)
			slot0_1.isLoadBg = true
		end)
	else
		GetSpriteFromAtlasAsync("newshipbg/bg_" .. shipRarity2bgPrint(slot4.rarity, ShipGroup.IsBluePrintGroup(slot3), ShipGroup.IsMetaGroup(slot3)), "", function (slot0)
			setImageSprite(slot0_1._staticBg, slot0, true)

			slot0_1.isLoadBg = true
		end)
	end

	setPaintingPrefabAsync(slot0_1._paintingTF, slot0_1._skinConfig.painting, "huode")

	slot0_1._skinName.text = i18n("ship_newSkin_name", slot0_1._skinConfig.name)
	slot6 = nil
	slot7 = ""
	slot8_1 = nil

	if ShipWordHelper.RawGetWord(slot1, ShipWordHelper.WORD_TYPE_UNLOCK) == "" then
		slot6, slot8_1, slot7 = ShipWordHelper.GetWordAndCV(slot1, ShipWordHelper.WORD_TYPE_DROP)
	else
		slot6, slot8_1, slot7 = ShipWordHelper.GetWordAndCV(slot1, ShipWordHelper.WORD_TYPE_UNLOCK)
	end

	setWidgetText(slot0_1._dialogue, SwitchSpecialChar(slot7, true), "desc/Text")

	slot0_1._dialogue.transform.localScale = Vector3(0, 1, 1)

	SetActive(slot0_1._dialogue, false)
	SetActive(slot0_1._dialogue, true)

	slot9 = LeanTween.scale(slot0_1._dialogue, Vector3(1, 1, 1), 0.1)

	slot9:setOnComplete(System.Action(function ()
		setActive(slot0_1._shade, false)
		setActive(slot0_1.clickTF, true)
		slot0_1:voice(slot8_1)
	end))
end

slot0_0.showExitTip = function(slot0_1)
	local slot1
	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		content = i18n("give_up_cloth_change"),
		onYes = function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end
	})
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.shipName = pg.ship_skin_template[ShipWordHelper.GetDefaultSkin(slot0_1.contextData.skinId)].name

	onButton(slot0_1, slot0_1._viewBtn, function ()
		slot0_1.isInView = true

		slot0_1:paintView()
		setActive(slot0_1.clickTF, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._shareBtn, function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeNewSkin)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clickTF, function ()
		if slot0_1.isInView or not slot0_1.isLoadBg then
			return
		end

		slot0_1:showExitTip()
	end, SFX_CANCEL)

	slot0_1.sameShipVOs = slot0_1:GetShips(slot0_1.contextData.skinId)

	slot0_1:onSwitch(slot0_1.changeSkinBtn, #slot0_1.sameShipVOs > 0)
	slot0_1:DoNpcSkinTip(slot0_1.contextData.skinId)
end

slot0_0.DoNpcSkinTip = function(slot0, slot1)
	local slot5
	slot3, slot4 = ShipSkin.New({
		id = slot1
	}):AvailableForNpc()

	if slot3 then
		slot5 = getProxy(ActivityProxy):RawGetActivityById(slot4.activityNpc)

		if not slot5 or slot5:isEnd() then
			return
		end

		slot7 = MainNpcFlagShipExpirationReminder.New()

		slot7:ShowMsgBox(slot5.id, slot5:GetLeftDay(), function ()
		end)
	end
end

slot0_0.GetShips = function(slot0, slot1_1)
	local slot2
	slot2 = getProxy(BayProxy)
	slot2 = slot2:CanUseShareSkinPhantoms(slot1_1)

	table.sort(slot2, CompareFuncs({
		function (slot0)
			return slot0:getSkinId() == slot1_1 and 1 or 0
		end,
		function (slot0)
			return -slot0.level
		end,
		function (slot0)
			return -slot0:getStar()
		end,
		function (slot0)
			return slot0.inFleet and 0 or 1
		end,
		function (slot0)
			return slot0.createTime
		end
	}))

	return slot2
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if slot0.isInView then
		slot0:hidePaintView(true)

		return
	end

	if slot0.selectShipPage:isShowing() then
		slot0.selectShipPage:Hide()

		return
	end

	if isActive(slot0.clickTF) then
		triggerButton(slot0.clickTF)
	end
end

slot0_0.onSwitch = function(slot0_1, slot1, slot2_1)
	onButton(slot0_1, slot1, function ()
		if slot2_1 then
			slot0_1:openSelectPanel()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("err_cloth_change_noship", slot0_1.shipName))
		end
	end)
end

slot0_0.paintView = function(slot0_1)
	local slot2, slot3, slot4, slot1_1, slot5_1, slot6_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
	slot1_1 = {}
	slot2 = slot0_1._shake.childCount
	slot3 = 0

	while slot2 > slot3 do
		slot4 = slot0_1._shake:GetChild(slot3)

		if slot4.gameObject.activeSelf and slot4 ~= slot0_1._paintingTF and slot4 ~= slot0_1._bg then
			slot1_1[#slot1_1 + 1] = slot4

			setActive(slot4, false)
		end

		slot3 = slot3 + 1
	end

	openPortrait()

	slot4 = slot0_1._paintingTF
	slot5_1 = slot4.anchoredPosition.x
	slot6_1 = slot4.anchoredPosition.y
	slot9_1 = slot0_1._tf.rect.width / UnityEngine.Screen.width
	slot10_1 = slot0_1._tf.rect.height / UnityEngine.Screen.height
	slot11_1 = slot4.rect.width / 2
	slot12_1 = slot4.rect.height / 2
	slot13_1, slot14_1 = nil

	if not LeanTween.isTweening(go(slot4)) then
		LeanTween.moveX(rtf(slot4), 150, 0.5):setEase(LeanTweenType.easeInOutSine)
	end

	slot15_1 = GetOrAddComponent(slot0_1._bg, "MultiTouchZoom")

	slot15_1:SetZoomTarget(slot0_1._paintingTF)

	slot16_1 = GetOrAddComponent(slot0_1._bg, "EventTriggerListener")
	slot17_1 = true
	slot15_1.enabled = true
	slot16_1.enabled = true
	slot18_1 = false

	slot16_1:AddPointDownFunc(function (slot0)
		if Input.touchCount == 1 or IsUnityEditor then
			slot18_1 = true
			slot17_1 = true
		elseif Input.touchCount >= 2 then
			slot17_1 = false
			slot18_1 = false
		end
	end)
	slot16_1:AddPointUpFunc(function (slot0)
		if Input.touchCount <= 2 then
			slot17_1 = true
		end
	end)
	slot16_1:AddBeginDragFunc(function (slot0, slot1)
		slot18_1 = false
		slot13_1 = slot1.position.x * slot9_1 - slot11_1 - tf(slot0_1._paintingTF).localPosition.x
		slot14_1 = slot1.position.y * slot10_1 - slot12_1 - tf(slot0_1._paintingTF).localPosition.y
	end)
	slot16_1:AddDragFunc(function (slot0, slot1)
		local slot2
		if slot17_1 then
			slot2 = tf(slot0_1._paintingTF).localPosition
			tf(slot0_1._paintingTF).localPosition = Vector3(slot1.position.x * slot9_1 - slot11_1 - slot13_1, slot1.position.y * slot10_1 - slot12_1 - slot14_1, -22)
		end
	end)
	onButton(slot0_1, slot0_1._bg, function ()
		slot0_1:hidePaintView()
	end, SFX_CANCEL)

	slot0_0.hidePaintView = function(slot0, slot1)
		if not slot1 and not slot18_1 then
			return
		end

		slot16_1.enabled = false
		slot15_1.enabled = false

		RemoveComponent(slot0._bg, "Button")

		for slot5, slot6 in ipairs(slot1_1) do
			setActive(slot6, true)
		end

		closePortrait()
		LeanTween.cancel(go(slot0._paintingTF))

		slot0._paintingTF.localScale = Vector3(1, 1, 1)

		setAnchoredPosition(slot0._paintingTF, {
			x = slot5_1,
			y = slot6_1
		})

		slot0.isInView = false

		setActive(slot0.clickTF, true)
	end
end

slot0_0.recyclePainting = function(slot0)
	if slot0._shipVO then
		retPaintingPrefab(slot0._paintingTF, slot0._shipVO:getPainting())
	end
end

slot0_0.openSelectPanel = function(slot0)
	slot0.selectShipPage:ExecuteAction("Show", ShipSkin.New({
		id = slot0.contextData.skinId
	}))
end

slot0_0.updateShipCards = function(slot0)
	local slot6
	slot1 = pairs
	slot2 = slot0.shipCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot6 = slot0.sameShipVOs[slot4]

		if slot6 then
			slot5:update(slot6, slot0.contextData.skinId)
		end
	end
end

slot0_0.playOpening = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = pg.CpkPlayMgr.GetInstance()

	slot3:PlayCpkMovie(function ()
	end, function ()
		if slot1_1 then
			slot1_1()
		end
	end, "ui/skinunlockanim", slot2, false, false)
end

slot0_0.willExit = function(slot0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()
	pg.TipsMgr.GetInstance():ShowTips(i18n("ship_newSkinLayer_get", pg.ship_data_statistics[slot0._skinConfig.ship_group * 10 + 1].name, slot0._skinConfig.name), COLOR_GREEN)
	slot0:recyclePainting()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:stopVoice()

	if slot0.loadedCVBankName then
		pg.CriMgr.UnloadCVBank(slot0.loadedCVBankName)

		slot0.loadedCVBankName = nil
	end

	slot0.selectShipPage:Destroy()
	cameraPaintViewAdjust(false)
end

return slot0_0
