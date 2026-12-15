local slot0_0
slot0_0 = class("PlayerInfoLayer", import("..base.BaseUI"))
slot0_0.MAX_MEDAL_DISPLAY = 5
slot0_0.SECRETARY_MAX = 1

slot0_0.getUIName = function(slot0)
	return "AdmiralUI"
end

slot0_0.GetBGM = function(slot0)
	local slot1
	slot1 = slot0.flagShip
	slot2 = getProxy(SettingsProxy):IsBGMEnable()

	if slot1:IsBgmSkin() and slot2 then
		return slot1:GetSkinBgm()
	else
		return "main"
	end
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0:updatePlayerInfo(slot1)
end

slot0_0.updatePlayerInfo = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setShipCount = function(slot0, slot1)
	slot0.shipCount = slot1 or 0
end

slot0_0.setFleetGearScore = function(slot0, slot1)
	slot0.fleetGS = slot1
end

slot0_0.setCurrentFlagship = function(slot0, slot1)
	slot0.flagShip = slot1

	slot0:updatePainting(slot1)
	slot0:updateSpinePaintingState()
	slot0:updateLive2DState()
	slot0:updateBGState()
	slot0:updateBGMState()
	slot0:updateSwichSkinBtn(slot1)
end

slot0_0.setCollectionRate = function(slot0, slot1)
	slot0.collectionRate = slot1
end

slot0_0.setMilitaryExercise = function(slot0, slot1)
	slot0.seasonInfo = slot1
end

slot0_0.setTrophyList = function(slot0, slot1)
	slot0.trophyList = slot1
end

slot0_0.OffsetSource = function(slot0, slot1, slot2)
	local slot3, slot5, slot7, slot9, slot10
	slot3 = GetComponent(slot0:findTF("Image", slot0.rightPanel), "RectTransform")
	slot4 = GetComponent(GetComponent(slot3, "Image").canvas, "RectTransform")
	slot5 = slot4.rect.width
	slot6 = slot4.rect.height
	slot7 = GetComponent(slot0.rightPanel.parent, "AspectRatioFitter")
	slot8 = 0

	if slot7 then
		slot9 = slot7.aspectRatio
		slot10 = slot9 * slot6

		if slot5 > slot10 then
			slot8 = (slot5 - slot10) / slot9
		end
	end

	setAnchoredPosition(slot1, {
		x = -(slot3.rect.width * slot0.rightPanel.localScale.x + slot2 + slot8)
	})
end

slot0_0.init = function(slot0)
	slot0.eventTriggers = {}
	slot0.topPanel = slot0:findTF("blur_panel/adapt/top")
	slot0.rightPanel = slot0:findTF("blur_panel/adapt/right_panel")
	slot0.leftPanel = slot0:findTF("blur_panel/adapt/left_panel")
	slot0.bottomPanel = slot0:findTF("blur_panel/adapt/bottom_panel")
	slot0.characters = slot0:findTF("blur_panel/adapt/characters")
	slot0.backBtn = slot0:findTF("title/back", slot0.topPanel)
	slot0.helpBtn = slot0:findTF("blur_panel/adapt/help_btn")
	slot0.paintContain = slot0:findTF("paint", slot0.leftPanel)
	slot0.replaceBtn = slot0:findTF("replace_btn", slot0.leftPanel)
	slot0.swichSkinBtn = slot0:findTF("swichSkin_btn", slot0.leftPanel)
	slot0.hzszBtn = slot0:findTF("hzsz", slot0.leftPanel)
	slot0.spinePaintingBtn = slot0:findTF("content/SP_btn", slot0.bottomPanel)
	slot0.spinePaintingToggle = slot0.spinePaintingBtn:Find("toggle")
	slot0.live2dBtn = slot0:findTF("content/L2D_btn", slot0.bottomPanel)
	slot0.live2dToggle = slot0.live2dBtn:Find("toggle")
	slot0.live2dState = slot0.live2dBtn:Find("state")
	slot0.showBgBtn = slot0:findTF("content/BG_btn", slot0.bottomPanel)
	slot0.showBgToggle = slot0.showBgBtn:Find("toggle")
	slot0.bgmBtn = slot0:findTF("content/BGM_btn", slot0.bottomPanel)
	slot0.addMedalBtn = slot0:findTF("medalList/appendBtn", slot0.rightPanel)

	setActive(slot0.addMedalBtn, false)

	slot0.writeBtn = slot0:findTF("greet/write_btn", slot0.rightPanel)
	slot0.inputField = slot0:findTF("greet/InputField", slot0.rightPanel)
	slot0.medalList = slot0:findTF("medalList/container", slot0.rightPanel)
	slot0.medalTpl = slot0:findTF("medal_tpl", slot0.rightPanel)
	slot0.shareBtn = slot0:findTF("btn_share", slot0.rightPanel)
	slot0.modifyNameBtn = slot0:findTF("info_panel/title/name_bg/modify_btn", slot0.rightPanel)
	slot0.attireBtn = slot0:findTF("btn_attire", slot0.rightPanel)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:uiStartAnimating()
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1._currentDragDelegate then
			slot0_1._forceDropCharacter = true

			LuaHelper.triggerEndDrag(slot0_1._currentDragDelegate)
		end

		if isActive(slot0_1.characters) then
			slot0_1:hideCharacters()
		else
			slot0_1:uiExitAnimating()
			slot0_1:emit(slot0_0.ON_BACK, nil, 0.5)
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.attireBtn, function ()
		slot0_1:emit(PlayerInfoMediator.ON_ATTIRE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.replaceBtn, function ()
		if isActive(slot0_1.characters) then
			slot0_1:hideCharacters()
		else
			slot0_1:showCharacters()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.swichSkinBtn, function ()
		slot0_1:emit(PlayerInfoMediator.CHANGE_SKIN, slot0_1.flagShip)
	end)
	onButton(slot0_1, slot0_1.writeBtn, function ()
		activateInputField(slot0_1.inputField)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shareBtn, function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeAdmira)
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot0_1.inputField, function (slot0)
		if wordVer(slot0) > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("playerinfo_mask_word"))
			activateInputField(slot0_1.inputField)

			return
		end

		if not slot0 or slot0_1.manifesto == slot0 then
			return
		end

		slot0_1.manifesto = slot0

		slot0_1:emit(PlayerInfoMediator.CHANGE_MANIFESTO, slot0)
	end)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("secretary_help")
		})
	end)
	onButton(slot0_1, slot0_1.modifyNameBtn, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.player:canModifyName()

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		slot0_1:openChangePlayerNamePanel()
	end, SFX_PANEL)

	slot0_1.medalList = slot0_1:findTF("medalList/container", slot0_1.rightPanel)

	slot0_1:initPlayerInfo()
	slot0_1:updateManifesto()

	slot0_1.manifesto = slot0_1.player.manifesto

	slot0_1:updateSecretaryMax()
