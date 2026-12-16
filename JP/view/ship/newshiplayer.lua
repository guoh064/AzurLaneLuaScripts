local slot1, slot0_0
slot0_0 = class("NewShipLayer", import("..base.BaseUI"))
slot0_0.PAINT_DURATION = 0.35
slot0_0.STAR_DURATION = 0.5
slot0_0.STAR_ANIMATION_DUR1 = 0.075
slot0_0.STAR_ANIMATION_DUR2 = 0.1
slot0_0.STAR_ANIMATION_DUR3 = 0.4
slot0_0.STAR_ANIMATION_DUR4 = 0.26
slot1 = 19

slot0_0.getUIName = function(slot0)
	return "NewShipUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot4, slot5, slot7, slot10, slot1_1, slot8_1, slot9_1
	slot1_1 = {
		"clutter/new",
		"shiptype"
	}
	slot2 = slot0.contextData.ship

	table.insert(slot1_1, string.format(ResPathSupport.ConstPath.Ship.Rarity.NewShipBG, slot2:rarity2bgPrintForGet()))

	if slot2:isBluePrintShip() then
		table.insert(slot1_1, string.format(ResPathSupport.ConstPath.Ship.Rarity.EffectDesign, slot2:getRarity()))
	end

	slot4 = slot2:isMetaShip()

	if slot4 then
		table.insert(slot1_1, string.format(ResPathSupport.ConstPath.Ship.Rarity.EffectMeta, slot2:getRarity()))
	end

	if slot4 then
		table.insert(slot1_1, MetaCharacterConst.getReMetaTransItem(slot2):getConfig("icon"))
	end

	slot5 = Ship.getPaintingName(slot2.configId)
	slot7 = ResPathSupport.GetPaintingFaceListByPaintingName(slot5)

	table.insertto(slot1_1, ResPathSupport.GetPaintingListByPaintingName(slot5))
	table.insertto(slot1_1, slot7)

	slot8_1 = slot2:getNation()

	_.each(ResPathSupport.ConstPath.Ship.Nation.PrintsFixList, function (slot0)
		table.insert(slot1_1, string.format(ResPathSupport.ConstPath.Ship.Nation.Prints, nation2print(slot8_1), slot0))
	end)

	slot9_1 = slot2:getRarity()

	_.each(ResPathSupport.ConstPath.Ship.Rarity.ShipRarityFixList1, function (slot0_2)
		_.each(ResPathSupport.ConstPath.Ship.Rarity.ShipRarityFixList2, function (slot0)
			table.insert(slot1_1, string.format(ResPathSupport.ConstPath.Ship.Rarity.ShipRarity, slot0_2, slot9_1, slot0))
		end)
	end)
	_.each(ResPathSupport.ConstPath.Ship.Rarity.GetRoleFixList, function (slot0)
		table.insert(slot1_1, string.format(ResPathSupport.ConstPath.Ship.Rarity.GetRole, slot9_1, slot0))
	end)

	slot10 = slot2:getGroupId()

	_.each({
		ShipGroup.GetGroupConfig(slot10).trans_skin,
		ShipGroup.getDefaultSkin(slot10).id
	}, function (slot0)
		table.insert(slot1_1, "ui/skinunlockanim/star_level_unlock_anim_" .. slot0)
	end)

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.contextData.ship

	LoadSpriteAsync("newshipbg/bg_" .. slot2:rarity2bgPrintForGet(), function (slot0)
		slot0_1.bgSprite = slot0
		slot0_1.isLoadBg = true

		slot1_1()
	end)
end

