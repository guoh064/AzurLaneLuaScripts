local slot0_0
slot0_0 = class("NewSkinTBLayer", import("view.ship.NewSkinLayer"))

slot0_0.getUIName = function(slot0)
	return "NewSkinUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0.contextData.skinId

	return table.insertto({
		slot1 and ShipSkin.GetBgPrint(slot1, true) or nil
	}, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0, slot1)
	local slot2
	slot2 = ShipSkin.GetBgPrint(slot0.contextData.skinId, true)

	if slot2 then
		LoadSpriteAsync(slot2, "", slot1)
	else
		existCall(slot1)
	end
end

slot0_0.setSkinPri = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot6, slot8, slot5_1
	slot0_1._loader:GetPrefab("ui/getrole", "", false, function (slot0_2)
		slot0_2.layer = LayerMask.NameToLayer("UI")
		slot0_2.transform.localPosition = Vector3(0, 0, -10)

		setParent(slot0_2, slot0_1._tf, false)
		setActive(slot0_2, false)
		onNextTick(function ()
			setActive(slot0_2, true)
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_CHARGET)
	end)

	slot0_1.cg.alpha = 1
	slot0_1._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)

	slot0_1:recyclePainting()

	slot0_1._skinConfig = pg.ship_skin_template[slot1]
	slot2 = nil
	slot2 = (not slot0_1._skinConfig.bg_sp or slot0_1._skinConfig.bg_sp == "" or slot0_1._skinConfig.bg_sp) and (slot0_1._skinConfig.bg and #slot0_1._skinConfig.bg > 0 and slot0_1._skinConfig.bg or slot0_1._skinConfig.rarity_bg and #slot0_1._skinConfig.rarity_bg > 0 and slot0_1._skinConfig.rarity_bg)

	if slot2 then
		slot3 = pg.DynamicBgMgr.GetInstance()

		slot3:LoadBg(slot0_1, slot2, slot0_1._bg, slot0_1._staticBg, function (slot0)
			slot0_1.isLoadBg = true
		end, function (slot0)
			slot0_1.isLoadBg = true
		end)
	end

	slot3 = slot0_1._loader

	slot3:GetPaintingPrefab({
		slot0_1._paintingTF,
		slot0_1._skinConfig.painting,
		"huode"
	}, true, nil)

	slot0_1._skinName.text = i18n("ship_newSkin_name", slot0_1._skinConfig.name)
	slot3 = nil
	slot4 = ""
	slot5_1 = nil
	slot3, slot5_1, slot8 = EducateCharWordHelper.GetWordAndCV(NewEducateHelper.GetSecIdBySkinId(slot1), "login")

	setWidgetText(slot0_1._dialogue, SwitchSpecialChar(slot8, true), "desc/Text")

	slot0_1._dialogue.transform.localScale = Vector3(0, 1, 1)

	SetActive(slot0_1._dialogue, false)
	SetActive(slot0_1._dialogue, true)

	slot6 = LeanTween.scale(slot0_1._dialogue, Vector3(1, 1, 1), 0.1)

	slot6:setOnComplete(System.Action(function ()
		setActive(slot0_1._shade, false)
		setActive(slot0_1.clickTF, true)
		slot0_1:voice(slot5_1)
	end))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.shipName = NewEducateHelper.GetShipNameBySecId(slot0_1.contextData.secId)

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
	onButton(slot0_1, slot0_1.changeSkinBtn, function ()
		if NewEducateHelper.IsUnlockDefaultShip(NewEducateHelper.GetSecIdBySkinId(slot0_1.contextData.skinId)) then
			slot0_1.hideExitTip = true

			slot0_1:emit(NewSkinTBMediator.GO_SET_TB_SKIN)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_special_character_buy_unlock"))
		end
	end)

	if slot0_1.contextData.isClose then
		onNextTick(function ()
			slot0_1:closeView()
		end)
	end
end

slot0_0.willExit = function(slot0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()

	if not slot0.hideExitTip then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_newSkinLayer_get", NewEducateHelper.GetShipNameBySecId(slot0.contextData.secId), pg.ship_skin_template[slot0.contextData.skinId].name), COLOR_GREEN)
	end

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

slot0_0.recyclePainting = function(slot0)
	slot0._loader:RemoveInst(slot0._paintingTF)
end

return slot0_0