end

slot0_0.updateSecretaryMax = function(slot0)
	local slot1
	slot0.secretary_max = 1
	slot1 = getProxy(ChapterProxy)

	for slot5, slot6 in pairs(pg.gameset.secretary_group_unlock.description) do
		if pg.chapter_template[slot6[1]] then
			slot0_0.SECRETARY_MAX = slot6[2]

			if slot1:isClear(slot6[1]) then
				slot0.secretary_max = slot6[2]
			end
		end
	end

	slot0.secretary_max = math.min(slot0.secretary_max, slot0_0.SECRETARY_MAX)
end

slot0_0.showCharacters = function(slot0_1)
	slot0_1:updateSecretaryMax()
	slot0_1:initCharacters()
	setActive(slot0_1.characters, true)
	setActive(slot0_1.replaceBtn, false)
	setActive(slot0_1.helpBtn, true)
	setActive(slot0_1.rightPanel, false)
	setActive(slot0_1.bottomPanel, false)
	slot0_1:updateSwichSkinBtn(slot0_1.flagShip)
	setActive(slot0_1.paintContain, false)

	if not HXSet.isHxSkin() then
		setActive(slot0_1.hzszBtn, true)
		onToggle(slot0_1, slot0_1.hzszBtn, function (slot0)
			local slot4, slot5
			setActive(slot0_1:findTF("setting_on", slot0_1.hzszBtn), slot0)

			slot4 = "setting_off"
			slot5 = slot0_1.hzszBtn

			setActive(slot0_1:findTF(slot4, slot5), not slot0)

			for slot4, slot5 in ipairs(slot0_1.cards) do
				if slot5.state == STATE_INFO then
					setActive(slot5.tr:Find("mask"), slot0)
				end
			end

			if slot0 then
				for slot4 = 1, 5 do
					slot0_1:detachOnCardButton(slot0_1.cards[slot4])
				end
			else
				for slot4 = 1, slot0_1.secretary_max do
					slot0_1:attachOnCardButton(slot0_1.cards[slot4])
				end
			end
		end)
		triggerToggle(slot0_1.hzszBtn, false)
	else
		setActive(slot0_1.hzszBtn, false)
	end
end

slot0_0.hideCharacters = function(slot0)
	setActive(slot0.characters, false)
	setActive(slot0.hzszBtn, false)
	setActive(slot0.replaceBtn, true)
	setActive(slot0.helpBtn, false)
	setActive(slot0.rightPanel, true)
	setActive(slot0.bottomPanel, true)
	slot0:updateSwichSkinBtn(slot0.flagShip)
	slot0:updateSpinePaintingState()
	slot0:updateLive2DState()
	slot0:updateBGState()
	setActive(slot0.paintContain, true)
end