slot0_0.init = function(slot0_1)
	slot0_1._animator = GetComponent(slot0_1._tf, "Animator")
	slot0_1._canvasGroup = GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup))
	slot0_1._shake = slot0_1._tf:Find("shake_panel")
	slot0_1._shade = slot0_1._tf:Find("shade")
	slot0_1._bg = slot0_1._shake:Find("bg")
	slot0_1._drag = slot0_1._shake:Find("drag")
	slot0_1._paintingTF = slot0_1._shake:Find("paint")
	slot0_1._paintingShadowTF = slot0_1._shake:Find("shadow")
	slot0_1._dialogue = slot0_1._shake:Find("dialogue")
	slot0_1._shipName = slot0_1._dialogue:Find("bg/name"):GetComponent(typeof(Text))
	slot0_1._shipType = slot0_1._dialogue:Find("bg/type"):GetComponent(typeof(Text))
	slot0_1._dialogueText = slot0_1._dialogue:Find("Text")
	slot0_1._left = slot0_1._shake:Find("ForNotch/left_panel")
	slot0_1._lockTF = slot0_1._left:Find("lock")
	slot0_1._lockBtn = slot0_1._left:Find("lock/lock")
	slot0_1._unlockBtn = slot0_1._left:Find("lock/unlock_btn")
	slot0_1._viewBtn = slot0_1._left:Find("view_btn")
	slot0_1._evaluationBtn = slot0_1._left:Find("evaluation_btn")
	slot0_1._shareBtn = slot0_1._left:Find("share_btn")
	slot0_1._displayBtn = slot0_1._shake:Find("display_ship_toggle")
	slot0_1.audioBtn = slot0_1._shake:Find("property_btn")
	slot0_1.clickTF = slot0_1._shake:Find("click")
	slot0_1.npc = slot0_1._tf:Find("shake_panel/npc")

	setActive(slot0_1.npc, false)

	slot0_1.newTF = slot0_1._shake:Find("New")
	slot0_1.rarityTF = slot0_1._shake:Find("rarity")
	slot0_1.starsTF = slot0_1.rarityTF:Find("stars")
	slot0_1.starsCont = slot0_1.starsTF:Find("content")
	slot0_1._skipButton = slot0_1._shake:Find("ForNotch/skip")

	setActive(slot0_1._skipButton, slot0_1.contextData.canSkipBatch)
	setActive(slot0_1._left, true)
	setActive(slot0_1.audioBtn, true)
	setText(slot0_1._displayBtn:Find("bg/Text"), i18n("display_ship_get_repeat"))
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)

	slot0_1.metaRepeatTF = slot0_1.rarityTF:Find("MetaRepeat")
	slot0_1.metaDarkTF = slot0_1._shake:Find("MetaMask")
	slot0_1.rarityEffect = {}

	if slot0_1.contextData.autoExitTime then
		slot0_1.autoExitTimer = Timer.New(function ()
			slot0_1:showExitTip()
		end, slot0_1.contextData.autoExitTime)

		slot0_1.autoExitTimer:Start()

		slot0_1.contextData.autoExitTime = nil
	end

	slot0_1:PauseAnimation()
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

