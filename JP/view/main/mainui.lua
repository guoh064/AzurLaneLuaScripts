local slot1, slot0_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("MainUI", import("..base.BaseUI"))
slot1 = Mathf
slot0_0.EJECT_DURATION = 0.5
slot0_0.EJECT_DURATION_ENTER = 0.4
slot0_0.DIRECTION_RIGHT = 1
slot0_0.DIRECTION_DOWN = 2
slot0_0.DIRECTION_LEFT = 3
slot0_0.DIRECTION_UP = 4
slot0_0.DIRECTION_DOWN_RIGHT = 5
slot0_0.DIRECTION_UP_LEFT = 6
slot0_0.REVERT_VERTICAL = -1
slot0_0.REVERT_HERIZONTAL = -2
slot0_0.REVERT_HERIZONTAL_VERTICAL = -3
slot0_0.STATE_MAIN = 1
slot0_0.STATE_SECONDARY = 2
slot0_0.STATE_ALL_HIDE = 3
slot0_0.TOUCH_HEIGHT = 20
slot0_0.TOUCH_LOOP = 1
slot0_0.TOUCH_DURATION = 0.1
slot0_0.BREATH_HEIGHT = -20
slot0_0.DEFAULT_HEIGHT = -10
slot0_0.BREATH_DURATION = 2.3
slot0_0.CHAT_HEIGHT = 15
slot0_0.CHAT_DURATION = 0.3
slot0_0.PAINT_DEFAULT_POS_X = -600
slot0_0.CHAT_SHOW_TIME = 3
slot0_0.CHAT_INTERVAL = 30
slot0_0.CHAT_ANIMATION_TIME = 0.3
slot0_0.BASE_TIME_INFO = {
	{
		{
			0,
			5
		},
		"bg_main_night"
	},
	{
		{
			5,
			8
		},
		"bg_main_twilight"
	},
	{
		{
			8,
			16
		},
		"bg_main_day"
	},
	{
		{
			16,
			19
		},
		"bg_main_twilight"
	},
	{
		{
			19,
			24
		},
		"bg_main_night"
	}
}
slot0_0.BUFFTEXT_SHOW_TIME = 7
slot2_0 = nil
slot3_0 = pg.ship_spine_shift

slot0_0.getUIName = function(slot0)
	return "MainUI"
end

slot0_0.getDiffTimeInfo = function(slot0)
	local slot1, slot2, slot8
	slot1 = slot0_0.BASE_TIME_INFO

	if checkExist(getProxy(ActivityProxy):getActivityById(pg.gameset.dayandnight_bgm.key_value), {
		"isEnd"
	}) == false then
		slot1 = pg.gameset.dayandnight_bgm.description
	end

	slot2 = pg.TimeMgr.GetInstance():GetServerHour()

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot7[1]

		if slot8[1] <= slot2 and slot2 < slot8[2] then
			return slot7
		end
	end
end

slot0_0.getBGM = function(slot0)
	local slot1
	slot1 = slot0:getCurrentFlagship()

	if slot1:IsBgmSkin() and getProxy(SettingsProxy):IsBGMEnable() then
		return slot1:GetSkinBgm()
	end

	return slot0:getDiffTimeInfo()[3] or slot0_0.super.getBGM(slot0)
end

slot0_0.getCurrentFlagship = function(slot0)
	local slot2
	slot2 = getProxy(PlayerProxy):getData()

	return getProxy(BayProxy):getShipById(slot2.characters[getProxy(SettingsProxy):getCurrentSecretaryIndex()] or slot2.character)
end

slot0_0.setShips = function(slot0, slot1)
	slot0.ships = slot1
end

slot0_0.setBG = function(slot0_1)
	local slot1
	slot1 = PoolMgr.GetInstance()

	slot1:GetSprite("commonbg/" .. slot0_1:getDiffTimeInfo()[2], "", false, function (slot0)
		slot0_1.bgLoading = false

		slot0_1:setChangeBtnInteractable()
		setImageSprite(slot0_1._bg:Find("bg"), slot0)
	end)
end

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot2_0 = pg.AssistantInfo
end

slot0_0.init = function(slot0_1)
	slot0_1.redDotHelper = MainSceneRetDotHelper.New(slot0_1._go)
	slot0_1._leftPanel = slot0_1:findTF("toTop/frame/leftPanel")
	slot0_1._hideBtn = slot0_1:findTF("toTop/frame/leftPanel/hideButton")
	slot0_1._cameraBtn = slot0_1:findTF("toTop/frame/leftPanel/cameraButton")
	slot0_1._changeBtn = slot0_1:findTF("toTop/frame/leftPanel/changeBtn")
	slot0_1._chatBtn = slot0_1:findTF("toTop/frame/leftPanel/chatButton")
	slot0_1._monthCardBtn = slot0_1:findTF("toTop/frame/leftPanel/monthCardButton")
	slot0_1._commissionBtn = slot0_1:findTF("toTop/frame/leftPanel/commissionButton")
	slot0_1._commissionBtn.localPosition = Vector3(0, slot0_1._commissionBtn.localPosition.y, 0)
	slot0_1._wordBtn = slot0_1:findTF("toTop/frame/leftPanel/wordBtn")
	slot0_1._wordBtnOpen = slot0_1:findTF("toTop/frame/leftPanel/wordBtn/open")
	slot0_1._wordBtnClose = slot0_1:findTF("toTop/frame/leftPanel/wordBtn/close")
	slot0_1._rightPanel = slot0_1:findTF("toTop/frame/rightPanel")
	slot0_1._combatBtn = slot0_1:findTF("toTop/frame/rightPanel/eventPanel/combatBtn")
	slot0_1._formationBtn = slot0_1:findTF("toTop/frame/rightPanel/eventPanel/formationButton")
	slot0_1._rightTopPanel = slot0_1:findTF("toTop/frame/rightTopPanel")
	slot0_1._friendBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/friendButton")
	slot0_1._mailBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/mailButton")
	slot0_1._noticeBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/noticeButton")
	slot0_1._settingBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/settingButton")
	slot0_1._rankBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/rankButton")
	slot0_1._collectionBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/collectionButton")
	slot0_1._memoryBtn = slot0_1:findTF("toTop/frame/rightTopPanel/bg/btnsArea/memoryButton")
	slot0_1._monopolyBtn = slot0_1:findTF("rightPanel/linkBtns/monopoly_btn")
	slot0_1._blackWhitBtn = slot0_1:findTF("rightPanel/linkBtns/blackwhite_btn")
	slot0_1._memoryBookBtn = slot0_1:findTF("rightPanel/linkBtns/memorybook_btn")
	slot0_1._ActivityBtns = slot0_1:findTF("linkBtns", slot0_1._rightPanel)
	slot0_1._ActivityBtnTpl = slot0_1:findTF("buttonTpl", slot0_1._rightPanel)
	rtf(slot0_1._ActivityBtnTpl).anchoredPosition = Vector2.zero
	slot0_1._bottomPanel = slot0_1:findTF("toTop/frame/bottomPanel")
	slot0_1._dockBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/dockBtn")
	slot0_1._equipBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/equipButton")
	slot0_1._phonyui = slot0_1:findTF("toTop/frame/phonyui")
	slot0_1._settingBottom = slot0_1:findTF("toTop/frame/settingBottom")
	slot0_1._moveBtn = slot0_1:findTF("toTop/frame/settingBottom/move")
	slot0_1._setBtn = slot0_1:findTF("toTop/frame/settingBottom/set")
	slot0_1._setOn = slot0_1:findTF("toTop/frame/settingBottom/set/on")
	slot0_1._setOff = slot0_1:findTF("toTop/frame/settingBottom/set/off")
	slot0_1._moveOn = slot0_1:findTF("toTop/frame/settingBottom/move/on")
	slot0_1._moveOff = slot0_1:findTF("toTop/frame/settingBottom/move/off")
	slot0_1._settingRight = slot0_1:findTF("toTop/frame/settingRight")
	slot0_1._resetBtn = slot0_1:findTF("toTop/frame/settingRight/reset")
	slot0_1._saveBtn = slot0_1:findTF("toTop/frame/settingRight/save")
	slot0_1._backBtn = slot0_1:findTF("toTop/frame/settingRight/back")
	slot0_1._voteBookBtn = slot0_1:findTF("btm/vote_book_btn", slot0_1._bottomPanel)
	slot0_1._buildBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/buildButton")
	slot0_1._taskBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/taskButton")
	slot0_1._guildButton = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/guildButton")
	slot0_1._mallBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/mallBtn")
	slot0_1._mallSellTag = slot0_1:findTF("SellTag", slot0_1._mallBtn)
	slot0_1._skinSellTag = slot0_1:findTF("skinTag", slot0_1._mallBtn)
	slot0_1._montgcardTag = slot0_1:findTF("MonthcardTag", slot0_1._mallBtn)
	slot0_1._freeGiftTag = slot0_1:findTF("tip", slot0_1._mallBtn)
	slot0_1._freeBuildTag = slot0_1:findTF("buildTag", slot0_1._buildBtn)
	slot0_1._liveBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/liveButton")
	slot0_1._technologyBtn = slot0_1:findTF("toTop/frame/bottomPanel/btm/buttons_container/technologyButton")
	slot0_1._bottomBlur = slot0_1._bottomPanel:Find("btm")
	slot0_1._rightTopBlur = slot0_1._rightTopPanel:Find("bg")
	slot0_1._playerResOb = slot0_1:findTF("toTop/frame/playerRes")
	slot0_1._resPanel = PlayerResource.New()

	tf(slot0_1._resPanel._go):SetParent(tf(slot0_1._playerResOb), false)

	slot0_1._commanderPanel = slot0_1:findTF("toTop/frame/commanderPanel")
	slot0_1._commanderPanelbg = slot0_1:findTF("toTop/top")
	slot0_1._commanderInfoBtn = slot0_1:findTF("top/iconBack", slot0_1._commanderPanel)
	slot0_1._nameLabel = slot0_1:findTF("top/playerInfoBg2/playerInfoBg/nameLabel", slot0_1._commanderPanel)
	slot0_1._levelLabel = slot0_1:findTF("top/playerInfoBg2/playerInfoBg/levelLabel", slot0_1._commanderPanel)
	slot0_1._expBar = slot0_1:findTF("top/playerInfoBg2/playerInfoBg/expArea", slot0_1._commanderPanel):GetComponent(typeof(Slider))
	slot0_1._icon = slot0_1:findTF("top/iconBack/icon", slot0_1._commanderPanel)
	slot0_1._buffList = slot0_1:findTF("buffList", slot0_1._commanderPanel)
	slot0_1._buffTpl = slot0_1:findTF("buff", slot0_1._buffList)
	slot0_1._buffText = slot0_1:findTF("buffText", slot0_1._commanderPanel)
	slot0_1._linkBtns = slot0_1:findTF("link_btns", slot0_1._commanderPanel)
	slot0_1.traingCampBtn = slot0_1:findTF("traningcamp", slot0_1._linkBtns)
	slot0_1.refluxBtn = slot0_1:findTF("return", slot0_1._linkBtns)
	slot0_1.exSkinBtn = slot0_1:findTF("ex_skin_btn", slot0_1._commanderPanel)

	setActive(slot0_1.exSkinBtn, false)
	setActive(slot0_1._buffText, false)

	slot0_1._btmbg = slot0_1:findTF("toTop/btm")
	slot0_1._paintingTF = slot0_1:findTF("paint")
	slot0_1._paintingBgTf = slot0_1:findTF("paintBg")
	slot0_1._paintingContainer = slot0_1:findTF("paint/fitter")
	slot0_1._chatTextBg = slot0_1:findTF("chat/chatbgtop")
	slot0_1._chatText = slot0_1:findTF("chat/Text")
	slot0_1._chat = slot0_1:findTF("chat")
	slot0_1.initChatBgH = slot0_1._chatTextBg.sizeDelta.y
	slot0_1.effectTF = slot0_1:findTF("effect", slot0_1._paintingTF)
	slot0_1._chatBg = slot0_1:findTF("chatPreview", slot0_1._rightPanel)
	slot0_1._chatEmptySign = slot0_1:findTF("EmptySign", slot0_1._chatBg)

	setActive(slot0_1._chatEmptySign, false)

	slot0_1._chatList = slot0_1:findTF("list", slot0_1._chatBg)
	slot0_1._chatItem = slot0_1:findTF("item", slot0_1._chatBg).gameObject

	slot0_1._chatItem:SetActive(false)

	slot0_1._chatActBtn = slot0_1:findTF("ActivityBtn", slot0_1._chatBg)
	slot0_1._chatActBtnDisable = slot0_1:findTF("ActivityBtnDisable", slot0_1._chatBg)
	slot0_1.hideChatFlag = PlayerPrefs.GetInt(HIDE_CHAT_FLAG)

	setActive(slot0_1._chatActBtn, slot0_1.hideChatFlag)
	setActive(slot0_1._chatActBtnDisable, not slot0_1.hideChatFlag)

	if LOCK_HIDE_CHAT then
		SetActive(slot0_1._chatActBtn, false)
	end

	slot0_1._bg = slot0_1:findTF("Sea")
	slot0_1._currentState = slot0_0.STATE_MAIN
	slot0_1._chat.localScale = Vector3(0, 0)
	slot0_1._paintingOffset = 0
	slot0_1.toTopPanel = slot0_1:findTF("toTop")
	slot0_1.skinExpireDisplayPage = SkinExpireDisplayPage.New(slot0_1.toTopPanel, slot0_1.event)
	slot0_1.attireExpireDisplayPage = AttireExpireDisplayPage.New(slot0_1.toTopPanel, slot0_1.event)
	slot0_1.skinExperienceDiplayPage = SkinExperienceDiplayPage.New(slot0_1.toTopPanel, slot0_1.event)
	slot0_1.secondaryPage = MainUISecondaryPage.New(slot0_1:findTF("MainUISecondaryPanel"), slot0_1)
	slot0_1._paintingTimer = Timer.New(function ()
		slot0_1._paintingBgTf.localScale = slot0_1._paintingTF.localScale
		slot0_1._paintingBgTf.localPosition = slot0_1._paintingBgTf.localPosition + (slot0_1._paintingTF.localPosition - slot0_1._paintingBgTf.localPosition) * 0.6
	end, 0.033, -1)

	slot0_1._paintingTimer:Start()
	slot0_1._paintingTimer:Pause()