slot0_0.initChangePlayerNamePanel = function(slot0_1, slot1_1)
	local slot2
	slot2 = PoolMgr.GetInstance()

	slot2:GetUI("AdmiralUIChangeNamePanel", true, function (slot0)
		local slot2
		slot0.name = "changeName_panel"
		slot0_1.changeNamePanel = rtf(slot0)

		setParent(slot0_1.changeNamePanel, slot0_1._tf)
		setActive(slot0_1.changeNamePanel, false)

		slot2 = slot0_1
		slot2 = slot2:findTF("frame/border/tip", slot0_1.changeNamePanel)
		slot0_1.changeNameTip = slot2:GetComponent(typeof(Text))
		slot2 = slot0_1
		slot0_1.changeNameConfirmBtn = slot2:findTF("frame/queren", slot0_1.changeNamePanel)
		slot2 = slot0_1
		slot0_1.changeNameCancelBtn = slot2:findTF("frame/cancel", slot0_1.changeNamePanel)
		slot2 = slot0_1
		slot0_1.changeNameInputField = slot2:findTF("frame/name_field", slot0_1.changeNamePanel)

		SetActive(slot0_1.changeNamePanel, false)
		onButton(slot0_1, slot0_1.changeNameConfirmBtn, function ()
			slot0_1:emit(PlayerInfoMediator.ON_CHANGE_PLAYER_NAME, getInputText(slot0_1.changeNameInputField))
			setInputText(slot0_1.changeNameInputField, "")
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.changeNameCancelBtn, function ()
			slot0_1:closeChangePlayerNamePanel()
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.changeNamePanel, function ()
			slot0_1:closeChangePlayerNamePanel()
		end, SFX_PANEL)

		slot0_1.isInitChangeNamePanel = true

		slot1_1()
	end)
end

slot0_0.openChangePlayerNamePanel = function(slot0_1)
	local slot1
	slot1 = function()
		local slot0, slot1, slot2
		slot0_1.isOpenChangeNamePanel = true

		SetActive(slot0_1.changeNamePanel, true)

		slot0 = slot0_1.player:getModifyNameComsume()
		slot1 = nil
		slot2 = 0

		if slot0[1] == DROP_TYPE_RESOURCE then
			slot1 = Item.New({
				id = id2ItemId(slot0[2]),
				type = DROP_TYPE_ITEM,
				count = slot0[3]
			})
			slot2 = slot0_1.player:getResById(slot0[2])
		elseif slot0[1] == DROP_TYPE_ITEM then
			slot1 = Item.New({
				id = slot0[2],
				type = DROP_TYPE_ITEM,
				count = slot0[3]
			})
			slot2 = getProxy(BagProxy):getItemCountById(slot0[2])
		end

		slot0_1.changeNameTip.text = i18n("player_name_change_windows_tip", slot1:getConfig("name"), slot2 .. "/" .. slot0[3])
	end

	if not slot0_1.changeNamePanel then
		slot0_1:initChangePlayerNamePanel(slot1)
	else
		slot1()
	end
end

slot0_0.closeChangePlayerNamePanel = function(slot0)
	slot0.isOpenChangeNamePanel = nil

	SetActive(slot0.changeNamePanel, false)
end

slot0_0.onBackPressed = function(slot0)
	local slot1
	slot1 = GameObject.Find("OverlayCamera/Overlay/UIMain/DialogPanel")

	if isActive(slot1) then
		triggerButton(slot1.transform:Find("dialog/title/back"))

		return
	end

	if slot0.isOpenChangeNamePanel then
		slot0:closeChangePlayerNamePanel()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot0.backBtn)
	end
end

slot0_0.updateAttireBtn = function(slot0, slot1)
	setActive(slot0.attireBtn:Find("tip"), slot1)
end

slot0_0.uiStartAnimating = function(slot0)
	setAnchoredPosition(slot0.topPanel, {
		y = 100
	})
	setAnchoredPosition(slot0.leftPanel, {
		x = -1280
	})
	setAnchoredPosition(slot0.bottomPanel, {
		y = -248
	})
	shiftPanel(slot0.topPanel, nil, 0, nil, 0.3, true, true)
	shiftPanel(slot0.leftPanel, 0, nil, nil, 0.3, true, true)
	shiftPanel(slot0.bottomPanel, nil, 0, nil, 0.3, true, true)

	slot1 = slot0:findTF("basic", slot0.rightPanel)
	slot2 = slot0:findTF("info_panel", slot0.rightPanel)
	slot3 = slot0:findTF("statistics", slot0.rightPanel)
	slot4 = slot0:findTF("greet", slot0.rightPanel)

	setAnchoredPosition(slot1, {
		x = 1000
	})
	setAnchoredPosition(slot2, {
		x = 1000
	})
	setAnchoredPosition(slot3, {
		x = 1000
	})
	setAnchoredPosition(slot4, {
		x = 1000
	})
	shiftPanel(slot2, 0, nil, nil, 0.2, true, true)
	shiftPanel(slot1, 0, nil, nil, 0.25, true, true)
	shiftPanel(slot3, 0, nil, nil, 0.3, true, true)
	shiftPanel(slot4, 0, nil, nil, 0.35, true, true)
end

slot0_0.uiExitAnimating = function(slot0)
	shiftPanel(slot0.leftPanel, -1280, nil, 0.4, 0.08, true, true)
	shiftPanel(slot0.rightPanel, 1280, nil, 0.4, 0.08, true, true)
	shiftPanel(slot0.topPanel, nil, 100, 0.2, 0.2, true, true)
	shiftPanel(slot0.bottomPanel, nil, -248, nil, 0.1, true, true)
end

slot0_0.updateManifesto = function(slot0)
	setInputText(slot0.inputField, slot0.player.manifesto)
end

slot0_0.updatePainting = function(slot0, slot1)
	setPaintingPrefabAsync(slot0.paintContain, slot1:getPainting(), "kanban")
end