slot0_0.setShip = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot14, slot15, slot16, slot17, slot19, slot20, slot21, slot22, slot24, slot26, slot5_1, slot11_1
	slot0_1:recyclePainting()

	slot0_1._shipVO = slot1_1
	slot0_1.isRemoulded = slot1_1:isRemoulded()

	triggerToggle(slot0_1._displayBtn, PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == 1)

	slot2 = slot1_1:isBluePrintShip()
	slot3 = slot1_1:isMetaShip()

	setImageSprite(slot0_1._bg, slot0_1.bgSprite)
	setActive(slot0_1.metaDarkTF, slot1_1:isMetaShip())

	if slot2 then
		if slot0_1.metaBg then
			setActive(slot0_1.metaBg, false)
		end

		if slot0_1.designBg and slot0_1.designName ~= "raritydesign" .. slot1_1:getRarity() then
			PoolMgr.GetInstance():ReturnUI(slot0_1.designName, slot0_1.designBg)

			slot0_1.designBg = nil
		end

		if not slot0_1.designBg then
			slot4 = PoolMgr.GetInstance()

			slot4:GetUI("raritydesign" .. slot1_1:getRarity(), true, function (slot0)
				slot0_1.designBg = slot0
				slot0_1.designName = "raritydesign" .. slot1_1:getRarity()

				slot0.transform:SetParent(slot0_1._shake, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetSiblingIndex(1)
				setActive(slot0, true)
			end)
		else
			setActive(slot0_1.designBg, true)
		end
	elseif slot3 then
		if slot0_1.designBg then
			setActive(slot0_1.designBg, false)
		end

		if slot0_1.metaBg and slot0_1.metaName ~= "raritymeta" .. slot1_1:getRarity() then
			PoolMgr.GetInstance():ReturnUI(slot0_1.metaName, slot0_1.metaBg)

			slot0_1.metaBg = nil
		end

		if not slot0_1.metaBg then
			slot4 = PoolMgr.GetInstance()

			slot4:GetUI("raritymeta" .. slot1_1:getRarity(), true, function (slot0)
				slot0_1.metaBg = slot0
				slot0_1.metaName = "raritymeta" .. slot1_1:getRarity()

				slot0.transform:SetParent(slot0_1._shake, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetSiblingIndex(1)
				setActive(slot0, true)
			end)
		else
			setActive(slot0_1.metaBg, true)
		end
	else
		if slot0_1.designBg then
			setActive(slot0_1.designBg, false)
		end

		if slot0_1.metaBg then
			setActive(slot0_1.metaBg, false)
		end
	end

	if slot1_1.virgin and not slot0_1.isRemoulded and not slot1_1:isActivityNpc() then
		setActive(slot0_1.newTF, true)
		LoadImageSpriteAsync("clutter/new", slot0_1.newTF)

		if OPEN_TEC_TREE_SYSTEM and table.indexof(pg.fleet_tech_ship_template.all, slot0_1._shipVO.groupId, 1) then
			slot5_1 = ShipType.FilterOverQuZhuType(pg.fleet_tech_ship_template[slot0_1._shipVO.groupId].add_get_shiptype)
			slot8 = pg.ToastMgr.GetInstance()

			slot8:ShowToast(pg.ToastMgr.TYPE_TECPOINT, {
				point = pg.fleet_tech_ship_template[slot0_1._shipVO.groupId].pt_get,
				typeList = slot5_1,
				attr = pg.fleet_tech_ship_template[slot0_1._shipVO.groupId].add_get_attr,
				value = pg.fleet_tech_ship_template[slot0_1._shipVO.groupId].add_get_value
			})
		end
	else
		setActive(slot0_1.newTF, false)

		slot4 = slot1_1:getReMetaSpecialItemVO()

		slot0_1:updateLockTF(slot4 ~= nil)

		if slot4 then
			slot5_1 = slot0_1.metaRepeatTF:Find("Icon")
			slot6 = slot0_1.metaRepeatTF:Find("Count")

			setImageSprite(slot5_1, LoadSprite(slot4:getConfig("icon")))
			GetImageSpriteFromAtlasAsync(slot4:getConfig("icon"), "", slot5_1)
			setText(slot6, slot4.count)

			slot10 = slot0_1.metaRepeatTF:Find("Commom")

			setActive(slot0_1.metaRepeatTF:Find("Special"), slot4.id == pg.ship_transform[slot0_1._shipVO.groupId].exclusive_item[1][2])
			setActive(slot10, slot4.id == pg.ship_transform[slot0_1._shipVO.groupId].common_item[1][2])
		else
			setActive(slot0_1.metaRepeatTF, false)
		end
	end

	setActive(slot0_1.audioBtn, not slot0_1.isRemoulded)
	slot0_1:UpdateLockButton(slot0_1._shipVO:GetLockState())

	slot4 = slot0_1._shipVO:getConfigTable()

	if slot0_1.isRemoulded then
		setPaintingPrefabAsync(slot0_1._paintingTF, slot0_1._shipVO:getRemouldPainting(), "huode")
		setPaintingPrefabAsync(slot0_1._paintingShadowTF, slot0_1._shipVO:getRemouldPainting(), "huode")
	else
		setPaintingPrefabAsync(slot0_1._paintingTF, slot0_1._shipVO:getPainting(), "huode")
		setPaintingPrefabAsync(slot0_1._paintingShadowTF, slot0_1._shipVO:getPainting(), "huode")
	end

	slot0_1._shipType.text = pg.ship_data_by_type[slot0_1._shipVO:getShipType()].type_name
	slot0_1._shipName.text = slot1_1:getName()
	slot5_1 = slot1_1:getRarity()
	slot6 = pg.ship_data_template[slot4.id].star_max
	slot7 = slot0_1._shipVO:getStar()
	slot9 = slot6 % 2 == 0 and slot6 / 2 or math.floor(slot6 / 2) + 1
	slot10 = 15

	for slot14 = 1, 6 do
		slot15 = slot0_1.starsTF:Find("content/star_" .. slot14)
		slot16 = slot15:Find("star_empty")

		setActive(slot15:Find("star"), slot14 <= slot7)
		setActive(slot16, slot7 < slot14)

		if slot6 < slot14 then
			setActive(slot15, false)
		end
	end

	slot11_1 = slot0_1._shake:Find("rarity/nation")
	slot12 = LoadSprite("prints/" .. nation2print(slot4.nationality) .. "_0")

	if not slot12 then
		warning("找不到印花, shipConfigId: " .. slot1_1.configId)
		setActive(slot11_1, false)
	else
		setImageSprite(slot11_1, slot12, false)
	end

	slot13 = slot0_1._shake:Find("rarity/type")
	slot14 = slot0_1._shake:Find("rarity/type/rarLogo")

	if slot1_1:isMetaShip() then
		LoadImageSpriteAsync("shiprarity/1" .. slot5_1 .. "m", slot13, true)
		LoadImageSpriteAsync("shiprarity/1" .. slot5_1 .. "s", slot14, true)
	else
		LoadImageSpriteAsync("shiprarity/" .. (slot2 and "0" or "") .. slot5_1 .. "m", slot13, true)
		LoadImageSpriteAsync("shiprarity/" .. (slot2 and "0" or "") .. slot5_1 .. "s", slot14, true)
	end

	setActive(slot11_1, false)
	setActive(slot0_1.rarityTF, false)
	setActive(slot0_1._shade, true)

	slot0_1.inAnimating = true

	slot0_1:AddLeanTween(function ()
		return LeanTween.delayedCall(0.5, System.Action(function ()
			setActive(slot11_1, true)
			setActive(slot0_1.rarityTF, true)
			slot0_1:starsAnimation()
		end))
	end)

	slot15 = slot0_1._shake:Find("ship_type")
	slot16 = slot15:Find("stars")
	slot17 = slot15:Find("stars/startpl")

	setText(slot15:Find("english_name"), slot0_1._shipVO:getConfig("english_name"))

	slot19 = slot16.childCount
	slot20 = slot0_1._shipVO:getStar()
	slot21 = slot0_1._shipVO:getMaxStar()

	for slot25 = slot19, slot21 - 1 do
		cloneTplTo(slot17, slot16)
	end

	for slot25 = 0, slot16.childCount - 1 do
		slot26 = slot16:GetChild(slot25)

		slot26.gameObject:SetActive(slot25 < slot21)
		setActive(slot26:Find("star"), slot25 < slot20)
		setActive(slot26:Find("empty"), slot20 <= slot25)
	end

	slot22 = slot0_1._shipVO:getConfigTable()
	findTF(slot15, "type_bg/type"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("shiptype", tostring(slot0_1._shipVO:getShipType()))

	setScrollText(slot15:Find("name_bg/mask/Text"), slot0_1._shipVO:getName())

	if slot2 then
		slot5_1 = slot5_1 .. "_1"
	elseif slot1_1:isMetaShip() then
		slot5_1 = slot5_1 .. "_2"
	end

	if not slot0_1.rarityEffect[slot5_1] then
		slot24 = PoolMgr.GetInstance()

		slot24:GetUI("getrole_" .. slot5_1, true, function (slot0)
			local slot2
			if IsNil(slot0_1._tf) then
				return
			end

			slot0_1.rarityEffect[slot5_1] = slot0

			slot0.transform:SetParent(slot0_1._tf, false)

			slot0.transform.localPosition = Vector3(1, 1, 1)
			slot0.transform.localScale = Vector3(1, 1, 1)

			slot0.transform:SetSiblingIndex(1)

			if slot1_1:isMetaShip() then
				local slot1_2
				slot1_2 = tf(slot0)
				slot1_2 = slot1_2:Find("fire_ruchang")
				slot2 = slot1_2:GetComponent(typeof(DftAniEvent))

				slot2:SetEndEvent(function (slot0)
					setActive(slot11_1, true)
					setActive(slot1_2, false)
				end)
			end

			setActive(slot11_1, false)

			slot0_1.effectObj = slot0

			setActive(slot0_1.effectObj, slot0_1.isOpeningEnd)
		end)
	else
		slot0_1.effectObj = slot0_1.rarityEffect[slot5_1]

		setActive(slot0_1.effectObj, slot0_1.isOpeningEnd)
	end

	slot0_1:playOpening(function ()
		slot0_1:ResumeAnimation()
		slot0_1:DisplayWord()
	end)
end

slot0_0.PauseAnimation = function(slot0)
	slot0._canvasGroup.alpha = 0
	slot0._animator.enabled = false
end

slot0_0.ResumeAnimation = function(slot0)
	slot0._canvasGroup.alpha = 1
	slot0._animator.enabled = true
	slot0.isOpeningEnd = true

	if slot0.effectObj then
		setActive(slot0.effectObj, true)
	end
end

slot0_0.DisplayWord = function(slot0_1)
	local slot1, slot2, slot4, slot3_1
	slot1 = nil
	slot2 = ""
	slot3_1 = nil

	if slot0_1.isRemoulded then
		slot4 = slot0_1._shipVO:getRemouldSkinId()

		if ShipWordHelper.RawGetWord(slot4, ShipWordHelper.WORD_TYPE_UNLOCK) == "" then
			slot1, slot3_1, slot2 = ShipWordHelper.GetWordAndCV(slot4, ShipWordHelper.WORD_TYPE_DROP)
		else
			slot1, slot3_1, slot2 = ShipWordHelper.GetWordAndCV(slot4, ShipWordHelper.WORD_TYPE_UNLOCK)
		end
	else
		slot1, slot3_1, slot2 = ShipWordHelper.GetWordAndCV(slot0_1._shipVO:getSkinId(), ShipWordHelper.WORD_TYPE_UNLOCK)
	end

	setWidgetText(slot0_1._dialogue, SwitchSpecialChar(slot2, true), "Text")

	slot0_1._dialogue.transform.localScale = Vector3(0, 1, 1)

	SetActive(slot0_1._dialogue, false)
	slot0_1:AddLeanTween(function ()
		return LeanTween.delayedCall(0.5, System.Action(function ()
			SetActive(slot0_1._dialogue, true)
			slot0_1:AddLeanTween(function ()
				return LeanTween.scale(slot0_1._dialogue, Vector3(1, 1, 1), 0.1)
			end)
			slot0_1:voice(slot3_1)
		end))
	end)
end

slot0_0.updateShip = function(slot0, slot1)
	slot0._shipVO = slot1
end

slot0_0.switch2Property = function(slot0_1)
	local slot1_1
	setActive(slot0_1.newTF, false)
	setActive(slot0_1._dialogue, false)
	setActive(slot0_1.rarityTF, false)
	setActive(slot0_1._shake:Find("rarity/nation"), false)

	slot1_1 = slot0_1._shake:Find("ship_type")

	setActive(slot1_1, true)
	slot0_1:AddLeanTween(function ()
		return LeanTween.move(rtf(slot1_1), Vector3(0, -149.55, 0), 0.3)
	end)
	slot0_1:AddLeanTween(function ()
		return LeanTween.move(rtf(slot0_1._paintingTF), Vector3(-59, 21, 0), 0.2)
	end)
	slot0_1:DisplayNewShipDocumentView()
end

slot0_0.showExitTip = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0_1._shipVO:GetLockState()
	slot3 = pg.settings_other_template[22]
	slot4 = getProxy(PlayerProxy):getRawData():GetCommonFlag(_G[slot3.name])

	if slot3.default == 1 then
		slot4 = not slot4
	end

	if slot0_1._shipVO.virgin and slot2 == Ship.LOCK_STATE_UNLOCK and not slot4 then
		if slot0_1.effectObj then
			setActive(slot0_1.effectObj, false)
		end

		if slot0_1.effectLineObj then
			setActive(slot0_1.effectLineObj, false)
		end

		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			modal = true,
			content = i18n("ship_lock_tip"),
			onYes = function ()
				triggerButton(slot0_1._lockBtn)

				if slot1_1 then
					slot1_1()
				else
					slot0_1:emit(NewShipMediator.ON_EXIT)
				end
			end,
			onNo = function ()
				if slot1_1 then
					slot1_1()
				else
					slot0_1:emit(NewShipMediator.ON_EXIT)
				end
			end
		})
	elseif slot1_1 then
		slot1_1()
	else
		slot0_1:emit(NewShipMediator.ON_EXIT)
	end
end

slot0_0.UpdateLockButton = function(slot0, slot1)
	setActive(slot0._lockBtn, slot1 ~= Ship.LOCK_STATE_LOCK)
	setActive(slot0._unlockBtn, slot1 ~= Ship.LOCK_STATE_UNLOCK)
end

slot0_0.updateLockTF = function(slot0, slot1)
	setActive(slot0._lockTF, not slot1)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._lockBtn, function ()
		slot0_1:StopAutoExitTimer()
		slot0_1:emit(NewShipMediator.ON_LOCK, {
			slot0_1._shipVO.id
		}, Ship.LOCK_STATE_LOCK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._unlockBtn, function ()
		slot0_1:StopAutoExitTimer()
		slot0_1:emit(NewShipMediator.ON_LOCK, {
			slot0_1._shipVO.id
		}, Ship.LOCK_STATE_UNLOCK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._viewBtn, function ()
		slot0_1:StopAutoExitTimer()

		slot0_1.isInView = true

		slot0_1:paintView()
		setActive(slot0_1.clickTF, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._evaluationBtn, function ()
		slot0_1:StopAutoExitTimer()
		slot0_1:emit(NewShipMediator.ON_EVALIATION, slot0_1._shipVO:getGroupId())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._shareBtn, function ()
		slot0_1:StopAutoExitTimer()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeNewShip)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clickTF, function ()
		slot0_1:StopAutoExitTimer()

		if slot0_1.isInView or not slot0_1.isLoadBg then
			return
		end

		slot0_1:showExitTip()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.audioBtn, function ()
		slot0_1:StopAutoExitTimer()

		if slot0_1.isInView then
			return
		end

		if not slot0_1.isOpenProperty then
			slot0_1:switch2Property()

			slot0_1.isOpenProperty = true
		end

		setActive(slot0_1.audioBtn, not slot0_1.isRemoulded and not slot0_1.isOpenProperty)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._skipButton, function ()
		slot0_1:showExitTip(function ()
			slot0_1:emit(NewShipMediator.ON_SKIP_BATCH, slot0_1.contextData.skipBatchType or NewShipMediator.SKIP_TYPE.BUILD)
		end)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._displayBtn, function (slot0)
		if PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == slot0 then
			return
		end

		PlayerPrefs.SetInt(DISPLAY_SHIP_GET_EFFECT, slot0 and 1 or 0)
		PlayerPrefs.Save()

		if slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("trun_on_display_ship_get_repeat"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("trun_off_display_ship_get_repeat"))
		end
	end, SFX_CONFIRM)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_CHARGET)
	pg.SystemGuideMgr.GetInstance():Play(slot0_1)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.inAnimating then
		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if slot0.isInView then
		slot0:hidePaintView(true)

		return
	end

	slot0:DestroyNewShipDocumentView()
	triggerButton(slot0.clickTF)
end

slot0_0.paintView = function(slot0_1)
	local slot2, slot3, slot1_1, slot4_1, slot5_1, slot6_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
	slot1_1 = {}
	slot2 = slot0_1._shake.childCount
	slot3 = 0

	while slot2 > slot3 do
		slot4_1 = slot0_1._shake:GetChild(slot3)

		if slot4_1.gameObject.activeSelf and slot4_1 ~= slot0_1._paintingTF and slot4_1 ~= slot0_1._bg and slot4_1 ~= slot0_1._drag then
			slot1_1[#slot1_1 + 1] = slot4_1

			setActive(slot4_1, false)
		end

		slot3 = slot3 + 1
	end

	setActive(slot0_1._paintingShadowTF, false)
	openPortrait()

	slot4_1 = slot0_1._paintingTF
	slot5_1 = slot4_1.anchoredPosition.x
	slot6_1 = slot4_1.anchoredPosition.y
	slot9_1 = slot0_1._tf.rect.width / UnityEngine.Screen.width
	slot10_1 = slot0_1._tf.rect.height / UnityEngine.Screen.height
	slot11_1 = slot4_1.rect.width / 2
	slot12_1 = slot4_1.rect.height / 2
	slot13_1, slot14_1 = nil

	if not LeanTween.isTweening(go(slot4_1)) then
		slot0_1:AddLeanTween(function ()
			return LeanTween.moveX(rtf(slot4_1), 150, 0.5):setEase(LeanTweenType.easeInOutSine)
		end)
	end

	slot15_1 = GetOrAddComponent(slot0_1._drag, "MultiTouchZoom")

	slot15_1:SetZoomTarget(slot0_1._paintingTF)

	slot16_1 = GetOrAddComponent(slot0_1._drag, "EventTriggerListener")
	slot0_1.dragTrigger = slot16_1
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
	onButton(slot0_1, slot0_1._drag, function ()
		slot0_1:hidePaintView()
	end, SFX_CANCEL)

	slot0_0.hidePaintView = function(slot0, slot1)
		if not slot1 and not slot18_1 then
			return
		end

		slot16_1.enabled = false
		slot15_1.enabled = false

		for slot5, slot6 in ipairs(slot1_1) do
			setActive(slot6, true)
		end

		setActive(slot0._paintingShadowTF, true)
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
		retPaintingPrefab(slot0._paintingShadowTF, slot0._shipVO:getPainting())

		slot0._shipVO = nil
	end
end

slot0_0.starsAnimation = function(slot0_1)
	local slot2
	slot0_1.inAnimating = true

	if slot0_1._shipVO:getMaxStar() >= 6 and PlayerPrefs.GetInt(RARE_SHIP_VIBRATE, 1) > 0 then
		LuaHelper.Vibrate()
	end

	setActive(slot0_1.starsCont, false)

	slot2 = slot0_1._tf
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetTriggerEvent(function (slot0)
		local slot6, slot8, slot9, slot10, slot14, slot1_2, slot3_2, slot4_2
		slot1_2 = slot0_1

		slot1_2:AddLeanTween(function ()
			local slot0
			slot0 = LeanTween.scale(rtf(slot0_1.starsCont), Vector3.one, 0)

			return slot0:setOnComplete(System.Action(function ()
				setActive(slot0_1.starsCont, true)
			end))
		end)

		slot1_2 = slot0_1.STAR_ANIMATION_DUR1

		for slot5 = 0, slot0_1.starsCont.childCount - 1 do
			local slot7_2, slot9_2
			slot6 = slot0_1.starsCont
			slot6 = slot6:GetChild(slot5)
			slot7_2 = slot6:Find("star_empty")
			slot8 = slot6:Find("star")

			setActive(slot7_2, false)
			setActive(slot8, false)

			slot9_2 = slot5 * slot1_2
			slot10 = slot0_1

			slot10:AddLeanTween(function ()
				local slot0
				slot0 = LeanTween.scale(rtf(slot7_2), Vector3(1.8, 1.8, 1.8), 0)
				slot0 = slot0:setDelay(slot9_2)

				return slot0:setOnComplete(System.Action(function ()
					local slot0
					setActive(slot7_2, true)

					slot0 = slot0_1

					slot0:AddLeanTween(function ()
						return LeanTween.scale(rtf(slot7_2), Vector3(1, 1, 1), slot1_2)
					end)
				end))
			end)
		end

		slot3_2 = slot0_1.STAR_ANIMATION_DUR2
		slot4_2 = slot0_1.STAR_ANIMATION_DUR3

		for slot8 = 0, slot0_1._shipVO:getStar() - 1 do
			local slot10_2, slot11_2, slot12_2, slot13_2
			slot9 = slot0_1.starsCont:GetChild(slot8)
			slot10_2 = slot9:Find("star_empty")
			slot11_2 = slot9:Find("star")
			slot12_2 = slot1_2 * slot0_1.starsCont.childCount + slot8 * slot3_2

			slot0_1:AddLeanTween(function ()
				return LeanTween.scale(rtf(slot11_2), Vector3(1.8, 1.8, 1.8), 0):setDelay(slot12_2):setOnStart(System.Action(function ()
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_STAR)
				end)):setOnComplete(System.Action(function ()
					setActive(slot10_2, false)
					setActive(slot11_2, true)
					slot0_1:AddLeanTween(function ()
						return LeanTween.scale(rtf(slot11_2), Vector3(1, 1, 1), slot3_2)
					end)
				end))
			end)

			slot13_2 = slot9:Find("light")

			if slot13_2 then
				slot14 = slot0_1

				slot14:AddLeanTween(function ()
					return LeanTween.delayedCall(slot12_2, System.Action(function ()
						if slot0_1.exited then
							return
						end

						setActive(slot13_2, true)
					end))
				end)

				slot14 = slot0_1

				slot14:AddLeanTween(function ()
					local slot0
					slot0 = LeanTween.alpha(rtf(slot13_2), 0, slot4_2)
					slot0 = slot0:setDelay(slot12_2)

					return slot0:setOnComplete(System.Action(function ()
						SetActive(slot13_2, false)
						LeanTween.alpha(rtf(slot13_2), 1, 0)
					end))
				end)

				slot13_2.transform.localScale = Vector3(1, 1, 1)
				slot14 = slot0_1

				slot14:AddLeanTween(function ()
					return LeanTween.scale(rtf(slot13_2), Vector3(0.5, 1, 1), slot0_1.STAR_ANIMATION_DUR4):setDelay(slot12_2 + slot4_2 * 1 / 3)
				end)
			end
		end
	end)
	slot2:SetEndEvent(function (slot0)
		local slot3
		if slot0_1._shipVO:getReMetaSpecialItemVO() then
			GetComponent(slot0_1.metaRepeatTF, "CanvasGroup").alpha = 1
			slot3 = slot0_1
			slot3 = slot3:managedTween(LeanTween.value, function ()
				setAnchoredPosition(slot0_1.metaRepeatTF, {
					x = 0
				})

				slot0_1.inAnimating = false

				UpdateNpcTag(slot0_1.npc, slot0_1._shipVO, nil, "npc_tag_big")
				setActive(slot0_1._shade, false)
			end, go(slot0_1.metaRepeatTF), slot0_1.metaRepeatTF.rect.width, 0, 1)

			slot3:setOnUpdate(System.Action_float(function (slot0)
				setAnchoredPosition(slot0_1.metaRepeatTF, {
					x = slot0
				})
			end))
			setAnchoredPosition(slot0_1.metaRepeatTF, {
				x = slot0_1.metaRepeatTF.rect.width
			})
			setActive(slot0_1.metaRepeatTF, true)
		else
			slot0_1.inAnimating = false

			UpdateNpcTag(slot0_1.npc, slot0_1._shipVO, nil, "npc_tag_big")
			setActive(slot0_1._shade, false)
		end
	end)
end

slot0_0.playOpening = function(slot0, slot1_1)
	local slot2, slot3, slot5
	if slot0._shipVO:isMetaShip() and not getProxy(ContextProxy):getContextByMediator(BuildShipMediator) then
		if slot1_1 then
			slot1_1()
		end

		return
	end

	slot2 = nil
	slot3 = "star_level_unlock_anim_" .. ((not slot0._shipVO:isRemoulded() or ShipGroup.GetGroupConfig(slot0._shipVO:getGroupId()).trans_skin) and ShipGroup.getDefaultSkin(slot0._shipVO:getGroupId()).id)

	if checkABExist("ui/skinunlockanim/" .. slot3) then
		slot5 = pg.CpkPlayMgr.GetInstance()

		slot5:PlayCpkMovie(function ()
		end, function ()
			if slot1_1 then
				slot1_1()
			end
		end, "ui/skinunlockanim", slot3, true, false)
	elseif slot1_1 then
		slot1_1()
	end
end

slot0_0.ClearTweens = function(slot0, slot1)
	slot0:cleanManagedTween(true)
end

slot0_0.willExit = function(slot0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()
	slot0:StopAutoExitTimer()
	slot0:DestroyNewShipDocumentView()

	if slot0.designBg then
		PoolMgr.GetInstance():ReturnUI(slot0.designName, slot0.designBg)
	end

	if slot0.metaBg then
		PoolMgr.GetInstance():ReturnUI(slot0.metaName, slot0.metaBg)
	end

	for slot4, slot5 in pairs(slot0.rarityEffect) do
		if slot5 then
			PoolMgr.GetInstance():ReturnUI("getrole_" .. slot4, slot5)
		end
	end

	if slot0.dragTrigger then
		ClearEventTrigger(slot0.dragTrigger)

		slot0.dragTrigger = nil
	end

	if not slot0.isRemoulded then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_newShipLayer_get", pg.ship_data_by_type[slot0._shipVO:getShipType()].type_name, slot0._shipVO:getName()), COLOR_GREEN)
	end

	slot0:recyclePainting()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:stopVoice()

	if slot0.loadedCVBankName then
		pg.CriMgr.UnloadCVBank(slot0.loadedCVBankName)

		slot0.loadedCVBankName = nil
	end

	if LeanTween.isTweening(go(slot0.rarityTF)) then
		LeanTween.cancel(go(slot0.rarityTF))
	end

	cameraPaintViewAdjust(false)
end

slot0_0.DisplayNewShipDocumentView = function(slot0_1)
	slot0_1.newShipDocumentView = NewShipDocumentView.New(slot0_1._shake:Find("ForNotch"), slot0_1.event, slot0_1.contextData)

	slot0_1.newShipDocumentView:Load()
	slot0_1.newShipDocumentView:ActionInvoke("SetParams", slot0_1._shipVO, function ()
		if not slot0_1.isLoadBg then
			return
		end

		slot0_1:showExitTip()
	end)
	slot0_1.newShipDocumentView:ActionInvoke("RefreshUI")
end

slot0_0.DestroyNewShipDocumentView = function(slot0)
	if slot0.newShipDocumentView and slot0.newShipDocumentView:CheckState(BaseSubView.STATES.INITED) then
		slot0.newShipDocumentView:Destroy()
	end
end

slot0_0.StopAutoExitTimer = function(slot0)
	if not slot0.autoExitTimer then
		return
	end

	slot0.autoExitTimer:Stop()

	slot0.autoExitTimer = nil
end

return slot0_0