end

slot0_0.uiEnterAnim = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = nil

	if slot0_1.contextData.isFromLogin or getProxy(PlayerProxy):getFlag("battle") then
		local slot2_1
		slot2_1 = GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup))

		slot1 = function(...)
			slot0_1:enablePartialBlur()

			if slot0_1.tempFlagShip then
				slot2_1.blocksRaycasts = true
			else
				slot2_1.blocksRaycasts = true
			end
		end

		slot2_1.blocksRaycasts = false
	else
		slot0_1:enablePartialBlur()
	end

	slot2 = getProxy(PlayerProxy)
	slot3 = slot2:getData()
	slot4 = getProxy(SettingsProxy):getCurrentSecretaryIndex()

	if slot2:getFlag("battle") then
		slot4 = math.random(#slot3.characters)

		getProxy(SettingsProxy):setCurrentSecretaryIndex(slot4)
	end

	slot0_1:loadChar(getProxy(BayProxy):getShipById(slot3.characters[slot4]):getPainting())

	slot0_1.tempFlagShip = getProxy(BayProxy):getShipById(slot3.characters[slot4])

	if slot0_1.tempFlagShip then
		slot0_1:updateFlagShip(slot0_1.tempFlagShip)
	end

	setAnchoredPosition(slot0_1._bottomPanel, Vector2(0, -128))
	setAnchoredPosition(slot0_1._btmbg, Vector2(0, -128))
	setAnchoredPosition(slot0_1._commanderPanel, Vector2(0, 141))
	setAnchoredPosition(slot0_1._commanderPanelbg, Vector2(0, 141))
	setAnchoredPosition(slot0_1._leftPanel, Vector2(-222, 0))
	setAnchoredPosition(slot0_1._rightPanel, Vector2(847, 0))
	setAnchoredPosition(slot0_1._rightTopPanel, Vector2(847, 0))
	setAnchoredPosition(slot0_1._playerResOb, Vector2(0, 77))
	slot0_1:ejectGimmick(slot0_1._bottomPanel, slot0_0.REVERT_VERTICAL, slot0_0.EJECT_DURATION_ENTER, nil, 0, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._btmbg, slot0_0.REVERT_VERTICAL, slot0_0.EJECT_DURATION_ENTER, nil, 0, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._playerResOb, slot0_0.REVERT_VERTICAL, slot0_0.EJECT_DURATION_ENTER, nil, 0, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._commanderPanel, slot0_0.REVERT_HERIZONTAL_VERTICAL, slot0_0.EJECT_DURATION_ENTER, nil, 0, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._commanderPanelbg, slot0_0.REVERT_HERIZONTAL_VERTICAL, slot0_0.EJECT_DURATION_ENTER, nil, 0, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._rightTopPanel, slot0_0.REVERT_HERIZONTAL, slot0_0.EJECT_DURATION_ENTER, nil, 0.1, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._rightPanel, slot0_0.REVERT_HERIZONTAL, slot0_0.EJECT_DURATION_ENTER, nil, 0.2, {
		0,
		1
	})
	slot0_1:ejectGimmick(slot0_1._leftPanel, slot0_0.REVERT_HERIZONTAL, slot0_0.EJECT_DURATION_ENTER, slot1, 0.2, {
		0,
		1
	})
end

slot0_0.openSecondaryPanel = function(slot0)
	slot0.secondaryPage:Show(slot0._player)
end

slot0_0.closeSecondaryPanel = function(slot0, slot1)
	if slot1 then
		slot0:enablePartialBlur()
	end

	if slot0.secondaryPage then
		slot0.secondaryPage:Hide()
	end
end

slot0_0.disablePartialBlur = function(slot0)
	if slot0._tf then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.toTopPanel, slot0._tf)
	end
end

slot0_0.enablePartialBlur = function(slot0)
	local slot2
	if slot0._tf then
		slot1 = {}

		table.insert(slot1, slot0.toTopPanel:Find("frame/rightTopPanel/bg"))
		table.insert(slot1, slot0.toTopPanel:Find("frame/rightPanel/eventPanel"))
		table.insert(slot1, slot0.toTopPanel:Find("frame/rightPanel/chatPreview"))

		slot2 = pg.UIMgr.GetInstance()

		slot2:OverlayPanelPB(slot0.toTopPanel, {
			pbList = slot1
		})
	end
end

slot0_0.emit = function(slot0, ...)
	if slot0.event then
		slot0.event:emit(...)
	end
end

slot4_0, slot5_0 = nil

