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
		GetSpriteFromAtlasAsync(slot2, "", slot1)
	else
		existCall(slot1)
	end
end

slot0_0.setSkinPri = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot7, slot9, slot2_1, slot6_1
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
	slot3 = nil
	slot3 = (not slot0_1._skinConfig.bg_sp or slot0_1._skinConfig.bg_sp == "" or slot0_1._skinConfig.bg_sp) and (slot0_1._skinConfig.bg and #slot0_1._skinConfig.bg > 0 and slot0_1._skinConfig.bg or slot0_1._skinConfig.rarity_bg and #slot0_1._skinConfig.rarity_bg > 0 and slot0_1._skinConfig.rarity_bg)

	if slot3 then
		slot4 = pg.DynamicBgMgr.GetInstance()

		slot4:LoadBg(slot0_1, slot3, slot0_1._bg, slot0_1._staticBg, function (slot0)
			slot0_1.isLoadBg = true
		end, function (slot0)
			slot0_1.isLoadBg = true
		end)
	end

	setPaintingPrefabAsync(slot0_1._paintingTF, slot0_1._skinConfig.painting, "huode")

	slot0_1._skinName.text = i18n("ship_newSkin_name", slot0_1._skinConfig.name)
	slot4 = nil
	slot5 = ""
	slot6_1 = nil
	slot4, slot6_1, slot9 = EducateCharWordHelper.GetWordAndCV(NewEducateHelper.GetSecIdBySkinId(slot1), "login")

	setWidgetText(slot0_1._dialogue, SwitchSpecialChar(slot9, true), "desc/Text")

	slot0_1._dialogue.transform.localScale = Vector3(0, 1, 1)

	SetActive(slot0_1._dialogue, false)
	SetActive(slot0_1._dialogue, true)

	slot7 = LeanTween.scale(slot0_1._dialogue, Vector3(1, 1, 1), 0.1)

	slot7:setOnComplete(System.Action(function ()
		setActive(slot0_1._shade, false)
		setActive(slot0_1.clickTF, true)
		slot0_1:voice(slot6_1)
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