slot0_0.updateFashion = function(slot0)
	setPaintingPrefabAsync(slot0.paintContain, slot0.skin.painting, "kanban")
	slot0:updateSpinePaintingState()
	slot0:updateLive2DState()
	slot0:updateBGState()
end

slot0_0.updateBGMState = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = function(slot0)
		setActive(slot0_1.bgmBtn:Find("toggle/on"), slot0)
		setActive(slot0_1.bgmBtn:Find("toggle/off"), not slot0)
		playBGM(slot0_1:GetBGM())
	end

	slot2_1 = getProxy(SettingsProxy)
	slot3_1 = slot2_1:IsBGMEnable()

	slot1_1(slot3_1)

	if slot0_1.flagShip:IsBgmSkin() then
		setActive(slot0_1.bgmBtn, true)
		removeOnButton(slot0_1.bgmBtn)
		onButton(slot0_1, slot0_1.bgmBtn, function ()
			slot3_1 = not slot3_1

			slot2_1:SetBgmFlag(slot3_1)
			slot1_1(slot3_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot0_1.bgmBtn)
		setActive(slot0_1.bgmBtn, false)
	end
end

slot0_0.updateLive2DState = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot7, slot10, slot1_1, slot2_1, slot8_1
	slot1_1 = HXSet.autoHxShiftPath("live2d/" .. string.lower(slot0_1.flagShip:getPainting()), nil, true)
	slot2_1 = getProxy(SettingsProxy)
	slot3 = slot2_1:getCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_L2D)
	slot4 = BundleWizard.Inst:GetGroupMgr("L2D")
	slot5 = slot4.state

	if slot5 == DownloadState.None or slot5 == DownloadState.CheckFailure then
		slot4:CheckD()
	end

	slot6 = slot4:CheckF(slot1_1)

	if slot6 == DownloadState.CheckToUpdate or slot6 == DownloadState.UpdateFailure then
		setActive(slot0_1.live2dBtn, true)
		setActive(slot0_1.live2dState, false)
		setActive(slot0_1.live2dToggle, true)

		slot8_1 = slot0_1.live2dToggle

		setActive(slot8_1:Find("on"), false)

		slot8_1 = slot0_1.live2dToggle

		setActive(slot8_1:Find("off"), true)
		onButton(slot0_1, slot0_1.live2dBtn, function ()
			VersionMgr.Inst:RequestUIForUpdateF("L2D", slot1_1, true)
		end, SFX_PANEL)
	elseif slot6 == DownloadState.Updating then
		setActive(slot0_1.live2dBtn, true)
		setActive(slot0_1.live2dToggle, false)
		setActive(slot0_1.live2dState, true)
		removeOnButton(slot0_1.live2dBtn)
	else
		slot7 = PathMgr.FileExists(PathMgr.getAssetBundle(slot1_1))

		setActive(slot0_1.live2dBtn, slot7)

		if slot7 then
			setActive(slot0_1.live2dState, false)
			setActive(slot0_1.live2dToggle, true)

			slot8_1 = slot3
			slot10 = slot0_1.live2dToggle

			setActive(slot10:Find("on"), slot8_1)

			slot10 = slot0_1.live2dToggle

			setActive(slot10:Find("off"), not slot8_1)
			onButton(slot0_1, slot0_1.live2dBtn, function ()
				slot2_1:setCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_L2D, not slot8_1)
				slot0_1:updateLive2DState()
			end, SFX_PANEL)
		end
	end

	if slot0_1.live2dTimer then
		slot0_1.live2dTimer:Stop()

		slot0_1.live2dTimer = nil
	end

	if slot6 == DownloadState.CheckToUpdate or slot6 == DownloadState.UpdateFailure or slot6 == DownloadState.Updating then
		slot0_1.live2dTimer = Timer.New(function ()
			slot0_1:updateLive2DState()
		end, 0.5, 1)

		slot0_1.live2dTimer:Start()
	end
end

slot0_0.updateSwichSkinBtn = function(slot0, slot1)
	slot0.isExistSkin = slot0:isCurrentShipExistSkin(slot1)

	if HXSet.isHxSkin() then
		setActive(slot0.swichSkinBtn, false)
	else
		slot2 = not isActive(slot0.characters)

		if slot0.contextData.showSelectCharacters then
			slot2 = false
		end

		setActive(slot0.swichSkinBtn, slot0.isExistSkin and slot2)
	end
end

slot0_0.isCurrentShipExistSkin = function(slot0, slot1)
	if slot1 then
		return getProxy(ShipSkinProxy):HasFashion(slot1)
	end

	return false
end

slot0_0.getGroupSkinList = function(slot0, slot1)
	return getProxy(ShipSkinProxy):GetAllSkinForShip(slot1)
end