slot0_0.didEnter = function(slot0_1)
	local slot1, slot5, slot6, slot8, slot4_1
	slot0_1:setBG()
	setActive(slot0_1._phonyui, false)

	slot1 = getProxy(UserProxy)

	if slot1.data.limitServerIds and #slot1.data.limitServerIds > 0 then
		return
	end

	onToggle(slot0_1, slot0_1._moveBtn, function (slot0)
		local slot1, slot2, slot5, slot6
		setActive(slot0_1._moveOn, slot0)
		setActive(slot0_1._moveOff, not slot0)

		if slot0 then
			local slot3_2, slot4_2, slot9_2, slot10_2, slot11_2, slot12_2, slot13_2, slot14_2, slot15_2, slot16_2, slot17_2
			LeanTween.cancel(go(slot0_1._paintingTF))

			slot0_1.paintMoving = true
			slot0_1._setBtn:GetComponent(typeof(Toggle)).interactable = false
			slot0_1._setBtn:Find("off"):GetComponent("Image").color = Color.New(1, 1, 1, 0.5)
			slot0_1._setBtn:Find("on"):GetComponent("Image").color = Color.New(1, 1, 1, 0.5)
			slot0_1._bg:GetComponent(typeof(Button)).enabled = false
			slot0_1._paintingTF:GetComponent("CanvasGroup").blocksRaycasts = false
			slot1 = slot0_1.flagShip
			slot2 = slot1:getPainting()
			slot3_2 = getProxy(SettingsProxy):getCharacterSetting(slot1.id, SHIP_FLAG_L2D)
			slot3_2 = slot3_2 and (slot2 == "biaoqiang" or slot2 == "z23" or slot2 == "lafei" or slot2 == "lingbo" or slot2 == "mingshi" or slot2 == "xuefeng")
			slot4_2 = slot0_1._paintingTF
			slot5 = slot4_2.anchoredPosition.x
			slot6 = slot4_2.anchoredPosition.y
			slot0_1.anchoredY = slot0_1._paintingTF.anchoredPosition.y
			slot9_2 = slot0_1._tf.rect.width / UnityEngine.Screen.width
			slot10_2 = slot0_1._tf.rect.height / UnityEngine.Screen.height
			slot11_2 = slot4_2.rect.width / 2
			slot12_2 = slot4_2.rect.height / 2
			slot13_2, slot14_2 = nil
			slot15_2 = GetOrAddComponent(slot0_1._bg, "MultiTouchZoom")

			slot15_2:SetZoomTarget(slot0_1._paintingTF)

			slot16_2 = GetOrAddComponent(slot0_1._bg, "EventTriggerListener")
			slot16_2.enabled = true
			slot15_2.enabled = true
			slot17_2 = true

			slot16_2:AddPointDownFunc(function (slot0)
				if Input.touchCount == 1 or Application.isEditor then
					slot17_2 = true
				elseif Input.touchCount >= 2 then
					slot17_2 = false
				end
			end)
			slot16_2:AddPointUpFunc(function (slot0)
				if Input.touchCount <= 2 then
					slot17_2 = true
				end
			end)
			slot16_2:AddBeginDragFunc(function (slot0, slot1)
				slot13_2 = slot1.position.x * slot9_2 - slot11_2 - tf(slot0_1._paintingTF).localPosition.x
				slot14_2 = slot1.position.y * slot10_2 - slot12_2 - tf(slot0_1._paintingTF).localPosition.y
			end)
			slot16_2:AddDragFunc(function (slot0, slot1)
				local slot2
				if slot17_2 then
					slot2 = tf(slot0_1._paintingTF).localPosition

					if slot3_2 then
						tf(slot0_1._paintingTF).localPosition = Vector3(slot1.position.x * slot9_2 - slot11_2 - slot13_2, tf(slot0_1._paintingTF).localPosition.y, -22)
					else
						tf(slot0_1._paintingTF).localPosition = Vector3(slot1.position.x * slot9_2 - slot11_2 - slot13_2, slot1.position.y * slot10_2 - slot12_2 - slot14_2, -22)
					end

					slot0_1.anchoredY = slot4_2.anchoredPosition.y
				end
			end)

			slot4_0 = function()
				slot16_2.enabled = false
				slot15_2.enabled = false
			end

			return
		end

		slot0_1.paintMoving = false
		slot0_1._bg:GetComponent(typeof(Button)).enabled = true
		slot0_1._paintingTF:GetComponent("CanvasGroup").blocksRaycasts = true

		slot0_1:paintBreath()

		slot0_1.toTopPanel:GetComponent("CanvasGroup").interactable = true
		slot0_1._setBtn:GetComponent(typeof(Toggle)).interactable = true
		slot0_1._setBtn:Find("off"):GetComponent("Image").color = Color.New(1, 1, 1, 1)
		slot0_1._setBtn:Find("on"):GetComponent("Image").color = Color.New(1, 1, 1, 1)

		if slot4_0 then
			slot4_0()
		end
	end)

	GetComponent(slot0_1._moveBtn, typeof(Toggle)).isOn = false

	onToggle(slot0_1, slot0_1._setBtn, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10
		setActive(slot0_1._setOn, slot0)
		setActive(slot0_1._setOff, not slot0)

		if slot0 then
			local slot7_2, slot13_2, slot14_2, slot15_2, slot16_2, slot17_2, slot18_2, slot19_2, slot20_2, slot21_2
			triggerToggle(slot0_1._moveBtn, false)
			LeanTween.moveX(slot0_1._setBtn, -220, 0.5)
			setToggleEnabled(slot0_1._moveBtn, false)
			setActive(slot0_1._moveBtn, false)
			setImageAlpha(slot0_1._backBtn, 0)
			setButtonEnabled(slot0_1._backBtn, false)
			setActive(slot0_1._backBtn, false)
			setActive(slot0_1._resetBtn, true)
			LeanTween.alpha(slot0_1._resetBtn, 1, 0.5):setOnComplete(System.Action(function ()
				setButtonEnabled(slot0_1._resetBtn, true)
			end))
			setActive(slot0_1._saveBtn, true)
			LeanTween.alpha(slot0_1._saveBtn, 1, 0.5):setOnComplete(System.Action(function ()
				setButtonEnabled(slot0_1._saveBtn, true)
			end))
			setActive(slot0_1._phonyui, true)
			LeanTween.cancel(go(slot0_1._paintingTF))

			slot0_1.paintMoving = true
			slot1 = GetOrAddComponent(findTF(slot0_1._paintingTF, "fitter"), "PaintingScaler")

			slot1:Snapshoot()

			slot1.FrameName = "mainNormal"
			findTF(slot0_1._paintingTF, "live2d").anchoredPosition = Vector2(170, 0)
			slot2, slot3, slot4 = getProxy(SettingsProxy):getSkinPosSetting(slot0_1.flagShip.skinId)

			if slot2 then
				slot0_1._paintingTF.anchoredPosition = Vector2(slot2, slot3)
				slot0_1._paintingTF.localScale = Vector3(slot4, slot4, 1)
			else
				slot0_1._paintingTF.anchoredPosition = Vector2(slot0_0.PAINT_DEFAULT_POS_X, slot0_0.DEFAULT_HEIGHT)
				slot0_1._paintingTF.localScale = Vector3.one
			end

			slot0_1._bg:GetComponent(typeof(Button)).enabled = false
			slot0_1._paintingTF:GetComponent("CanvasGroup").blocksRaycasts = false
			slot5 = slot0_1.flagShip
			slot6 = slot5:getPainting()
			slot7_2 = getProxy(SettingsProxy):getCharacterSetting(slot5.id, SHIP_FLAG_L2D)
			slot7_2 = slot7_2 and (slot6 == "biaoqiang" or slot6 == "z23" or slot6 == "lafei" or slot6 == "lingbo" or slot6 == "mingshi" or slot6 == "xuefeng")
			slot8 = slot0_1._paintingTF
			slot9 = slot8.anchoredPosition.x
			slot10 = slot8.anchoredPosition.y
			slot13_2 = slot0_1._tf.rect.width / UnityEngine.Screen.width
			slot14_2 = slot0_1._tf.rect.height / UnityEngine.Screen.height
			slot15_2 = slot8.rect.width / 2
			slot16_2 = slot8.rect.height / 2
			slot17_2, slot18_2 = nil
			slot19_2 = GetOrAddComponent(slot0_1._bg, "MultiTouchZoom")

			slot19_2:SetZoomTarget(slot0_1._paintingTF)

			slot20_2 = GetOrAddComponent(slot0_1._bg, "EventTriggerListener")
			slot20_2.enabled = true
			slot19_2.enabled = true
			slot21_2 = true

			slot20_2:AddPointDownFunc(function (slot0)
				if Input.touchCount == 1 or Application.isEditor then
					slot21_2 = true
				elseif Input.touchCount >= 2 then
					slot21_2 = false
				end
			end)
			slot20_2:AddPointUpFunc(function (slot0)
				if Input.touchCount <= 2 then
					slot21_2 = true
				end
			end)
			slot20_2:AddBeginDragFunc(function (slot0, slot1)
				slot17_2 = slot1.position.x * slot13_2 - slot15_2 - tf(slot0_1._paintingTF).localPosition.x
				slot18_2 = slot1.position.y * slot14_2 - slot16_2 - tf(slot0_1._paintingTF).localPosition.y
			end)
			slot20_2:AddDragFunc(function (slot0, slot1)
				local slot2
				if slot21_2 then
					slot2 = tf(slot0_1._paintingTF).localPosition

					if slot7_2 then
						tf(slot0_1._paintingTF).localPosition = Vector3(slot1.position.x * slot13_2 - slot15_2 - slot17_2, tf(slot0_1._paintingTF).localPosition.y, -22)
					else
						tf(slot0_1._paintingTF).localPosition = Vector3(slot1.position.x * slot13_2 - slot15_2 - slot17_2, slot1.position.y * slot14_2 - slot16_2 - slot18_2, -22)
					end
				end
			end)

			slot5_0 = function()
				slot20_2.enabled = false
				slot19_2.enabled = false
			end

			return
		end

		slot1 = LeanTween.moveX(slot0_1._setBtn, -450, 0.5)

		slot1:setOnComplete(System.Action(function ()
			setToggleEnabled(slot0_1._moveBtn, true)
			setActive(slot0_1._moveBtn, true)
		end))
		setActive(slot0_1._backBtn, true)

		slot1 = LeanTween.alpha(slot0_1._backBtn, 1, 0.5)

		slot1:setOnComplete(System.Action(function ()
			setButtonEnabled(slot0_1._backBtn, true)
		end))
		setImageAlpha(slot0_1._resetBtn, 0)
		setButtonEnabled(slot0_1._resetBtn, false)
		setActive(slot0_1._resetBtn, false)
		setImageAlpha(slot0_1._saveBtn, 0)
		setButtonEnabled(slot0_1._saveBtn, false)
		setActive(slot0_1._saveBtn, false)
		setActive(slot0_1._phonyui, false)

		slot0_1.paintMoving = false

		if slot5_0 then
			slot5_0()
		end

		slot0_1._moveBtn:GetComponent(typeof(Toggle)).interactable = true

		slot0_1:paintMove(slot0_1._paintingOffset, "mainFullScreen", true, 0, 0)

		slot0_1._bg:GetComponent(typeof(Button)).enabled = true
		slot0_1._paintingTF:GetComponent("CanvasGroup").blocksRaycasts = true
		slot0_1.anchoredY = slot0_0.DEFAULT_HEIGHT

		slot0_1:paintBreath()
	end)
	setActive(slot0_1._setBtn, SECRETARY_POS)
	onButton(slot0_1, slot0_1._saveBtn, function ()
		local slot2, slot0_2, slot1_2
		slot0_2 = slot0_1._paintingTF.anchoredPosition
		slot1_2 = slot0_1._paintingTF.localScale.x
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			content = i18n("secretary_pos_save"),
			onYes = function ()
				getProxy(SettingsProxy):setSkinPosSetting(slot0_1.flagShip.skinId, slot0_2.x, slot0_2.y, slot1_2)
				pg.TipsMgr.GetInstance():ShowTips(i18n("secretary_pos_save_success"))
				triggerToggle(slot0_1._setBtn, false)
				slot0_1:switchForm(slot0_0.STATE_MAIN)
			end
		})
	end)
	setImageAlpha(slot0_1._saveBtn, 0)
	setButtonEnabled(slot0_1._saveBtn, false)
	setActive(slot0_1._saveBtn, false)
	onButton(slot0_1, slot0_1._resetBtn, function ()
		getProxy(SettingsProxy):resetSkinPosSetting(slot0_1.flagShip.skinId)

		slot0_1._paintingTF.anchoredPosition = Vector2(slot0_0.PAINT_DEFAULT_POS_X, slot0_0.DEFAULT_HEIGHT)
		slot0_1._paintingTF.localScale = Vector3.one
		findTF(slot0_1._paintingTF, "live2d").anchoredPosition = Vector2(170, 0)
	end)
	setImageAlpha(slot0_1._resetBtn, 0)
	setButtonEnabled(slot0_1._resetBtn, false)
	setActive(slot0_1._resetBtn, false)
	onButton(slot0_1, slot0_1._backBtn, function ()
		triggerToggle(slot0_1._moveBtn)
		slot0_1:switchForm(slot0_0.STATE_MAIN)
	end)
	onButton(slot0_1, slot0_1.traingCampBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_TRANINGCAMP)
	end, SFX_PANEL)
	slot0_1:uiEnterAnim()
	onButton(slot0_1, slot0_1.traingCampBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_TRANINGCAMP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.refluxBtn, function ()
		slot0_1:emit(MainUIMediator.GO_SCENE, {
			SCENE.REFLUX
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._combatBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_LEVEL)
	end, SFX_UI_WEIGHANCHOR_BATTLE)
	onButton(slot0_1, slot0_1._dockBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_CHUANWUSTART, DockyardScene.MODE_OVERVIEW)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._hideBtn, function ()
		slot0_1:switchForm(slot0_0.STATE_ALL_HIDE)
	end, SFX_MAIN)

	if PLATFORM_CODE == PLATFORM_JP and pg.SdkMgr.GetInstance():GetChannelUID() == "2" then
		setActive(slot0_1._cameraBtn, false)
		print("au platform，hide camera btn")
	else
		print("not au platform，show camera btn")
		onButton(slot0_1, slot0_1._cameraBtn, function ()
			local slot0
			if PLATFORM_CODE == PLATFORM_CH and pg.SdkMgr.GetInstance():GetChannelUID() == "yun" then
				pg.TipsMgr.GetInstance():ShowTips("指挥官，当前平台不支持该功能哦")

				return
			end

			if CheckPermissionGranted(ANDROID_CAMERA_PERMISSION) then
				slot0_1:openSnapShot()
			else
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("apply_permission_camera_tip1"),
					onYes = function ()
						ApplyPermission({
							ANDROID_CAMERA_PERMISSION
						})
					end
				})
			end
		end, SFX_MAIN)
	end

	setActive(slot0_1._changeBtn, #getProxy(PlayerProxy):getData().characters > 1)
	onButton(slot0_1, slot0_1._changeBtn, function ()
		local slot1, slot3
		if slot0_1._currentVoice then
			slot0_1._currentVoice:Stop(true)
		end

		slot0_1._currentVoice = nil

		slot0_1:stopCurVoice()

		slot0_1.chatFlag = false

		if slot0_1._delayL2dSeID then
			LeanTween.cancel(slot0_1._delayL2dSeID)

			slot0_1._delayL2dSeID = nil
		end

		if slot0_1._delayVoiceTweenID then
			LeanTween.cancel(slot0_1._delayVoiceTweenID)

			slot0_1._delayVoiceTweenID = nil
		end

		slot0_1._changeBtn:GetComponent(typeof(Button)).interactable = false
		slot0_1.bgLoading = true
		slot0_1.paintingLoading = true
		slot1 = getProxy(PlayerProxy):getData()

		if #slot1.characters == 1 then
			return
		end

		slot3 = getProxy(BayProxy):getShipById(slot1.characters[getProxy(SettingsProxy):rotateCurrentSecretaryIndex()])

		slot0_1:updateFlagShip(slot3)
		slot0_1:setFlagShip(slot3)

		if slot0_1.shipPrefab and slot0_1.shipModel then
			PoolMgr.GetInstance():ReturnSpineChar(slot0_1.shipPrefab, slot0_1.shipModel)

			slot0_1.shipPrefab = nil
			slot0_1.shipModel = nil
		end

		slot0_1:loadChar(slot3:getPainting())

		if slot0_1._lastChatTween then
			slot0_1._lastChatTween:setDelay(0)
		end

		slot0_1:PlayBGM()
	end)
	onButton(slot0_1, slot0_1._mallBtn, function ()
		slot0_1:emit(MainUIMediator.GO_MALL)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._commissionBtn, function ()
		if not LeanTween.isTweening(go(slot0_1._commissionBtn)) then
			LeanTween.moveX(slot0_1._commissionBtn, -1 * slot0_1._commissionBtn.rect.width, 0.2):setOnComplete(System.Action(function ()
				slot0_1:emit(MainUIMediator.OPEN_COMMISSION_INFO)
			end))
		end
	end, SFX_UI_INFO)
	onButton(slot0_1, slot0_1._friendBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_FRIEND)
	end, SFX_UI_MENU)
	onButton(slot0_1, slot0_1._buildBtn, function ()
		slot0_1:emit(MainUIMediator.GETBOAT)
	end, SFX_UI_BUILDING)
	onButton(slot0_1, slot0_1._taskBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_TASK)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._equipBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_ARMORYSCENE)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._formationBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_BIANDUI, defaultValue(slot0_1.contextData.fleetId, 1))
	end, SFX_UI_FORMATION)
	onButton(slot0_1, slot0_1._collectionBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_COLLECT_SHIP)
	end, SFX_UI_MENU)
	onButton(slot0_1, slot0_1._memoryBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_MEMORY)
	end, SFX_UI_MENU)

	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1._player.level, "NewGuildMediator") then
		setActive(slot0_1:findTF("lock", slot0_1._guildButton), true)

		slot0_1._guildButton:GetComponent(typeof(Image)).color = Color(0.3, 0.3, 0.3, 1)
	else
		setActive(slot0_1:findTF("lock", slot0_1._guildButton), false)

		slot0_1._guildButton:GetComponent(typeof(Image)).color = Color(1, 1, 1, 1)
	end

	onButton(slot0_1, slot0_1._guildButton, function ()
		slot0_1:emit(MainUIMediator.OPEN_GUILD)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._mailBtn, function ()
		if BATTLE_DEBUG then
			slot0_1:emit(MainUIMediator.TMP_DEBUG)
		else
			slot0_1:emit(MainUIMediator.OPEN_MAIL)
		end
	end, SFX_UI_MENU)
	onButton(slot0_1, slot0_1._chatBtn, function ()
		if not slot0_1.hideChatFlag or slot0_1.hideChatFlag ~= 1 then
			slot0_1:emit(MainUIMediator.OPEN_CHATVIEW)
		end
	end, SFX_UI_CHAT)
	onButton(slot0_1, slot0_1._chatBg, function ()
		if not LeanTween.isTweening(go(slot0_1._commissionBtn)) and (not slot0_1.hideChatFlag or slot0_1.hideChatFlag ~= 1) then
			slot0_1:emit(MainUIMediator.OPEN_CHATVIEW)
		end
	end, SFX_UI_CHAT)
	onButton(slot0_1, slot0_1._settingBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_SETTINGS)
	end, SFX_UI_MENU)
	onButton(slot0_1, slot0_1._chatActBtn, function ()
		local slot2, slot0_2
		slot0_2 = slot0_1.hideChatFlag
		slot0_2 = slot0_2 and slot0_1.hideChatFlag == 1
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			content = i18n(slot0_2 and "show_chat_warning" or "hide_chat_warning"),
			onYes = function ()
				if slot0_2 then
					PlayerPrefs.SetInt(HIDE_CHAT_FLAG, 0)
				else
					PlayerPrefs.SetInt(HIDE_CHAT_FLAG, 1)
				end

				slot0_1.hideChatFlag = PlayerPrefs.GetInt(HIDE_CHAT_FLAG)

				slot0_1:sethideChatBtn()
			end
		})
	end, SFX_UI_PANEL)
	onButton(slot0_1, slot0_1._chatActBtnDisable, function ()
		local slot2, slot0_2
		slot0_2 = slot0_1.hideChatFlag
		slot0_2 = slot0_2 and slot0_1.hideChatFlag == 1
		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			content = i18n(slot0_2 and "show_chat_warning" or "hide_chat_warning"),
			onYes = function ()
				if slot0_2 then
					PlayerPrefs.SetInt(HIDE_CHAT_FLAG, 0)
				else
					PlayerPrefs.SetInt(HIDE_CHAT_FLAG, 1)
				end

				slot0_1.hideChatFlag = PlayerPrefs.GetInt(HIDE_CHAT_FLAG)

				slot0_1:sethideChatBtn()
			end
		})
	end, SFX_UI_PANEL)
	slot0_1:sethideChatBtn()
	onButton(slot0_1, slot0_1._noticeBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_BULLETINBOARD)
	end, SFX_UI_MENU)
	SetActive(slot0_1._rankBtn, pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1._player.level, "BillboardMediator"))
	onButton(slot0_1, slot0_1._rankBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_RANK)
	end, SFX_UI_MENU)
	onButton(slot0_1, slot0_1._commanderInfoBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_PLAYER_INFO_LAYER)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._bg, function ()
		if slot0_1._currentState == slot0_0.STATE_ALL_HIDE then
			slot0_1:switchForm(slot0_0.STATE_MAIN)
		end
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._paintingTF, function ()
		local slot1
		if slot0_1._currentState == slot0_0.STATE_ALL_HIDE and getToggleState(slot0_1._moveBtn) then
			-- Nothing
		elseif slot0_1.live2dChar then
			slot0_1:AssistantEventEffect()
		else
			slot1 = slot2_0.filterAssistantEvents(slot2_0.PaintingTouchEvents, slot0_1.flagShip.skinId, slot0_1.flagShip:getCVIntimacy())

			slot0_1:AssistantEventEffect(slot1[math.ceil(math.random(#slot1))])
			slot0_1:paintClimax(slot0_0.TOUCH_HEIGHT, slot0_0.TOUCH_DURATION, slot0_0.TOUCH_LOOP)
		end

		if slot0_1.flagShip then
			slot0_1:emit(MainUIMediator.ON_TOUCHSHIP, slot0_1.flagShip.groupId)
		end
	end)
	onButton(slot0_1, slot0_1._liveBtn, function ()
		slot0_1:openSecondaryPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._technologyBtn, function ()
		slot0_1:emit(MainUIMediator.OPEN_TECHNOLOGY)
	end, SFX_PANEL)

	slot4_1 = function(slot0)
		setActive(slot0_1._wordBtnOpen, not slot0)
		setActive(slot0_1._wordBtnClose, slot0)
	end

	slot0_1.showWord = getProxy(SettingsProxy):ShouldShipMainSceneWord()

	onButton(slot0_1, slot0_1._wordBtn, function ()
		slot0_1.showWord = not slot0_1.showWord

		getProxy(SettingsProxy):SaveMainSceneWordFlag(slot0_1.showWord)
		pg.TipsMgr.GetInstance():ShowTips(slot0_1.showWord and i18n("game_openwords") or i18n("game_stopwords"))

		if not slot0_1.showWord and LeanTween.isTweening(slot0_1._chat.gameObject) then
			LeanTween.cancel(slot0_1._chat.gameObject)

			slot0_1._chat.localScale = Vector3(0, 0, 0)
			slot0_1._lastChatTween = nil
			slot0_1.chatFlag = nil

			slot0_1:startChatTimer()
		end

		slot4_1(slot0_1.showWord)
	end, SFX_PANEL)
	slot4_1(slot0_1.showWord)

	slot5 = GetOrAddComponent(slot0_1._paintingTF, "UILongPressTrigger").onLongPressed

	pg.DelegateInfo.Add(slot0_1, slot5)
	slot5:RemoveAllListeners()
	slot5:AddListener(function ()
		if slot0_1.live2dChar then
			return
		end

		slot0_1._paintingTF.localScale = Vector3.one
		slot0_1._settingBottom.anchoredPosition = Vector2(0, -105)
		slot0_1._settingRight.anchoredPosition = Vector2(865, 0)

		setActive(slot0_1._settingBottom, false)
		setActive(slot0_1._settingRight, false)
		slot0_1:emit(MainUIMediator.ON_SHIP_DETAIL, slot0_1.flagShip)
	end)
	slot0_1:paintMove(slot0_0.PAINT_DEFAULT_POS_X, "mainNormal", false, 0)

	slot0_1._settingBottom.anchoredPosition = Vector2(0, -105)
	slot0_1._settingRight.anchoredPosition = Vector2(865, 0)

	setActive(slot0_1._settingBottom, false)
	setActive(slot0_1._settingRight, false)

	slot6 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

	setActive(slot0_1.refluxBtn, slot6 and not slot6:isEnd())

	slot8 = TrainingCampScene.isTecActOn()

	setActive(slot0_1.traingCampBtn, TrainingCampScene.isNormalActOn() or slot8)
	TagTipHelper.MonthCardTagTip(slot0_1._montgcardTag)
	TagTipHelper.SkinTagTip(slot0_1._skinSellTag)
	TagTipHelper.FuDaiTagTip(slot0_1._mallSellTag)
	TagTipHelper.FreeGiftTag({
		slot0_1._freeGiftTag
	})
	TagTipHelper.FreeBuildTicketTip(slot0_1._freeBuildTag)
end

slot0_0.checkGreeGiftTag = function(slot0)
	TagTipHelper.FreeGiftTag({
		slot0._freeGiftTag
	})
end

slot0_0.openSnapShot = function(slot0)
	slot0:emit(MainUIMediator.OPEN_SNAPSHOT, {
		skinId = slot0.flagShip.skinId,
		live2d = slot0.Live2dChar ~= nil
	})
end

slot0_0.updateMonopolyBtn = function(slot0_1, slot1)
	local slot2
	slot2 = slot1 and not slot1:isEnd()

	setActive(slot0_1._monopolyBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._monopolyBtn, function ()
			slot0_1:emit(MainUIMediator.ON_MONOPOLY)
		end, SFX_PANEL)
	end
end

slot0_0.openSnapShot = function(slot0)
	slot0:emit(MainUIMediator.OPEN_SNAPSHOT, {
		skinId = slot0.flagShip.skinId,
		live2d = slot0.Live2dChar ~= nil
	})
end

slot0_0.updateMonopolyBtn = function(slot0_1, slot1)
	local slot2
	slot2 = slot1 and not slot1:isEnd()

	setActive(slot0_1._monopolyBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._monopolyBtn, function ()
			slot0_1:emit(MainUIMediator.ON_MONOPOLY)
		end, SFX_PANEL)
	end
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if slot0.secondaryPage and slot0.secondaryPage:isShowing() then
		slot0:closeSecondaryPanel()

		return
	end

	if slot0._currentState == slot0_0.STATE_ALL_HIDE then
		if getToggleState(slot0._setBtn) then
			triggerToggle(slot0._setBtn, false)
		else
			slot0:switchForm(slot0_0.STATE_MAIN)
		end
	else
		pg.SdkMgr.GetInstance():OnAndoridBackPress()
		pg.PushNotificationMgr.GetInstance():PushAll()
	end
end

slot0_0.ResetActivityBtns = function(slot0)
	local slot1, slot2, slot9, slot10
	slot1 = import("GameCfg.activity.MainUIEntranceData")

	assert(slot1, "Not Found MAINUI ENTRANCEDATA!!")

	slot2 = slot0._ActivityBtns:GetComponent(typeof(GridLayoutGroup))

	if slot1.LayoutProperty.CellSize then
		slot2.cellSize = slot1.LayoutProperty.CellSize
	end

	if slot1.LayoutProperty.Spacing then
		slot2.spacing = slot1.LayoutProperty.Spacing
	end

	if slot1.LayoutProperty.Padding then
		slot2.padding = slot2.padding.New(unpack(slot1.LayoutProperty.Padding))
	end

	slot3 = slot0._ActivityBtnTpl

	for slot7, slot8 in ipairs(slot1.CurrentEntrancesList) do
		slot9 = slot1[slot8]
		slot10 = tf(slot2):Find(slot9.ButtonName)

		if IsNil(slot10) then
			slot10 = cloneTplTo(slot3, slot2, slot9.ButtonName)

			slot10:SetSiblingIndex(slot7 - 1)
			slot0:RefreshBtn(slot10, slot9)

			if slot9.Tip then
				setImageSprite(slot10:Find("Tip"), LoadSprite("ui/mainui_atlas", slot9.Tip), true)
			else
				setActive(slot10:Find("Tip"), false)
			end

			if slot9.CtorButton then
				slot9.CtorButton(slot0, slot10)
			end
		elseif slot9.forceRefreshImage then
			slot0:RefreshBtn(slot10, slot9)
		end

		if slot1.LayoutProperty.CellScale then
			slot10.localScale = slot1.LayoutProperty.CellScale
		end

		if slot9.UpdateButton then
			slot9.UpdateButton(slot0, slot10)
		else
			setActive(slot10, false)
		end
	end
end

slot0_0.RefreshBtn = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:Find("Image")

	if slot3 == nil then
		slot3 = slot1
	end

	if type(slot2.Image) == "function" then
		slot4 = slot2.Image()

		if slot4 then
			setImageSprite(slot3, slot4, true)
		end
	else
		setImageSprite(slot3, LoadSprite("ui/mainui_atlas", slot2.Image), true)
	end
end

slot0_0.UpdateActivityBtn = function(slot0, slot1)
	local slot2, slot8, slot9
	slot2 = import("GameCfg.activity.MainUIEntranceData")

	assert(slot2, "Not Found MAINUI ENTRANCEDATA!!")

	for slot6, slot7 in ipairs(slot2.CurrentEntrancesList) do
		slot8 = slot2[slot7]

		if slot8 and slot8.ButtonName == slot1 then
			slot9 = slot0._ActivityBtns:Find(slot8.ButtonName)

			if not IsNil(slot9) then
				if slot8.UpdateButton then
					slot8.UpdateButton(slot0, slot9)
				else
					setActive(slot9, false)
				end

				if slot8.forceRefreshImage then
					slot0:RefreshBtn(slot9, slot8)
				end
			end

			break
		end
	end
end

slot0_0.HandleMiniGameBtns = function(slot0)
	local slot1, slot7
	slot1 = import("GameCfg.activity.MainUIEntranceData")

	assert(slot1, "Not Found MAINUI ENTRANCEDATA!!")

	for slot5, slot6 in ipairs(slot1.CurrentEntrancesList) do
		slot7 = slot1[slot6]

		if slot7 and slot7.Tag and slot7.Tag == "MiniGameHub" then
			slot0:UpdateActivityBtn(slot7.ButtonName)
		end
	end
end

slot0_0.updateAnniversaryBtn = function(slot0_1, slot1)
	local slot2
	slot2 = slot1 and not slot1:isEnd()

	setActive(slot0_1._anniversaryBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._anniversaryBtn, function ()
			slot0_1:emit(MainUIMediator.ON_ANNIVERSARY)
		end, SFX_PANEL)
	end
end

slot0_0.updateBlackWhitBtn = function(slot0_1, slot1)
	local slot2
	slot2 = slot1 and not slot1:isEnd()

	setActive(slot0_1._blackWhitBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._blackWhitBtn, function ()
			slot0_1:emit(MainUIMediator.ON_BLACKWHITE)
		end, SFX_PANEL)
	end
end

slot0_0.updateMemoryBookBtn = function(slot0_1, slot1)
	local slot2
	slot2 = slot1 and not slot1:isEnd() and not slot1:isShow()

	setActive(slot0_1._memoryBookBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._memoryBookBtn, function ()
			slot0_1:emit(MainUIMediator.ON_MEMORYBOOK)
		end, SFX_PANEL)
	end
end

slot0_0.updateLotteryBtn = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot1_1 and not slot1_1:isEnd()

	setActive(slot0_1._lotteryBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._lotteryBtn, function ()
			slot0_1:emit(MainUIMediator.ON_LOTTERY, slot1_1.id)
		end, SFX_PANEL)
	end
end

slot0_0.updateActivityPtBtn = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot1_1 and not slot1_1:isEnd()

	setActive(slot0_1._activityPtBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._activityPtBtn, function ()
			slot0_1:emit(MainUIMediator.ON_ACTIVITY_PT, slot1_1.id)
		end, SFX_PANEL)
	end

	setActive(slot0_1._activityPtBtn, false)
end

slot0_0.updateActivityWowsBtn = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot1_1 and not slot1_1:isEnd()

	setActive(slot0_1._activityTaskWowsBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1._activityTaskWowsBtn, function ()
			slot0_1:emit(MainUIMediator.ON_ACTIVITY_WOWS, slot1_1.id)
		end, SFX_PANEL)
	end
end

slot0_0.switchForm = function(slot0_1, slot1)
	if slot0_1._currentState ~= slot1 then
		slot0_1._currentState = slot1

		if slot1 == slot0_0.STATE_MAIN then
			slot0_1:ejectGimmick(slot0_1._bottomPanel, slot0_0.REVERT_VERTICAL)
			slot0_1:ejectGimmick(slot0_1._btmbg, slot0_0.REVERT_VERTICAL)
			slot0_1:ejectGimmick(slot0_1._leftPanel, slot0_0.REVERT_HERIZONTAL)
			slot0_1:ejectGimmick(slot0_1._rightPanel, slot0_0.REVERT_HERIZONTAL)
			slot0_1:ejectGimmick(slot0_1._rightTopPanel, slot0_0.REVERT_HERIZONTAL)
			slot0_1:ejectGimmick(slot0_1._playerResOb, slot0_0.REVERT_VERTICAL)
			slot0_1:ejectGimmick(slot0_1._commanderPanel, slot0_0.REVERT_HERIZONTAL_VERTICAL)
			slot0_1:ejectGimmick(slot0_1._commanderPanelbg, slot0_0.REVERT_HERIZONTAL_VERTICAL)
			slot0_1:concealGimmick(slot0_1._settingBottom, slot0_0.DIRECTION_DOWN)
			slot0_1:concealGimmick(slot0_1._settingRight, slot0_0.DIRECTION_RIGHT)

			slot0_1._paintingTF.localScale = Vector3(1, 1, 1)

			triggerToggle(slot0_1._moveBtn, false)
			slot0_1:paintMove(slot0_0.PAINT_DEFAULT_POS_X, "mainNormal", true, 0)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_1._paintingTimer:Pause()
			end, slot0_0.EJECT_DURATION + 0.3, nil)
		elseif slot1 == slot0_0.STATE_ALL_HIDE then
			slot0_1._paintingTimer:Resume()
			slot0_1:concealGimmick(slot0_1._bottomPanel, slot0_0.DIRECTION_DOWN)
			slot0_1:concealGimmick(slot0_1._btmbg, slot0_0.DIRECTION_DOWN)
			slot0_1:concealGimmick(slot0_1._rightPanel, slot0_0.DIRECTION_RIGHT)
			slot0_1:concealGimmick(slot0_1._leftPanel, slot0_0.DIRECTION_LEFT)
			slot0_1:concealGimmick(slot0_1._playerResOb, slot0_0.DIRECTION_UP)
			slot0_1:concealGimmick(slot0_1._rightTopPanel, slot0_0.DIRECTION_RIGHT)
			slot0_1:concealGimmick(slot0_1._commanderPanel, slot0_0.DIRECTION_UP_LEFT)
			slot0_1:concealGimmick(slot0_1._commanderPanelbg, slot0_0.DIRECTION_UP_LEFT)
			slot0_1:ejectGimmick(slot0_1._settingBottom, slot0_0.REVERT_VERTICAL)
			slot0_1:ejectGimmick(slot0_1._settingRight, slot0_0.REVERT_HERIZONTAL)
			slot0_1:paintMove(slot0_1._paintingOffset, "mainFullScreen", true, 0, 0)

			slot0_1.anchoredY = slot0_0.DEFAULT_HEIGHT
		end
	end
end

slot0_0.paintBreath = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	if slot0.live2dChar or slot0.paintMoving then
		return
	end

	slot1 = slot0_0.BREATH_HEIGHT
	slot2 = slot0_0.DEFAULT_HEIGHT
	slot3, slot4, slot5 = getProxy(SettingsProxy):getSkinPosSetting(slot0.flagShip.skinId)

	if slot4 and slot0._currentState == slot0_0.STATE_MAIN then
		slot2 = slot4
		slot1 = slot4 - 10
	end

	if slot0._currentState == slot0_0.STATE_ALL_HIDE then
		slot1 = slot0.anchoredY - 10
	end

	LeanTween.cancel(go(slot0._paintingTF))
	LeanTween.moveY(rtf(slot0._paintingTF), slot1, slot0_0.BREATH_DURATION):setLoopPingPong():setEase(LeanTweenType.easeInOutCubic):setFrom(slot2)
end

slot0_0.paintClimax = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8
	if slot0_1.spinePainting then
		return
	end

	if slot0_1.live2dChar or slot0_1.paintMoving then
		return
	end

	slot4, slot5, slot6 = getProxy(SettingsProxy):getSkinPosSetting(slot0_1.flagShip.skinId)
	slot7 = slot1

	if slot5 then
		slot7 = slot1 - slot0_0.DEFAULT_HEIGHT + slot5
	end

	if slot0_1._currentState == slot0_0.STATE_ALL_HIDE then
		slot7 = slot1 - slot0_0.DEFAULT_HEIGHT + slot0_1.anchoredY
	end

	slot3 = slot3 or math.random(3) - 1

	if slot3 ~= 0 then
		LeanTween.cancel(go(slot0_1._paintingTF))

		slot8 = LeanTween.moveY(rtf(slot0_1._paintingTF), slot7, slot2)
		slot8 = slot8:setLoopPingPong(slot3)

		slot8:setOnComplete(System.Action(function ()
			slot0_1:paintBreath()
		end))
	end
end

slot0_0.paintMove = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	local slot7, slot8, slot9, slot10, slot6_1
	LeanTween.cancel(go(slot0_1._paintingTF))
	LeanTween.moveY(rtf(slot0_1._paintingTF), 0, slot0_0.EJECT_DURATION)
	LeanTween.moveY(findTF(slot0_1._paintingTF, "live2d"), slot4 or 0, slot0_0.EJECT_DURATION)

	slot6_1 = GetOrAddComponent(findTF(slot0_1._paintingTF, "fitter"), "PaintingScaler")

	slot6_1:Snapshoot()

	slot6_1.FrameName = slot2

	if slot3 then
		slot7 = LeanTween.value(go(slot0_1._paintingTF), 0, 1, slot0_0.EJECT_DURATION):setOnUpdate(System.Action_float(function (slot0)
			slot6_1.Tween = slot0
		end)):setEase(LeanTweenType.easeInOutSine)
	end

	slot0_1._bg:GetComponent("Button").enabled = false
	slot0_1._paintingTF:GetComponent("Button").enabled = false
	slot0_1.paintMoving = true

	setActive(slot0_1._chat, false)
	LeanTween.moveX(rtf(slot0_1._chat), slot0_1._currentState == slot0_0.STATE_MAIN and slot1 + 140 or slot1, slot0_0.EJECT_DURATION):setOnComplete(System.Action(function ()
		setActive(slot0_1._chat, true)
	end))

	slot7, slot8, slot9 = getProxy(SettingsProxy):getSkinPosSetting(slot0_1.flagShip.skinId)
	slot10 = nil

	if slot9 and slot2 == "mainNormal" then
		slot10 = LeanTween.moveX(rtf(slot0_1._paintingTF), slot7, slot0_0.EJECT_DURATION)

		LeanTween.moveY(rtf(slot0_1._paintingTF), slot8, slot0_0.EJECT_DURATION):setEase(LeanTweenType.easeInOutExpo)
		LeanTween.scale(rtf(slot0_1._paintingTF), Vector3(slot9, slot9, 1), slot0_0.EJECT_DURATION):setEase(LeanTweenType.easeInOutExpo)
	else
		slot10 = LeanTween.moveX(rtf(slot0_1._paintingTF), slot1, slot0_0.EJECT_DURATION)

		LeanTween.moveY(rtf(slot0_1._paintingTF), slot0_0.DEFAULT_HEIGHT, slot0_0.EJECT_DURATION):setEase(LeanTweenType.easeInOutExpo)
		LeanTween.scale(rtf(slot0_1._paintingTF), Vector3(1, 1, 1), slot0_0.EJECT_DURATION):setEase(LeanTweenType.easeInOutExpo)
	end

	moveTweenL2D = LeanTween.moveX(findTF(slot0_1._paintingTF, "live2d"), slot5 or 170, slot0_0.EJECT_DURATION):setEase(LeanTweenType.easeInOutExpo)

	slot10:setEase(LeanTweenType.easeInOutExpo)
	slot10:setOnComplete(System.Action(function ()
		slot0_1.paintMoving = false

		slot0_1:paintBreath()

		slot0_1._bg:GetComponent("Button").enabled = true
		slot0_1._paintingTF:GetComponent("Button").enabled = true
	end))
end

slot0_0.getCvData = function(slot0, slot1)
	local slot2, slot3
	if slot1 == "" then
		return nil
	end

	slot2 = slot0.flagShip:getCVIntimacy()
	slot3 = string.split(slot1, "_")
	slot4, slot5, slot6, slot7, slot8, slot9 = nil

	if slot3[1] == "main" then
		slot4, slot6, slot5 = ShipWordHelper.GetWordAndCV(slot0.flagShip.skinId, slot3[1], tonumber(slot3[2]), nil, slot2)
		slot7 = ShipWordHelper.GetL2dCvCalibrate(slot0.flagShip.skinId, slot3[1], tonumber(slot3[2]))
		slot8 = ShipWordHelper.GetL2dSoundEffect(slot0.flagShip.skinId, slot3[1], tonumber(slot3[2]))
	else
		slot4, slot6, slot5 = ShipWordHelper.GetWordAndCV(slot0.flagShip.skinId, slot1, nil, nil, slot2)
		slot7 = ShipWordHelper.GetL2dCvCalibrate(slot0.flagShip.skinId, slot1)
		slot8 = ShipWordHelper.GetL2dSoundEffect(slot0.flagShip.skinId, slot1)
	end

	slot9 = slot7 == -1

	if slot0.l2dEventFlag then
		slot7 = 0
	end

	return slot4, slot6, slot5, slot7, slot8, slot9
end

slot0_0.displayShipWord = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot9, slot10, slot11, slot14, slot17, slot18, slot5_1, slot7_1, slot8_1, slot12_1, slot13_1
	if slot0_1.chatFlag then
		return
	end

	slot2 = slot0_1.flagShip:getCVIntimacy()
	slot3 = string.split(slot1_1, "_")
	slot4, slot5_1, slot6, slot7_1, slot8_1, slot9 = slot0_1:getCvData(slot1_1)

	if not slot6 or slot6 == nil or slot6 == "" or slot6 == "nil" then
		return
	end

	slot0_1.chatFlag = true

	if slot0_1.chatTimer then
		slot0_1.chatTimer:Stop()

		slot0_1.chatTimer = nil
	end

	if PLATFORM_CODE == PLATFORM_US then
		setTextEN(slot0_1._chatText, slot6)
	else
		setText(slot0_1._chatText, SwitchSpecialChar(slot6))
	end

	slot10 = slot0_1._chatText:GetComponent(typeof(Text))

	if CHAT_POP_STR_LEN < #slot10.text then
		slot10.alignment = TextAnchor.MiddleLeft
	else
		slot10.alignment = TextAnchor.MiddleCenter
	end

	slot11 = slot10.preferredHeight + 26

	if slot0_1.initChatBgH < slot11 then
		slot0_1._chatTextBg.sizeDelta = Vector2.New(slot0_1._chatTextBg.sizeDelta.x, slot11)
	else
		slot0_1._chatTextBg.sizeDelta = Vector2.New(slot0_1._chatTextBg.sizeDelta.x, slot0_1.initChatBgH)
	end

	slot12_1 = slot0_1.CHAT_SHOW_TIME

	if findTF(slot0_1._paintingTF, "fitter").childCount > 0 then
		ShipExpressionHelper.SetExpression(findTF(slot0_1._paintingTF, "fitter"):GetChild(0), slot0_1.flagShip:getPainting(), slot1_1, slot2, slot0_1.flagShip.skinId)
	end

	slot13_1 = function()
		local slot1, slot0_2
		slot0_2 = function()
			slot0_1._lastChatTween = nil
			slot0_1.chatFlag = nil

			slot0_1:startChatTimer()
		end

		if not slot0_1.showWord then
			slot0_2()

			return
		end

		slot1 = LeanTween.scale(rtf(slot0_1._chat.gameObject), Vector3.New(1, 1, 1), slot0_1.CHAT_ANIMATION_TIME)
		slot1 = slot1:setEase(LeanTweenType.easeOutBack)

		slot1:setOnComplete(System.Action(function ()
			slot0_1._lastChatTween = LeanTween.scale(rtf(slot0_1._chat.gameObject), Vector3.New(0, 0, 1), slot0_1.CHAT_ANIMATION_TIME):setEase(LeanTweenType.easeInBack):setDelay(slot0_1.CHAT_ANIMATION_TIME + slot12_1):setOnComplete(System.Action(slot0_2))
		end))
	end

	if slot0_1._delayL2dSeID then
		LeanTween.cancel(slot0_1._delayL2dSeID)

		slot0_1._delayL2dSeID = nil
	end

	if slot0_1.live2dChar and slot8_1 then
		slot0_1._delayL2dSeID = LeanTween.delayedCall(slot8_1[2], System.Action(function ()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot8_1[1])

			slot0_1._delayL2dSeID = nil
		end)).id
	end

	slot14 = pg.NewStoryMgr.GetInstance():IsRunning()

	if getProxy(ContextProxy):getContextByMediator(NewShipMediator) then
		-- Nothing
	elseif slot5_1 and not slot14 then
		local slot15_1
		slot15_1 = function()
			local slot0_2
			if slot0_1._currentVoice then
				slot0_1._currentVoice:Stop(true)
			end

			slot0_2 = function()
				local slot0
				slot0 = pg.CriMgr.GetInstance()

				slot0:PlaySoundEffect_V3(slot5_1, function (slot0)
					if slot0 then
						slot0_1._currentVoice = slot0.playback
						slot12_1 = slot0:GetLength() * 0.001
					end
				end)
				slot13_1()
			end

			if slot0_1._delayVoiceTweenID then
				LeanTween.cancel(slot0_1._delayVoiceTweenID)

				slot0_1._delayVoiceTweenID = nil
			end

			if slot0_1.live2dChar and slot7_1 and slot7_1 ~= 0 then
				slot0_1._delayVoiceTweenID = LeanTween.delayedCall(slot7_1, System.Action(function ()
					slot0_2()

					slot0_1._delayVoiceTweenID = nil
				end)).id
			else
				slot0_2()
			end
		end

		slot17 = pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(slot0_1.flagShip.skinId))
		slot18 = pg.CriMgr.GetInstance()

		slot18:LoadCueSheet(slot17, function (slot0)
			if slot0 then
				slot15_1()
			else
				slot13_1()
			end
		end)

		slot0_1.preCvCueSheetName = slot17
	elseif slot6 then
		slot13_1()
	else
		slot0_1.chatFlag = false
	end

	removeOnButton(slot0_1._chat)
	onButton(slot0_1, slot0_1._chat, function ()
		if slot1_1 == "mission_complete" or slot1_1 == "mission" then
			slot0_1:emit(MainUIMediator.OPEN_TASK)
		elseif slot1_1 == "collection" then
			slot0_1:emit(MainUIMediator.OPEN_EVENT)
		elseif slot1_1 == "event_complete" then
			slot0_1:emit(LevelMediator2.ON_OPEN_EVENT_SCENE)
		end
	end, SFX_MAIN)