slot0_0.updateSpinePaintingState = function(slot0_1)
	local slot6, slot1_1, slot2_1
	slot1_1 = getProxy(SettingsProxy)
	slot2_1 = slot1_1:getCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_SP)

	if PathMgr.FileExists(PathMgr.getAssetBundle(HXSet.autoHxShiftPath("spinepainting/" .. slot0_1.flagShip:getPainting()))) then
		setActive(slot0_1.spinePaintingBtn, true)

		slot6 = slot0_1.spinePaintingToggle

		setActive(slot6:Find("on"), slot2_1)

		slot6 = slot0_1.spinePaintingToggle

		setActive(slot6:Find("off"), not slot2_1)
		removeOnButton(slot0_1.spinePaintingBtn)
		onButton(slot0_1, slot0_1.spinePaintingBtn, function ()
			slot2_1 = not slot2_1

			slot1_1:setCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_SP, slot2_1)
			setActive(slot0_1.spinePaintingToggle:Find("on"), slot2_1)
			setActive(slot0_1.spinePaintingToggle:Find("off"), not slot2_1)
		end, SFX_PANEL)
	else
		setActive(slot0_1.spinePaintingBtn, false)
	end
end

slot0_0.updateBGState = function(slot0_1)
	local slot5, slot1_1, slot2_1
	slot1_1 = getProxy(SettingsProxy)
	slot2_1 = slot1_1:getCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_BG)

	if slot0_1.flagShip:getShipBgPrint() ~= slot0_1.flagShip:rarity2bgPrintForGet() then
		setActive(slot0_1.showBgBtn, true)

		slot5 = slot0_1.showBgToggle

		setActive(slot5:Find("on"), slot2_1)

		slot5 = slot0_1.showBgToggle

		setActive(slot5:Find("off"), not slot2_1)
		removeOnButton(slot0_1.showBgBtn)
		onButton(slot0_1, slot0_1.showBgBtn, function ()
			slot2_1 = not slot2_1

			slot1_1:setCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_BG, slot2_1)
			setActive(slot0_1.showBgToggle:Find("on"), slot2_1)
			setActive(slot0_1.showBgToggle:Find("off"), not slot2_1)
		end, SFX_PANEL)
	else
		setActive(slot0_1.showBgBtn, false)
	end
end

slot0_0.updateFleetGSView = function(slot0)
	setText(slot0:findTF("basic/info_list/score/value", slot0.rightPanel), slot0.fleetGS)
end

slot0_0.initPlayerInfo = function(slot0)
	local slot1, slot9, slot12, slot19, slot23
	slot1 = slot0.player

	if math.max(slot1.maxRank, 1) > 14 then
		slot2 = 14
	end

	slot6 = {
		slot1.shipCount,
		slot1.attackCount,
		string.format("%0.1f", slot1.winCount / math.max(slot1.attackCount, 1) * 100) .. "%",
		slot1.collect_attack_count,
		slot1.pvp_attack_count,
		string.format("%0.1f", slot1.pvp_win_count / math.max(slot1.pvp_attack_count, 1) * 100) .. "%"
	}
	slot7 = slot0:findTF("info_panel", slot0.rightPanel)
	slot8 = slot0:findTF("statistics/exp_panel", slot0.rightPanel)

	setText(findTF(slot7, "title/name_bg/Text"), slot1.name)
	setText(findTF(slot7, "title/name_bg/uid"), slot1.id)
	setText(findTF(slot7, "title/lv_bg/Text"), "LV." .. slot1.level)

	slot9 = getConfigFromLevel1(pg.user_level, slot1.level).exp
	slot14 = slot9

	setText(findTF(slot7, "title/exp"), slot0.player.exp .. "/" .. slot14)

	slot10 = slot0:findTF("basic/info_list", slot0.rightPanel)

	for slot14, slot15 in ipairs({
		i18n("friend_resume_title_metal") .. pg.arena_data_rank[slot2].name,
		slot0.fleetGS,
		slot0.collectionRate * 100 .. "%"
	}) do
		slot19 = slot10:GetChild(slot14 - 1)

		setText(findTF(slot19, "value"), slot15 or 0)
	end

	slot12 = slot0:findTF("basic/medal/Text", slot0.rightPanel)
	slot13 = SeasonInfo.getEmblem(slot0.seasonInfo.score, slot0.seasonInfo.rank)

	LoadImageSpriteAsync("emblem/" .. slot13, slot0:findTF("basic/medal", slot0.rightPanel), true)
	LoadImageSpriteAsync("emblem/n_" .. slot13, slot12, true)

	if SeasonInfo.getMilitaryRank(slot0.seasonInfo.score, slot0.seasonInfo.rank) then
		slot15 = slot0:findTF("basic/medal/Text", slot0.rightPanel)
	end

	for slot18, slot19 in ipairs(slot6) do
		slot23 = slot8:GetChild(slot18 - 1)

		setText(findTF(slot23, "value"), slot19 or 0)
	end

	slot0:updateMedalDisplay()
	slot0:setLanguages()
end

slot0_0.updateMedalDisplay = function(slot0, slot1)
	local slot2
	slot0.selectedMedalList = slot0.player.displayTrophyList

	removeAllChildren(slot0.medalList)

	slot2 = math.min(#slot0.selectedMedalList, slot0_0.MAX_MEDAL_DISPLAY)

	for slot6 = 1, slot2 do
		LoadImageSpriteAsync("medal/s_" .. pg.medal_template[slot0.selectedMedalList[slot6]].icon, slot0:findTF("icon", cloneTplTo(slot0.medalTpl, slot0.medalList)), true)
	end

	setActive(slot0.addMedalBtn, false)
end

slot0_0.updatePlayerName = function(slot0)
	slot0.selectedMedalList = Clone(slot0.player.displayTrophyList)

	setText(findTF(slot0:findTF("info_panel", slot0.rightPanel), "title/name_bg/Text"), slot0.player.name)
end

slot0_0.setLanguages = function(slot0)
	setText(slot0:findTF("info_panel/bg1/title_name", slot0.rightPanel), i18n("friend_resume_title"))
	setText(slot0:findTF("statistics/bg2/title_name", slot0.rightPanel), i18n("friend_resume_data_title"))
	setText(slot0:findTF("statistics/exp_panel/ship_count/name", slot0.rightPanel), i18n("friend_resume_ship_count"))
	setText(slot0:findTF("statistics/exp_panel/combat_count/name", slot0.rightPanel), i18n("friend_resume_attack_count"))
	setText(slot0:findTF("statistics/exp_panel/succeed_rate/name", slot0.rightPanel), i18n("friend_resume_attack_win_rate"))
	setText(slot0:findTF("statistics/exp_panel/action_count/name", slot0.rightPanel), i18n("friend_event_count"))
	setText(slot0:findTF("statistics/exp_panel/exercise_count/name", slot0.rightPanel), i18n("friend_resume_manoeuvre_count"))
	setText(slot0:findTF("statistics/exp_panel/exercise_rate/name", slot0.rightPanel), i18n("friend_resume_manoeuvre_win_rate"))
	setText(slot0:findTF("basic/info_list/collection_rate/name", slot0.rightPanel), i18n("friend_resume_collection_rate"))
	setText(slot0:findTF("basic/info_list/score/name", slot0.rightPanel), i18n("friend_resume_fleet_gs"))
end

slot0_0.updateLive2DBtn = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot5, slot6, slot7, slot8, slot4_1
	slot3 = slot2_1:Find("state")
	slot4_1 = HXSet.autoHxShiftPath("live2d/" .. string.lower(slot1_1:getPainting()), nil, true)
	slot5 = BundleWizard.Inst:GetGroupMgr("L2D")
	slot6 = slot5.state

	if slot6 == DownloadState.None or slot6 == DownloadState.CheckFailure then
		slot5:CheckD()
	end

	slot7 = slot5:CheckF(slot4_1)

	if slot7 == DownloadState.CheckToUpdate or slot7 == DownloadState.UpdateFailure then
		setActive(slot2_1, true)
		setActive(slot3, false)
		setActive(slot2_1:Find("on"), false)
		setActive(slot2_1:Find("off"), true)
		onToggle(slot0_1, slot2_1, function (slot0)
			setActive(slot2_1:Find("on"), slot0)
			setActive(slot2_1:Find("off"), not slot0)

			if slot0 then
				VersionMgr.Inst:RequestUIForUpdateF("L2D", slot4_1, true)
			end
		end, SFX_PANEL)
		triggerToggle(slot2_1, false)
	elseif slot7 == DownloadState.Updating then
		setActive(slot2_1, true)
		setActive(slot3, true)
		setActive(slot2_1:Find("on"), false)
		setActive(slot2_1:Find("off"), false)

		slot2_1:GetComponent(typeof(Toggle)).interactable = true
	else
		slot8 = PathMgr.FileExists(PathMgr.getAssetBundle(slot4_1))

		setActive(slot2_1, slot8)

		if slot8 then
			setActive(slot3, false)
			onToggle(slot0_1, slot2_1, function (slot0)
				setActive(slot2_1:Find("on"), slot0)
				setActive(slot2_1:Find("off"), not slot0)
				getProxy(SettingsProxy):setCharacterSetting(slot1_1.id, SHIP_FLAG_L2D, slot0)
			end, SFX_PANEL)
			triggerToggle(slot2_1, getProxy(SettingsProxy):getCharacterSetting(slot1_1.id, SHIP_FLAG_L2D))
		end
	end

	if slot0_1.live2dTimer then
		slot0_1.live2dTimer:Stop()

		slot0_1.live2dTimer = nil
	end

	if slot7 == DownloadState.CheckToUpdate or slot7 == DownloadState.UpdateFailure or slot7 == DownloadState.Updating then
		slot0_1.live2dTimer = Timer.New(function ()
			slot0_1:updateLive2DBtn(slot1_1, slot2_1)
		end, 0.5, 1)

		slot0_1.live2dTimer:Start()
	end
end

slot0_0.updateCardByShip = function(slot0, slot1)
	if isActive(slot0.characters) then
		for slot5 = 1, 5 do
			if slot1.id == slot0.player.characters[slot5] then
				slot0:updateCard(slot5)
			end
		end
	end
end

slot0_0.updateCard = function(slot0_1, slot1)
	local slot4, slot7, slot11, slot2_1
	slot2_1 = slot0_1.player.characters[slot1]

	if slot0_1.secretary_max < slot1 and slot1 <= slot0_0.SECRETARY_MAX then
		setText(slot0_1.cards[slot1].tr:Find("lock/Text"), i18n("secretary_unlock" .. slot1))
	elseif slot0_0.SECRETARY_MAX < slot1 then
		setText(slot0_1.cards[slot1].tr:Find("lock/Text"), i18n("secretary_closed"))
	end

	if slot0_1.secretary_max < slot1 then
		slot0_1.cards[slot1]:update(nil, true)
	elseif slot2_1 then
		local slot3_1, slot8_1, slot9_1, slot10_1
		slot3_1 = getProxy(BayProxy):getShipById(slot2_1)

		slot0_1.cards[slot1]:update(slot3_1, false)
		slot0_1.cards[slot1]:updateProps(slot0_1:getCardAttrProps(slot3_1))

		slot4 = slot0_1.cards[slot1]

		slot0_1:updateLive2DBtn(slot3_1, slot4.tr:Find("mask/settings/l2d"))

		slot7 = PathMgr.FileExists(PathMgr.getAssetBundle(HXSet.autoHxShiftPath("spinepainting/" .. slot3_1:getPainting())))
		slot8_1 = slot4.tr:Find("mask/settings/sp")

		onToggle(slot0_1, slot8_1, function (slot0)
			setActive(slot8_1:Find("on"), slot0)
			setActive(slot8_1:Find("off"), not slot0)
			getProxy(SettingsProxy):setCharacterSetting(slot2_1, SHIP_FLAG_SP, slot0)
		end)
		triggerToggle(slot8_1, getProxy(SettingsProxy):getCharacterSetting(slot2_1, SHIP_FLAG_SP))
		setActive(slot8_1, slot7)

		slot9_1 = slot4.tr:Find("mask/settings/bg")

		onToggle(slot0_1, slot9_1, function (slot0)
			setActive(slot9_1:Find("on"), slot0)
			setActive(slot9_1:Find("off"), not slot0)
			getProxy(SettingsProxy):setCharacterSetting(slot2_1, SHIP_FLAG_BG, slot0)
		end)
		triggerToggle(slot9_1, getProxy(SettingsProxy):getCharacterSetting(slot2_1, SHIP_FLAG_BG))
		setActive(slot9_1, slot3_1:getShipBgPrint() ~= slot3_1:rarity2bgPrintForGet())

		slot10_1 = slot4.tr:Find("mask/settings/bgm")

		onToggle(slot0_1, slot10_1, function (slot0)
			setActive(slot10_1:Find("on"), slot0)
			setActive(slot10_1:Find("off"), not slot0)
			getProxy(SettingsProxy):setCharacterSetting(slot2_1, SHIP_FLAG_BGM, slot0)
		end)
		triggerToggle(slot10_1, getProxy(SettingsProxy):getCharacterSetting(slot2_1, SHIP_FLAG_BGM))
		setActive(slot10_1, false)

		slot11 = slot4.tr:Find("mask/skin")

		onButton(slot0_1, slot11, function ()
			slot0_1:emit(PlayerInfoMediator.CHANGE_SKIN, slot3_1)
		end)
		setActive(slot11, slot0_1:isCurrentShipExistSkin(slot3_1))
	else
		slot0_1.cards[slot1]:update(nil, false)
	end

	slot0_1:detachOnCardButton(slot0_1.cards[slot1])

	if slot1 <= slot0_1.secretary_max then
		slot0_1:attachOnCardButton(slot0_1.cards[slot1])
	end
end

slot0_0.initCharacters = function(slot0)
	if not slot0.cards then
		slot0.cards = {}
		slot1 = slot0.characters:Find("1")

		for slot5 = 1, 5 do
			table.insert(slot0.cards, FormationDetailCard.New(go(slot0.characters:Find(tostring(slot5)) or cloneTplTo(slot1, slot0.characters, slot5))))
		end
	end

	for slot4 = 1, 5 do
		slot0:updateCard(slot4)
	end
end

slot0_0.getCardAttrProps = function(slot0, slot1)
	local slot2
	slot2 = slot1:getShipCombatPower()
	slot3, slot4 = slot1:getIntimacyDetail()

	return {
		{
			i18n("word_lv"),
			slot1.level
		},
		{
			i18n("attribute_intimacy"),
			slot4
		},
		{
			i18n("word_synthesize_power"),
			"<color=#ffff00>" .. slot2 .. "</color>"
		}
	}
end

slot0_0.detachOnCardButton = function(slot0, slot1)
	slot2 = GetOrAddComponent(slot1.go, "EventTriggerListener")

	slot2:RemovePointClickFunc()
	slot2:RemoveBeginDragFunc()
	slot2:RemoveDragFunc()
	slot2:RemoveDragEndFunc()
end

slot0_0.change2ScrPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, GameObject.Find("OverlayCamera"):GetComponent("Camera"))
end