end

slot0_0.stopCurVoice = function(slot0)
	if slot0._currentVoice then
		slot0._currentVoice:Stop(true)
	end

	if slot0.preCvCueSheetName then
		pg.CriMgr.GetInstance():UnloadCueSheet(slot0.preCvCueSheetName)

		slot0.preCvCueSheetName = nil
	end
end

slot0_0.startChatTimer = function(slot0_1)
	if slot0_1.chatFlag or slot0_1.exited then
		return
	end

	if slot0_1.chatTimer then
		slot0_1.chatTimer:Stop()

		slot0_1.chatTimer = nil
	end

	slot0_1.chatTimer = Timer.New(function ()
		local slot0
		slot0_1:paintClimax(slot0_0.CHAT_HEIGHT, slot0_0.CHAT_DURATION)

		slot0 = {}

		if getProxy(EventProxy):hasFinishState() and slot0_1.lastChatEvent ~= "event_complete" then
			table.insert(slot0, "event_complete")
		else
			if go(slot0_1._taskBtn:Find("tip")).activeSelf and slot0_1.lastChatEvent ~= "mission_complete" then
				table.insert(slot0, "mission_complete")
			end

			if getProxy(MailProxy):GetAttachmentCount() > 0 and slot0_1.lastChatEvent ~= "mail" then
				table.insert(slot0, "mail")
			end

			if #slot0 == 0 then
				slot0 = slot2_0.filterAssistantEvents(Clone(slot2_0.IdleEvents), slot0_1.flagShip.skinId, slot0_1.flagShip:getCVIntimacy())

				if getProxy(TaskProxy):getNotFinishCount() and getProxy(TaskProxy):getNotFinishCount() > 0 and slot0_1.lastChatEvent ~= "mission" then
					table.insert(slot0, "mission")
				end
			end
		end

		slot0_1.chatTimer:Stop()

		slot0_1.chatTimer = nil
		slot0_1.lastChatEvent = slot0[math.ceil(math.random(#slot0))]

		slot0_1:AssistantEventEffect(slot0_1.lastChatEvent)
	end, slot0_0.CHAT_INTERVAL, 1)

	slot0_1.chatTimer:Start()
end

slot0_0.initShipChat = function(slot0)
	if slot0.contextData.isFromLogin then
		slot0.contextData.isFromLogin = nil

		slot0:AssistantEventEffect("event_login")
	elseif getProxy(PlayerProxy):getFlag("battle") then
		getProxy(PlayerProxy):setFlag("battle", nil)
		slot0:AssistantEventEffect("home")
	else
		slot0:startChatTimer()
	end
end

slot0_0.ShowAssistInfo = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot13
	slot3 = findTF(slot0_1._paintingTF, "live2d")
	slot4 = findTF(slot0_1._paintingTF, "spinePainting")
	slot5 = findTF(slot0_1._paintingBgTf, "spinePainting")
	slot6 = getProxy(SettingsProxy)

	if slot0_1.live2dChar then
		slot0_1.live2dChar:Dispose()

		slot0_1.live2dChar = nil
	end

	if slot0_1.spinePainting then
		slot0_1.spinePainting:Dispose()

		slot0_1.spinePainting = nil
	end

	slot7, slot8, slot9 = getProxy(SettingsProxy):getSkinPosSetting(slot0_1.flagShip.skinId)

	if slot7 then
		slot0_1._paintingTF.anchoredPosition = Vector2(slot7, slot8)
		slot0_1._paintingTF.localScale = Vector3(slot9, slot9, 1)
		slot0_1._paintingBgTf.anchoredPosition = Vector2(slot7, slot8)
		slot0_1._paintingBgTf.localScale = Vector3(slot9, slot9, 1)
	else
		slot0_1._paintingTF.anchoredPosition = Vector2(slot0_0.PAINT_DEFAULT_POS_X, slot0_0.DEFAULT_HEIGHT)
		slot0_1._paintingTF.localScale = Vector3.one
		slot0_1._paintingBgTf.anchoredPosition = Vector2(slot0_0.PAINT_DEFAULT_POS_X, slot0_0.DEFAULT_HEIGHT)
		slot0_1._paintingBgTf.localScale = Vector3.one
	end

	slot11 = PathMgr.FileExists(PathMgr.getAssetBundle(HXSet.autoHxShiftPath("spinepainting/" .. slot1_1)))
	slot13 = PathMgr.FileExists(PathMgr.getAssetBundle(HXSet.autoHxShiftPath("live2d/" .. slot1_1)))

	if slot6:getCharacterSetting(slot2.id, SHIP_FLAG_SP) and slot11 then
		LeanTween.cancel(go(slot0_1._paintingTF))

		slot0_1.spinePainting = SpinePainting.New(SpinePainting.GenerateData({
			ship = slot2,
			position = Vector3(0, 0, 0),
			parent = slot4,
			effectParent = slot5
		}), function (slot0)
			if slot0_1.exited then
				slot0:Dispose()

				return
			end

			slot0_1:initShipChat()

			slot0_1.paintingLoading = false

			slot0_1:setChangeBtnInteractable()
		end)
	elseif slot6:getCharacterSetting(slot2.id, SHIP_FLAG_L2D) and slot13 then
		LeanTween.cancel(go(slot0_1._paintingTF))

		slot0_1.live2dChar = Live2D.New(Live2D.GenerateData({
			ship = slot2,
			scale = Vector3(52, 52, 52),
			position = Vector3(0, 0, 100),
			parent = slot3
		}), function (slot0)
			if slot0_1.exited then
				slot0:Dispose()

				return
			end

			slot0_1:initShipChat()

			slot0_1.paintingLoading = false

			slot0_1:setChangeBtnInteractable()
		end)
	else
		SetActive(slot3, false)
		setPaintingPrefabAsync(slot0_1._paintingTF, slot1_1, "mainNormal", function ()
			local slot0
			if slot0_1.exited then
				retPaintingPrefab(slot0_1._paintingTF, slot1_1)

				return
			end

			slot0 = findTF(findTF(slot0_1._paintingTF, "fitter"):GetChild(0), "Touch")

			if not slot0 then
				return
			end

			setActive(slot0, true)
			eachChild(slot0, function (slot0_3)
				onButton(slot0_1, slot0_3, function ()
					if slot0_1._currentState == slot0_0.STATE_ALL_HIDE and getToggleState(slot0_1._moveBtn) then
						slot0_1:switchForm(slot0_0.STATE_MAIN)
					else
						slot0_1:AssistantEventEffect(slot2_0.getPaintingTouchEvents(slot0_3.name))
						slot0_1:paintClimax(slot0_0.TOUCH_HEIGHT, slot0_0.TOUCH_DURATION, slot0_0.TOUCH_LOOP)
					end

					if slot0_1.flagShip then
						slot0_1:emit(MainUIMediator.ON_TOUCHSHIP, slot0_1.flagShip.groupId)
					end
				end)
			end)
			slot0_1:initShipChat()

			slot0_1.paintingLoading = false

			slot0_1:setChangeBtnInteractable()
		end)
		slot0_1:paintBreath()
	end
end

slot0_0.AssistantEventEffect = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot2_1
	if not slot1 and slot0_1.live2dChar and slot0_1.live2dChar.state == Live2D.STATE_INITED then
		if not Input.mousePosition then
			return
		end

		slot3 = slot0_1.live2dChar:GetTouchPart()

		if slot3 > 0 then
			slot4 = slot2_0.filterAssistantEvents(slot2_0.getAssistantTouchEvents(slot3), slot0_1.flagShip.skinId, 0)
			slot1 = slot4[math.ceil(math.random(#slot4))]
		else
			slot4 = slot2_0.filterAssistantEvents(slot2_0.IdleEvents, slot0_1.flagShip.skinId, 0)
			slot1 = slot4[math.floor(math.Random(0, #slot4)) + 1]
		end
	end

	if not slot1 then
		return
	end

	slot2_1 = slot2_0.assistantEvents[slot1]
	slot3, slot4, slot5, slot6, slot7, slot8 = slot0_1:getCvData(slot2_1.dialog)
	slot9 = false

	if slot0_1.live2dChar then
		if not slot8 then
			slot0_1.live2dChar:TriggerAction(slot2_1.action)
		else
			slot9 = true
			slot10 = slot0_1.live2dChar

			slot10:TriggerAction(slot2_1.action, nil, nil, function ()
				slot0_1:displayShipWord(slot2_1.dialog)
			end)
		end
	end

	if slot2_1.dialog ~= "" and not slot9 then
		slot0_1:displayShipWord(slot2_1.dialog)
	else
		slot0_1:startChatTimer()
	end
end

slot0_0.tweenBG = function(slot0, slot1)
	LeanTween.moveX(rtf(slot0._bg), slot1, slot0_0.EJECT_DURATION):setEase(LeanTweenType.easeInOutExpo)
end

slot0_0.ejectGimmick = function(slot0, slot1, slot2, slot3, slot4_1, slot5, slot6)
	local slot8, slot7_1
	LeanTween.cancel(slot1.gameObject)
	SetActive(slot1, true)

	slot7_1 = GetOrAddComponent(slot1, "CanvasGroup")

	if not slot0.leans then
		slot0.leans = {}
	end

	if slot2 then
		slot8 = slot0:generateGimmickLean(slot1, slot2, slot3)

		table.insert(slot0.leans, slot1)
		slot8:setOnComplete(System.Action(function ()
			slot7_1.blocksRaycasts = true

			if slot4_1 then
				slot4_1()
			end
		end)):setEase(LeanTweenType.easeInOutExpo):setDelay(slot5 or 0)
	end

	if slot6 then
		slot7_1.alpha = slot6[1]

		LeanTween.alphaCanvas(slot7_1, slot6[2], slot3):setFrom(slot6[1]):setDelay(slot5 or 0)
	end
end

slot0_0.concealGimmick = function(slot0, slot1_1, slot2, slot3)
	GetOrAddComponent(slot1_1, "CanvasGroup").blocksRaycasts = false

	slot0:generateGimmickLean(slot1_1, slot2, duration):setOnComplete(System.Action(function ()
		SetActive(slot1_1, false)
	end)):setEase(LeanTweenType.easeInOutExpo):setDelay(slot3 or 0)
end

slot0_0.generateGimmickLean = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot3 = slot3 or slot0_0.EJECT_DURATION
	slot4 = slot1:GetComponent("RectTransform").rect
	slot5 = nil

	if slot2 == slot0_0.DIRECTION_RIGHT then
		slot5 = LeanTween.moveX(rtf(slot1), slot4.width, slot3)
	elseif slot2 == slot0_0.DIRECTION_LEFT then
		slot5 = LeanTween.moveX(rtf(slot1), slot4.width * -1, slot3)
	elseif slot2 == slot0_0.DIRECTION_UP then
		slot5 = LeanTween.moveY(rtf(slot1), slot4.height, slot3)
	elseif slot2 == slot0_0.DIRECTION_DOWN then
		slot5 = LeanTween.moveY(rtf(slot1), slot4.height * -1, slot3)
	elseif slot2 == slot0_0.DIRECTION_DOWN_RIGHT then
		slot5 = LeanTween.moveY(rtf(slot1), Vector3(slot4.width, slot4.height * -1, 0), slot3)
	elseif slot2 == slot0_0.DIRECTION_UP_LEFT then
		slot5 = LeanTween.move(rtf(slot1), Vector3(slot4.width * -1, slot4.height, 0), slot3)
	elseif slot2 == slot0_0.REVERT_VERTICAL then
		slot5 = LeanTween.moveY(rtf(slot1), 0, slot3)
	elseif slot2 == slot0_0.REVERT_HERIZONTAL then
		slot5 = LeanTween.moveX(rtf(slot1), 0, slot3)
	elseif slot2 == slot0_0.REVERT_HERIZONTAL_VERTICAL then
		slot5 = LeanTween.move(rtf(slot1), Vector3(0, 0, 0), slot3)
	end

	return slot5
end

slot0_0.updatePlayerInfo = function(slot0, slot1)
	slot0._player = slot1

	slot0._resPanel:setResources(slot1)
	slot0:setProfileInfo(slot1, slot0.ships)
end

slot0_0.setProfileInfo = function(slot0, slot1, slot2)
	setText(slot0._nameLabel, slot1.name)
	setText(slot0._levelLabel, "LV." .. slot1.level)

	slot3 = getConfigFromLevel1(pg.user_level, slot1.level)

	if slot1.level == slot0._player:getMaxLevel() then
		slot0._expBar.value = 1
	else
		slot0._expBar.value = slot1.exp / slot3.exp_interval
	end

	if not getProxy(PlayerProxy):getFlag("battle") then
		slot0:loadChar(slot2[slot1.characters[getProxy(SettingsProxy):getCurrentSecretaryIndex()]]:getPainting())
	end
end

slot0_0.updateBuffList = function(slot0_1, slot1_1)
	local slot2
	slot2 = UIItemList.New(slot0_1._buffList, slot0_1._buffTpl)

	slot2:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			if slot3_2.IsVirtualIcon then
				slot0_1:RefreshBtn(slot2_2, slot3_2)

				if slot3_2.UpdateButton then
					slot3_2.UpdateButton(slot0_1, slot2_2)
				end
			else
				LoadImageSpriteAsync(slot3_2:getConfig("icon"), slot2_2)
				onButton(slot0_1, slot2_2, function ()
					local slot2, slot3, slot0_3
					if slot0_1._buffTextTimer then
						slot0_1._buffTextTimer:Stop()
					end

					if slot0_1._buffTimeCountDownTimer then
						slot0_1._buffTimeCountDownTimer:Stop()
					end

					setActive(slot0_1._buffText, true)

					slot0_3 = slot3_2:getConfig("desc")

					if slot3_2:getConfig("max_time") > 0 then
						slot2 = pg.TimeMgr:GetInstance():GetServerTime()
						slot3 = slot3_2.timestamp

						if slot3 then
							local slot4_3
							slot4_3 = slot3 - slot2

							setText(slot0_1._buffText:Find("Text"), string.gsub(slot0_3, "$" .. 1, pg.TimeMgr.GetInstance():DescCDTime(slot4_3)))

							slot0_1._buffTimeCountDownTimer = Timer.New(function ()
								if slot4_3 > 0 then
									slot4_3 = slot4_3 - 1

									setText(slot0_1._buffText:Find("Text"), string.gsub(slot0_3, "$" .. 1, pg.TimeMgr.GetInstance():DescCDTime(slot4_3)))
								else
									slot0_1._buffTimeCountDownTimer:Stop()
									setActive(slot0_1._buffText, false)
									setActive(slot2_2, false)
								end
							end, 1, -1)

							slot0_1._buffTimeCountDownTimer:Start()
						end
					else
						setText(slot0_1._buffText:Find("Text"), slot0_3)
					end

					slot0_1._buffTextTimer = Timer.New(function ()
						setActive(slot0_1._buffText, false)

						if slot0_1._buffTimeCountDownTimer ~= nil then
							slot0_1._buffTimeCountDownTimer:Stop()
						end
					end, slot0_0.BUFFTEXT_SHOW_TIME, 1)

					slot0_1._buffTextTimer:Start()
				end, SFX_PANEL)
			end
		end
	end)
	slot2:align(#slot1_1)
end

slot0_0.setChangeBtnInteractable = function(slot0)
	slot0._changeBtn:GetComponent(typeof(Button)).interactable = not slot0.paintingLoading and not slot0.bgLoading
end

slot0_0.updateFlagShip = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot7, slot9, slot4_1
	if not slot0_1.live2dChar and slot0_1.flagShip then
		retPaintingPrefab(slot0_1._paintingTF, slot0_1.flagShip:getPainting())
	end

	slot0_1.flagShip = slot1
	slot2 = slot1:getPainting()

	slot0_1:ShowAssistInfo(slot2, slot1)

	if not (getProxy(SettingsProxy):getCharacterSetting(slot1.id, SHIP_FLAG_L2D) and isHalfBodyLive2D(slot2)) then
		rtf(slot0_1._paintingTF).anchorMin = Vector2(0.5, 0.5)
		rtf(slot0_1._paintingTF).anchorMax = Vector2(0.5, 0.5)
		rtf(slot0_1._paintingTF).pivot = Vector2(0.5, 0.5)
	else
		rtf(slot0_1._paintingTF).anchorMin = Vector2(0.5, 0)
		rtf(slot0_1._paintingTF).anchorMax = Vector2(0.5, 0)
		rtf(slot0_1._paintingTF).pivot = Vector2(0.5, 0)
	end

	slot4_1 = nil
	slot5 = pg.ship_skin_template[slot0_1.flagShip.skinId].main_UI_FX

	if slot5 ~= "" then
		slot4_1 = slot5
	elseif slot1.propose then
		slot4_1 = "jiehuntexiao"
	end

	setActive(slot0_1.effectTF, slot4_1 ~= nil)

	if slot0_1._paintingFX then
		slot6 = slot0_1._paintingFX.name

		PoolMgr.GetInstance():ReturnPrefab("Effect/" .. slot6, slot6, slot0_1._paintingFX.obj)

		slot0_1._paintingFX = nil
	end

	if slot4_1 then
		slot6 = PoolMgr.GetInstance()

		slot6:GetPrefab("Effect/" .. slot4_1, slot4_1, true, function (slot0)
			local slot1
			if not slot0_1.exited then
				slot0_1._paintingFX = {
					name = slot4_1,
					obj = slot0
				}
				slot1 = slot0.transform

				slot1:SetParent(slot0_1.effectTF, true)

				slot1.localPosition = Vector3.zero
				slot1.localScale = Vector3.one
			else
				PoolMgr.GetInstance():ReturnPrefab("Effect/" .. slot4_1, slot4_1, slot0)
			end
		end)
	end

	if slot0_1.flagShip then
		local slot8_1
		slot6 = getProxy(SettingsProxy):getCharacterSetting(slot0_1.flagShip.id, SHIP_FLAG_BG)
		slot7 = slot0_1.flagShip:getShipBgPrint()
		slot8_1 = slot0_1._bg:Find("bg")

		if slot7 ~= slot0_1.flagShip:rarity2bgPrintForGet() and slot6 then
			slot9 = pg.DynamicBgMgr.GetInstance()

			slot9:LoadBg(slot0_1, slot7, slot0_1._bg, slot8_1, function (slot0)
				slot0_1.bgLoading = false

				slot0_1:setChangeBtnInteractable()

				rtf(slot0).localPosition = Vector3(0, 0, 200)
			end, function (slot0)
				slot0_1.bgLoading = false

				slot0_1:setChangeBtnInteractable()

				slot0_1.defaultBgSprite = getImageSprite(slot8_1)
			end)
		else
			pg.DynamicBgMgr.GetInstance():ClearBg(slot0_1:getUIName())
			setActive(slot8_1, true)
			slot0_1:setBG()
		end
	end
end

slot0_0.setFlagShip = function(slot0, slot1)
	slot0.tempFlagShip = slot1
end

slot0_0.notifyActivitySummary = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1._activitySummaryBtn = slot0_1:findTF("activityButton", slot0_1._ActivityBtns)

	setActive(slot0_1._activitySummaryBtn, true)

	slot3 = slot0_1._activitySummaryBtn:Find("Tip/Text")

	setActive(slot3.parent, slot1 > 0)

	if slot1 > 0 then
		setText(slot3, slot1)
	end

	onButton(slot0_1, slot0_1._activitySummaryBtn, function ()
		if slot2_1 then
			slot0_1:emit(MainUIMediator.OPEN_ACTIVITY_PANEL, slot2_1.id)
		else
			slot0_1:emit(MainUIMediator.OPEN_ACTIVITY_PANEL)
		end
	end, SFX_PANEL)
end

slot0_0.updateChat = function(slot0, slot1)
	local slot2, slot10, slot12, slot14
	if slot0.exited then
		return
	end

	if slot0.hideChatFlag and slot0.hideChatFlag == 1 then
		return
	end

	slot2 = slot0._chatList.childCount

	for slot6 = slot2, #slot1 - 1 do
		cloneTplTo(slot0._chatItem, slot0._chatList)
	end

	slot2 = slot0._chatList.childCount

	setActive(slot0._chatEmptySign, PLATFORM_CODE == PLATFORM_JP and slot2 <= 0)

	for slot6 = 0, slot2 - 1 do
		slot0._chatList:GetChild(slot6).gameObject:SetActive(slot6 < #slot1)
	end

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot0._chatList:GetChild(slot6 - 1)
		slot0:findTF("channel", slot8):GetComponent("Image").sprite = GetSpriteFromAtlas("channel", ChatConst.GetChannelSprite(slot7.type) .. "_1920", true)
		slot10 = slot0:findTF("text", slot8):GetComponent("RichText")

		if slot7.type == ChatConst.ChannelPublic then
			slot10.supportRichText = true

			ChatProxy.InjectPublic(slot10, slot7, true)
		elseif slot7:IsWorldBossNotify() then
			slot10.supportRichText = true
			slot10.text = i18n("ad_4", slot7.args.supportType, slot7.args.playerName, slot7.args.bossName, slot7.args.level)
		else
			slot10.supportRichText = slot7.emojiId ~= nil
			slot11 = false
			slot12 = slot7.player.name .. ": " .. slot7.content
			slot13 = false
			slot14 = string.gmatch(slot12, ChatConst.EmojiIconCodeMatch)

			for slot18 in slot14, nil, nil do
				if table.contains(pg.emoji_small_template.all, tonumber(slot18)) then
					slot13 = true

					slot10:AddSprite(slot18, LoadSprite("emoji/" .. pg.emoji_small_template[tonumber(slot18)].pic .. "_small", nil))
				end
			end

			if not slot7.emojiId then
				slot12 = (not slot13 or shortenString(slot12, 20)) and shortenString(slot12, 24)
			end

			slot10.text = string.gsub(slot12, ChatConst.EmojiIconCodeMatch, function (slot0)
				if table.contains(pg.emoji_small_template.all, tonumber(slot0)) then
					return string.format("<icon name=%s w=0.7 h=0.7/>", slot0)
				end
			end)
		end
	end
end

slot0_0.clearChat = function(slot0, slot1)
	childCount = slot0._chatList.childCount

	for slot5 = 0, childCount - 1 do
		slot0._chatList:GetChild(slot5).gameObject:SetActive(false)
	end
end

slot0_0.updateBanner = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot12, slot13
	slot2 = slot0_1:findTF("eventPanel/mask/event", slot0_1._rightPanel):GetComponent("HScrollSnap")

	slot2:Init()

	slot3 = slot0_1:findTF("content", slot2)
	slot4 = slot0_1:findTF("item", slot2)
	slot5 = slot0_1:findTF("eventPanel/dots", slot0_1._rightPanel)
	slot6 = slot0_1:findTF("eventPanel/dot", slot0_1._rightPanel)

	setActive(slot4, false)
	setActive(slot6, false)

	for slot10 = 0, #slot1 - 1 do
		local slot11_1
		cloneTplTo(slot6, slot5)

		slot11_1 = slot1[slot10 + 1]
		slot12 = Instantiate(slot4)

		LoadImageSpriteAsync("activitybanner/" .. slot11_1.pic, slot12)
		slot2:AddChild(slot12)
		onButton(slot0_1, slot12, function ()
			if slot11_1.type == GAMEUI_BANNER_1 then
				Application.OpenURL(slot11_1.param)
			elseif slot11_1.type == GAMEUI_BANNER_2 then
				slot0_1:emit(MainUIMediator.GO_SCENE, slot11_1.param)
			elseif slot11_1.type == GAMEUI_BANNER_3 then
				slot0_1:emit(MainUIMediator.OPEN_ACTIVITY_PANEL, tonumber(slot11_1.param))
			elseif slot11_1.type == GAMEUI_BANNER_4 then
				slot0_1:emit(MainUIMediator.OPEN_SHOP_LAYER, slot11_1.param)
			elseif slot11_1.type == GAMEUI_BANNER_5 then
				slot0_1:emit(MainUIMediator.OPEN_SCROLL, tonumber(slot11_1.param))
			elseif slot11_1.type == GAMEUI_BANNER_6 then
				slot0_1:emit(MainUIMediator.OPEN_TECHNOLOGY)
			elseif slot11_1.type == GAMEUI_BANNER_7 then
				slot0_1:emit(MainUIMediator.GO_MINI_GAME, slot11_1.param[1])
			elseif slot11_1.type == GAMEUI_BANNER_8 then
				slot0_1:emit(MainUIMediator.OPEN_GUILD)
			end
		end, SFX_MAIN)

		slot13 = findTF(slot12, "red")

		setActive(slot13, false)

		if slot11_1.type == 3 and tonumber(slot11_1.param) == nil then
			setActive(slot13, getProxy(ActivityProxy):readyToAchieveByType(ActivityConst.ACTIVITY_TYPE_LEVELAWARD))
		end

		slot12:SetActive(true)
	end

	slot2.autoSnap = 5
	slot0_1.bannerSnap = slot2
	slot0_1.bannerContent = slot3
	slot0_1.bannerDots = slot5
end

slot0_0.activeEffect = function(slot0, slot1)
	setActive(slot0._paintingTF, slot1)
	setActive(slot0._linkBtns, slot1)
end

slot0_0.resetCommissionBtn = function(slot0)
	LeanTween.moveX(slot0._commissionBtn, 0, 0.2)
end

slot0_0.updateExSkinBtn = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.exSkinBtn, #slot1_1 > 0)

	if #slot1_1 > 0 then
		onButton(slot0_1, slot0_1.exSkinBtn, function ()
			slot0_1:showExSkinWindow(slot1_1)
		end, SFX_PANEL)
	end

	slot2 = slot0_1._buffList.localPosition
	slot0_1._buffList.localPosition = Vector3(#slot1_1 > 0 and 390 or 285, slot2.y, slot2.z)
	slot0_1._buffText.localPosition = Vector3(#slot1_1 > 0 and 339 or 234, -90, slot0_1._buffList.localPosition.z)
end

slot0_0.showExSkinWindow = function(slot0, slot1)
	slot0.skinExperienceDiplayPage:ExecuteAction("Show", slot1)
end

slot0_0.showOverDueExSkins = function(slot0, slot1)
	slot0.skinExpireDisplayPage:ExecuteAction("Show", slot1)
end

slot0_0.resumePaitingState = function(slot0)
	GetOrAddComponent(slot0._tf, typeof(CanvasGroup)).blocksRaycasts = true
	GetOrAddComponent(slot0._paintingTF, typeof(CanvasGroup)).alpha = 1
end

slot0_0.willExit = function(slot0)
	if slot0._paintingTimer then
		slot0._paintingTimer:Stop()

		slot0._paintingTimer = nil
	end

	if slot0.redDotHelper then
		slot0.redDotHelper:Dispose()

		slot0.redDotHelper = nil
	end

	slot0:disablePartialBlur()

	if slot0.leans then
		for slot4, slot5 in ipairs(slot0.leans) do
			LeanTween.cancel(go(slot5))
		end

		slot0.leans = {}
	end

	LeanTween.cancel(go(slot0._paintingTF))
	slot0:resumePaitingState()
	LeanTween.cancel(slot0._chat.gameObject)

	if slot0._delayVoiceTweenID then
		LeanTween.cancel(slot0._delayVoiceTweenID)

		slot0._delayVoiceTweenID = nil
	end

	if slot0._delayL2dSeID then
		LeanTween.cancel(slot0._delayL2dSeID)

		slot0._delayL2dSeID = nil
	end

	if slot0._paintingFX then
		slot1 = slot0._paintingFX.name

		PoolMgr.GetInstance():ReturnPrefab("Effect/" .. slot1, slot1, slot0._paintingFX.obj)

		slot0._paintingFX = nil
	end

	if slot0.chatTimer then
		slot0.chatTimer:Stop()

		slot0.chatTimer = nil
	end

	pg.TimeMgr.GetInstance():RemoveTimer(slot0._timeSchedule)

	slot0._timeSchedule = nil

	if slot0._resPanel then
		slot0._resPanel:exit()

		slot0._resPanel = nil
	end

	if slot0.flagShip then
		retPaintingPrefab(slot0._paintingTF, slot0.flagShip:getPainting())
	end

	if slot0.live2dChar then
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end

	if slot0.spinePainting then
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end

	for slot4 = slot0.bannerContent.childCount - 1, 0, -1 do
		clearImageSprite(slot0.bannerContent:GetChild(slot4))
		Destroy(slot0.bannerSnap:RemoveChild(slot4))
	end

	removeAllChildren(slot0.bannerDots)

	if slot0._currentVoice then
		slot0._currentVoice:Stop(true)
	end

	slot0._currentVoice = nil

	slot0:stopCurVoice()
	setActive(slot0._bg:Find("bg"), true)

	if slot0.defaultBgSprite then
		setImageSprite(slot0._bg:Find("bg"), slot0.defaultBgSprite)

		slot0.defaultBgSprite = nil
	end

	if slot0._buffTextTimer then
		slot0._buffTextTimer:Stop()

		slot0._buffTextTimer = nil
	end

	if slot0._buffTimeCountDownTimer then
		slot0._buffTimeCountDownTimer:Stop()

		slot0._buffTimeCountDownTimer = nil
	end

	slot0:recycleSpineChar()
	slot0.skinExpireDisplayPage:Destroy()

	slot0.skinExpireDisplayPage = nil

	slot0.attireExpireDisplayPage:Destroy()

	slot0.attireExpireDisplayPage = nil

	slot0.skinExperienceDiplayPage:Destroy()

	slot0.skinExperienceDiplayPage = nil

	slot0.secondaryPage:Destroy()

	slot0.secondaryPage = nil
end

slot0_0.sethideChatBtn = function(slot0)
	local slot1
	slot1 = slot0.hideChatFlag and slot0.hideChatFlag == 1

	setActive(slot0._chatActBtn, slot1)
	setActive(slot0._chatActBtnDisable, not slot1)

	if slot1 then
		slot0:clearChat()
	end

	slot0._chatBg:GetComponent(typeof(Button)).enabled = not slot1
	slot0._chatBtn:GetComponent(typeof(Button)).enabled = not slot1
end

slot0_0.showOverDueAttire = function(slot0, slot1)
	slot0.attireExpireDisplayPage:ExecuteAction("Show", slot1)
end

slot0_0.loadChar = function(slot0_1, slot1_1)
	local slot2
	if not slot0_1.shipPrefab then
		slot0_1.shipPrefab = slot1_1
		slot2 = pg.UIMgr.GetInstance()

		slot2:LoadingOn()

		slot2 = PoolMgr.GetInstance()

		slot2:GetSpineChar(slot1_1, true, function (slot0)
			local slot1
			pg.UIMgr.GetInstance():LoadingOff()

			slot0_1.shipModel = slot0
			tf(slot0).localScale = Vector3(0.75, 0.75, 1)
			slot1 = slot3_0[slot1_1]
			tf(slot0).localPosition = Vector3(slot1 and slot1.mainui_shift[1] or 0, -130 + (slot1 and slot1.mainui_shift[2] or 0), 0)

			setParent(slot0, slot0_1._icon)
			slot0:GetComponent("SpineAnimUI"):SetAction("normal", 0)
		end)
	end
end

slot0_0.recycleSpineChar = function(slot0)
	if slot0.shipPrefab and slot0.shipModel then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.shipPrefab, slot0.shipModel)

		slot0.shipPrefab = nil
		slot0.shipModel = nil
	end
end

slot0_0.checkRefundInfo = function(slot0_1, slot1_1)
	local slot3, slot5
	if getProxy(PlayerProxy):getRefundInfo() then
		local slot4_1
		slot3 = getProxy(ServerProxy)
		slot4_1 = true
		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			modal = true,
			hideClose = true,
			content = i18n("Supplement_pay1"),
			onYes = function ()
				if slot4_1 then
					slot0_1:emit(MainUIMediator.GO_SCENE, {
						SCENE.BACK_CHARGE
					})
				else
					Application.Quit()
				end

				slot1_1()
			end,
			onNo = function ()
				slot0_1:emit(MainUIMediator.LOG_OUT)
			end,
			yesText = i18n("Supplement_pay4"),
			noText = i18n("word_back")
		})
	end
end

return slot0_0