slot0_0.shift = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards

	if #slot3 > 0 then
		slot4 = slot3[slot2]
		slot3[slot2] = slot3[slot1]
		slot3[slot1] = slot4
	end

	slot0._shiftIndex = slot2
end

slot0_0.attachOnCardButton = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = GetOrAddComponent(slot1_1.go, "EventTriggerListener")
	slot0_1.eventTriggers[slot2_1] = true

	slot2_1:AddPointClickFunc(function (slot0, slot1)
		if not slot0_1.carddrag and slot0 == slot1_1.go then
			slot0_1:emit(PlayerInfoMediator.CHANGE_PAINT, slot1_1.shipVO)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
		end
	end)

	if slot1_1.shipVO then
		local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot11_1, slot12_1
		slot3_1 = slot0_1.cards
		slot4_1 = slot1_1.tr.parent
		slot4_1 = slot4_1:GetComponent("ContentSizeFitter")
		slot5_1 = slot1_1.tr.parent
		slot5_1 = slot5_1:GetComponent("HorizontalLayoutGroup")
		slot6_1 = slot1_1.tr.rect.width * 0.5
		slot7_1 = nil
		slot8_1 = 0
		slot9_1 = {}

		slot11_1 = function()
			for slot3 = 1, #slot3_1 do
				slot3_1[slot3].tr.anchoredPosition = slot9_1[slot3]
			end
		end

		slot12_1 = Timer.New(function ()
			for slot3 = 1, #slot3_1 do
				if slot3_1[slot3] and slot3_1[slot3] ~= slot1_1 then
					slot3_1[slot3].tr.anchoredPosition = slot3_1[slot3].tr.anchoredPosition * 0.5 + Vector2(slot9_1[slot3].x, slot9_1[slot3].y) * 0.5
				end
			end

			if slot7_1 and slot8_1 <= Time.realtimeSinceStartup then
				slot2_1:OnDrag(slot7_1)

				slot7_1 = nil
			end
		end, 0.03333333333333333, -1)

		slot2_1:AddBeginDragFunc(function ()
			if slot0_1.carddrag then
				return
			end

			slot0_1._currentDragDelegate = slot2_1
			slot0_1.carddrag = slot1_1
			slot4_1.enabled = false
			slot5_1.enabled = false

			slot1_1.tr:SetSiblingIndex(#slot3_1 - 1)

			for slot3 = 1, #slot3_1 do
				if slot3_1[slot3] == slot1_1 then
					slot0_1._shiftIndex = slot3
				end

				slot9_1[slot3] = slot3_1[slot3].tr.anchoredPosition
			end

			slot12_1:Start()
			LeanTween.scale(slot1_1.paintingTr, Vector3(1.1, 1.1, 0), 0.3)
		end)
		slot2_1:AddDragFunc(function (slot0, slot1)
			local slot2, slot3
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			slot2 = slot1_1.tr.localPosition
			slot2.x = slot0_1:change2ScrPos(slot1_1.tr.parent, slot1.position).x
			slot1_1.tr.localPosition = slot2

			if Time.realtimeSinceStartup < slot8_1 then
				slot7_1 = slot1

				return
			end

			slot3 = 1

			for slot7 = 1, #slot3_1 do
				if slot3_1[slot7] ~= slot1_1 and slot3_1[slot7].shipVO and slot1_1.tr.localPosition.x > slot3_1[slot7].tr.localPosition.x + (slot3 < slot0_1._shiftIndex and 1.1 or -1.1) * slot6_1 then
					slot3 = slot3 + 1
				end
			end

			if slot0_1._shiftIndex ~= slot3 then
				slot0_1:shift(slot0_1._shiftIndex, slot3)

				slot8_1 = Time.realtimeSinceStartup + 0.15
			end
		end)
		slot2_1:AddDragEndFunc(function (slot0, slot1)
			local slot4
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			resetCard = function()
				local slot0
				slot11_1()

				slot4_1.enabled = true
				slot5_1.enabled = true
				slot0_1._shiftIndex = nil

				slot12_1:Stop()

				slot0 = {}

				for slot4 = 1, #slot0_1.cards do
					slot0_1.cards[slot4].tr:SetSiblingIndex(slot4 - 1)

					slot0[slot4] = slot3_1[slot4].shipVO and slot3_1[slot4].shipVO.id
				end

				slot0_1:emit(PlayerInfoMediator.CHANGE_PAINTS, slot0)

				slot2_1.enabled = true
				slot0_1.carddrag = nil
			end

			slot0_1._forceDropCharacter = nil
			slot0_1._currentDragDelegate = nil
			slot2_1.enabled = false

			if slot0_1._forceDropCharacter then
				resetCard()

				slot1_1.paintingTr.localScale = Vector3(1, 1, 0)
			else
				slot4 = LeanTween.value(slot1_1.go, slot1_1.tr.anchoredPosition.x, slot9_1[slot0_1._shiftIndex].x, math.min(math.abs(slot1_1.tr.anchoredPosition.x - slot9_1[slot0_1._shiftIndex].x) / 200, 1) * 0.3)
				slot4 = slot4:setEase(LeanTweenType.easeOutCubic)
				slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
					local slot1
					slot1 = slot1_1.tr.anchoredPosition
					slot1.x = slot0
					slot1_1.tr.anchoredPosition = slot1
				end))

				slot4:setOnComplete(System.Action(function ()
					resetCard()
					LeanTween.scale(slot1_1.paintingTr, Vector3(1, 1, 0), 0.3)
				end))
			end
		end)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	if slot0.live2dTimer then
		slot0.live2dTimer:Stop()

		slot0.live2dTimer = nil
	end

	if slot0.eventTriggers then
		for slot4, slot5 in pairs(slot0.eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0.eventTriggers = nil
	end
end

return slot0_0
