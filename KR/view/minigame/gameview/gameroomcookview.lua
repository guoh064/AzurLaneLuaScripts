local slot1, slot3, slot6, slot0_0, slot2_0, slot4_0, slot5_0, slot7_0, slot8_0
slot0_0 = class("GameRoomCookView", import("..BaseMiniGameView"))
slot1 = "bar-soft"
slot2_0 = "event:/ui/ddldaoshu2"
slot3 = "event:/ui/break_out_full"
slot4_0 = 60
slot5_0 = "cookgameui_atlas"
slot6 = 0.1
slot7_0 = 8
slot8_0 = {
	speed_num = 3,
	char_path = "ui/minigameui/",
	extend_time = 10,
	time_up = 0.5,
	cake_num = 5,
	path = "ui/minigameui/" .. slot5_0
}
slot0_0.CLICK_JUDGE_EVENT = "click judge event"
slot0_0.AC_CAKE_EVENT = "ac cake event"
slot0_0.SERVE_EVENT = "serve event"
slot0_0.EXTEND_EVENT = "extend event"

slot0_0.getUIName = function(slot0)
	return "GameRoomCookUI"
end

slot0_0.preload = function(slot0, slot1)
	AssetBundleHelper.StoreAssetBundle(slot8_0.path, false, true)

	slot0.cookGameUIAtlasStored = true

	slot1()
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:initController()
	slot0:updateMenuUI()
	slot0:openMenuUI()
end

slot0_0.initEvent = function(slot0_1)
	if not slot0_1.uiCam then
		slot0_1.uiCam = GameObject.Find("UICamera"):GetComponent("Camera")
	end

	slot0_1:bind(CookGameView.CLICK_JUDGE_EVENT, function (slot0, slot1, slot2)
		if slot0_1.charController then
			slot0_1.charController:setJudgeAction(slot1, nil, slot2)
		end
	end)
	slot0_1:bind(CookGameView.AC_CAKE_EVENT, function (slot0, slot1, slot2)
		if slot0_1.charController then
			slot0_1.charController:createAcCake(slot1, slot2)
		end
	end)
	slot0_1:bind(CookGameView.SERVE_EVENT, function (slot0, slot1, slot2)
		local slot3, slot4, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot5_2, slot8_2
		slot3 = slot1.serveData.battleData.id
		slot4 = slot1.right
		slot5_2 = slot1.pos
		slot6 = slot1.rate
		slot7 = slot1.weight
		slot8_2 = slot4 and 1 or -1
		slot9 = slot4 and 1 or 0
		slot10 = slot1.serveData.parameter.right_index
		slot11 = nil
		slot11 = slot3 ~= slot8_0.playerChar and slot3 ~= slot8_0.partnerChar and slot3 ~= slot8_0.partnerPet
		slot12 = slot1.serveData.battleData.weight or 0

		if slot4 and slot1.serveData.battleData.cake_allow then
			slot9 = 3
		end

		if slot4 and slot1.serveData.battleData.score_added then
			slot8_2 = slot8_2 + slot1.serveData.parameter.series_right_index - 1
		end

		if slot1.serveData.battleData.random_score then
			slot8_2 = slot8_2 * math.random(1, CookGameConst.random_score)
		end

		slot8_2 = slot8_2 * slot6

		slot0_1:addScore(slot8_2, slot11)
		slot0_1:showScore(slot8_2, slot5_2, slot9)

		if slot1.serveData.battleData.double_score == 8 then
			if slot4 and slot10 and slot10 % 2 == 0 then
				slot13 = slot0_1

				slot13:addScore(slot8_2, slot11)
				LeanTween.delayedCall(go(slot0_1._tf), 0.5, System.Action(function ()
					slot0_1:showScore(slot8_2, slot5_2, 2)
				end))
			end
		elseif slot1.serveData.battleData.half_double and slot4 and math.random() > 0.5 then
			slot13 = slot0_1

			slot13:addScore(slot8_2, slot11)
			LeanTween.delayedCall(go(slot0_1._tf), 0.5, System.Action(function ()
				slot0_1:showScore(slot8_2, slot5_2, 2)
			end))
		end
	end)
	slot0_1:bind(CookGameView.EXTEND_EVENT, function (slot0, slot1, slot2)
		if slot0_1.judgesController then
			slot0_1.judgesController:extend()
		end

		slot0_1.waitingExtendTime = false
		slot0_1.extendTime = slot8_0.extend_time
		slot0_1.gameTime = 0
	end)
end

slot0_0.showScore = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot4_1
	if slot1 == 0 then
		return
	end

	slot4_1 = nil

	if #slot0_1.showScoresPool > 0 then
		slot4_1 = table.remove(slot0_1.showScoresPool, 1)
	else
		slot4_1 = tf(Instantiate(slot0_1.showScoreTpl))

		setParent(slot4_1, slot0_1.sceneFrontContainer)

		slot5 = GetComponent(findTF(slot4_1, "anim"), typeof(DftAniEvent))

		slot5:SetEndEvent(function ()
			for slot3 = #slot0_1.showScores, 1, -1 do
				if slot4_1 == slot0_1.showScores[slot3] then
					setActive(slot4_1, false)
					table.insert(slot0_1.showScoresPool, table.remove(slot0_1.showScores, slot3))
				end
			end
		end)
	end

	slot4_1.anchoredPosition = slot0_1.sceneFrontContainer:InverseTransformPoint(slot2)

	setText(findTF(slot4_1, "anim/text_sub"), "" .. tostring(slot1))
	setText(findTF(slot4_1, "anim/text_add"), "+" .. tostring(slot1))

	if slot1 > 0 then
		setActive(findTF(slot4_1, "anim/text_sub"), false)
		setActive(findTF(slot4_1, "anim/text_add"), true)
	else
		setActive(findTF(slot4_1, "anim/text_sub"), true)
		setActive(findTF(slot4_1, "anim/text_add"), false)
	end

	setActive(slot4_1, false)
	setActive(slot4_1, true)
	table.insert(slot0_1.showScores, slot4_1)
end

slot0_0.onEventHandle = function(slot0, slot1)
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot1 = Application.targetFrameRate or 60

	if slot1 > 60 then
		slot1 = 60
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / slot1, -1)
	slot0_1.showScores = {}
	slot0_1.showScoresPool = {}
	slot0_1.dropData = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop_ids
	slot8_0.playerChar = nil
	slot8_0.partnerChar = nil
	slot8_0.partnerPet = nil
	slot8_0.enemy1Char = nil
	slot8_0.enemy2Char = nil
	slot8_0.enemyPet = nil
	slot0_1.selectPlayer = true
	slot0_1.selectPartner = false
end

slot0_0.initUI = function(slot0_1)
	local slot2, slot3, slot5, slot6, slot9, slot12, slot14, slot4_1
	slot0_1.backSceneTf = findTF(slot0_1._tf, "scene_background")
	slot0_1.sceneContainer = findTF(slot0_1._tf, "sceneMask/sceneContainer")
	slot0_1.sceneFrontContainer = findTF(slot0_1._tf, "sceneMask/sceneContainer/scene_front")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.bg = findTF(slot0_1._tf, "bg")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1:onGameOver()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)
	setActive(slot0_1.leaveUI, false)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end, SFX_CANCEL)
	setActive(slot0_1.settlementUI, false)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.battleScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "adButton/btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1:getGameRoomData().game_help
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:openCoinLayer(false)
		slot0_1:openSelectUI()
	end, SFX_CANCEL)

	slot2 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}

	for slot6 = 1, 7 do
		local slot7_1, slot10_1
		slot7_1 = tf(instantiate(slot2))
		slot7_1.name = "battleItem_" .. slot6

		setParent(slot7_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))
		GetSpriteFromAtlasAsync("ui/minigameui/" .. slot5_0, "battleDesc" .. slot6, function (slot0)
			if slot0 then
				setImageSprite(findTF(slot7_1, "state_open/desc"), slot0, true)
				setImageSprite(findTF(slot7_1, "state_clear/desc"), slot0, true)
				setImageSprite(findTF(slot7_1, "state_current/desc"), slot0, true)
				setImageSprite(findTF(slot7_1, "state_closed/desc"), slot0, true)
			end
		end)

		slot9 = findTF(slot7_1, "icon")
		slot10_1 = {
			type = slot0_1.dropData[slot6][1],
			id = slot0_1.dropData[slot6][2],
			amount = slot0_1.dropData[slot6][3]
		}

		updateDrop(slot9, slot10_1)
		onButton(slot0_1, slot9, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot10_1)
		end, SFX_PANEL)
		table.insert(slot0_1.dropItems, slot9)
		setActive(slot7_1, true)
		table.insert(slot0_1.battleItems, slot7_1)
	end

	slot0_1.selectUI = findTF(slot0_1._tf, "pop/selectUI")
	slot0_1.selectCharTpl = findTF(slot0_1.selectUI, "ad/charTpl")

	setActive(slot0_1.selectCharTpl, false)

	slot0_1.selectCharsContainer = findTF(slot0_1.selectUI, "ad/chars/Viewport/Content")
	slot0_1.selectCharId = nil
	slot0_1.selectChars = {}
	slot3 = #CookGameConst.char_ids
	slot4_1 = findTF(slot0_1.selectUI, "ad/charDetail")
	slot0_1.detailDescPositons = {}

	for slot8 = 1, slot3 do
		local slot10_1_1, slot11_1
		slot10_1_1 = slot0_1:getCharDataById(CookGameConst.char_ids[slot8])
		slot11_1 = tf(instantiate(slot0_1.selectCharTpl))

		setParent(slot11_1, slot0_1.selectCharsContainer)

		if slot10_1_1 then
			local slot13_1, slot16_1
			slot12 = slot10_1_1.icon
			slot13_1 = slot10_1_1.pos
			slot14 = pg.gametip[slot10_1_1.desc].tip

			setScrollText(findTF(slot11_1, "name/text"), pg.ship_data_statistics[slot10_1_1.ship_id].name)
			setActive(findTF(slot11_1, "desc"), false)
			setActive(findTF(slot11_1, "desc_en"), false)

			if PLATFORM_CODE == PLATFORM_US then
				setActive(findTF(slot11_1, "desc_en"), true)
				setText(findTF(slot11_1, "desc_en"), slot14)
			else
				setActive(findTF(slot11_1, "desc"), true)
				setText(findTF(slot11_1, "desc"), slot14)
			end

			slot16_1 = findTF(slot11_1, "detailDesc")

			setActive(slot16_1, false)

			if slot10_1_1.detail_name then
				slot0_1.detailDescPositons[slot10_1_1.detail_name] = slot16_1.anchoredPosition

				setText(findTF(slot16_1, "name"), i18n(slot10_1_1.detail_name))
				setText(findTF(slot16_1, "desc"), i18n(slot10_1_1.detail_desc))
				setActive(findTF(slot11_1, "clickDesc"), true)
				onButton(slot0_1, findTF(slot11_1, "clickDesc"), function ()
					local slot0, slot1
					slot0 = isActive(slot16_1)
					slot1 = nil

					if not slot0 then
						slot1 = slot4_1:InverseTransformPoint(slot16_1.position)

						setParent(slot16_1, slot4_1)

						slot0_1.detailDescTf = slot16_1
						slot0_1.detailDescContent = slot11_1
						slot0_1.detailDescName = slot10_1_1.detail_name
					else
						slot1 = slot0_1.detailDescPositons[slot10_1_1.detail_name]

						setParent(slot16_1, slot11_1)

						slot0_1.detailDescTf = nil
						slot0_1.detailDescContent = nil
						slot0_1.detailDescName = nil
					end

					slot16_1.anchoredPosition = slot1

					setActive(slot16_1, not slot0)
				end)
			end

			GetSpriteFromAtlasAsync("ui/minigameui/" .. slot5_0, slot12, function (slot0)
				local slot1
				slot1 = findTF(slot11_1, "icon/img")

				setActive(slot1, true)

				slot1.anchoredPosition = slot13_1

				setImageSprite(slot1, slot0, true)
			end)
			setActive(findTF(slot11_1, "selected"), false)
			onButton(slot0_1, findTF(slot11_1, "click"), function ()
				slot0_1:selectChar(slot10_1_1.id)
			end, SFX_PANEL)
		else
			GetComponent(slot11_1, typeof(CanvasGroup)).alpha = 0
		end

		setActive(slot11_1, true)
		table.insert(slot0_1.selectChars, {
			data = slot10_1_1,
			tf = slot11_1
		})
	end

	slot0_1.playerTf = findTF(slot0_1.selectUI, "ad/player")
	slot0_1.partnerTf = findTF(slot0_1.selectUI, "ad/partner")
	slot0_1.selectClickTf = findTF(slot0_1.selectUI, "ad/click")

	setActive(slot0_1.selectClickTf, false)
	onButton(slot0_1, findTF(slot0_1.selectUI, "ad/btnStart"), function ()
		if slot8_0.playerChar and slot8_0.partnerChar then
			slot0_1:randomAIShip()
			setActive(slot0_1.selectUI, false)
			slot0_1:readyStart()
		end
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.selectUI, "ad/player"), function ()
		slot0_1.selectPlayer = true
		slot0_1.selectPartner = false

		slot0_1:updateSelectUI()
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.selectUI, "ad/partner"), function ()
		slot0_1.selectPlayer = false
		slot0_1.selectPartner = true

		slot0_1:updateSelectUI()
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.selectUI, "ad/back"), function ()
		setActive(slot0_1.selectUI, false)
		slot0_1:openMenuUI()
	end, SFX_PANEL)

	slot0_1.pageMax = math.ceil(slot3 / slot7_0) - 1
	slot0_1.curPageIndex = 0
	slot0_1.scrollNum = 1 / slot0_1.pageMax
	slot0_1.scrollRect = GetComponent(findTF(slot0_1.selectUI, "ad/chars"), typeof(ScrollRect))
	slot0_1.scrollRect.normalizedPosition = Vector2(0, 0)
	slot5 = slot0_1.scrollRect.onValueChanged

	slot5:Invoke(Vector2(0, 0))

	slot0_1.scrollRect.normalizedPosition = Vector2(0, 0)
	slot5 = slot0_1.scrollRect.onValueChanged

	slot5:Invoke(Vector2(0, 0))

	slot5 = GetOrAddComponent(findTF(slot0_1.selectUI, "ad/chars"), typeof(EventTriggerListener))

	slot5:AddPointDownFunc(function (slot0, slot1)
	end)

	slot6 = slot0_1.scrollRect.onValueChanged

	slot6:AddListener(function (slot0, slot1, slot2)
		if slot0_1.detailDescTf then
			setActive(slot0_1.detailDescTf, false)
			setParent(slot0_1.detailDescTf, slot0_1.detailDescContent)

			slot0_1.detailDescTf.anchoredPosition = slot0_1.detailDescPositons[slot0_1.detailDescName]
			slot0_1.detailDescTf = nil
			slot0_1.detailDescContent = nil
			slot0_1.detailDescName = nil
		end
	end)
	onButton(slot0_1, findTF(slot0_1.selectUI, "ad/next"), function ()
		slot0_1.curPageIndex = slot0_1.curPageIndex + slot0_1.scrollNum

		if slot0_1.curPageIndex > 1 then
			slot0_1.curPageIndex = 1
		end

		slot0_1.scrollRect.normalizedPosition = Vector2(slot0_1.curPageIndex, 0)

		slot0_1.scrollRect.onValueChanged:Invoke(Vector2(slot0_1.curPageIndex, 0))
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.selectUI, "ad/pre"), function ()
		slot0_1.curPageIndex = slot0_1.curPageIndex - slot0_1.scrollNum

		if slot0_1.curPageIndex < 0 then
			slot0_1.curPageIndex = 0
		end

		slot0_1.scrollRect.normalizedPosition = Vector2(slot0_1.curPageIndex, 0)

		slot0_1.scrollRect.onValueChanged:Invoke(Vector2(slot0_1.curPageIndex, 0))
	end, SFX_PANEL)
	setActive(slot0_1.selectUI, false)

	if not slot0_1.handle and IsUnityEditor then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end

	GetComponent(findTF(slot0_1.selectUI, "ad/playerDesc"), typeof(Image)):SetNativeSize()
	GetComponent(findTF(slot0_1.selectUI, "ad/partnerDesc"), typeof(Image)):SetNativeSize()
	GetComponent(findTF(slot0_1.pauseUI, "ad/desc"), typeof(Image)):SetNativeSize()
	GetComponent(findTF(slot0_1.leaveUI, "ad/desc"), typeof(Image)):SetNativeSize()
end

slot0_0.initGameUI = function(slot0_1)
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")
	slot0_1.showScoreTpl = findTF(slot0_1.sceneFrontContainer, "score")

	setActive(slot0_1.showScoreTpl, false)
	onButton(slot0_1, findTF(slot0_1.gameUI, "topRight/btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
	end)

	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "top/time/s")
	slot0_1.scoreTf = findTF(slot0_1.gameUI, "top/score")
	slot0_1.otherScoreTf = findTF(slot0_1.gameUI, "top/otherScore")
end

slot0_0.initController = function(slot0)
	slot0.judgesController = CookGameJudgesController.New(slot0.sceneContainer, slot8_0, slot0)

	setActive(findTF(slot0.sceneContainer, "scene_background/charTpl"), false)

	slot0.charController = CookGameCharController.New(slot0.sceneContainer, slot8_0, slot0)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor and Input.GetKeyDown(KeyCode.S) then
		-- Nothing
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()

	for slot6 = 1, #slot0.battleItems do
		setActive(findTF(slot0.battleItems[slot6], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_current"), false)

		if slot6 <= slot1 then
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_clear/icon"))
			setActive(slot0.dropItems[slot6], true)
			setActive(findTF(slot0.battleItems[slot6], "state_clear"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			setActive(findTF(slot0.battleItems[slot6], "state_current"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_current/icon"))
			setActive(slot0.dropItems[slot6], true)
		elseif slot1 < slot6 and slot6 <= slot1 + slot2 then
			setActive(findTF(slot0.battleItems[slot6], "state_open"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_open/icon"))
			setActive(slot0.dropItems[slot6], true)
		else
			setActive(findTF(slot0.battleItems[slot6], "state_closed"), true)
			SetParent(slot0.dropItems[slot6], findTF(slot0.battleItems[slot6], "state_closed/icon"))
			setActive(slot0.dropItems[slot6], true)
		end
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot4 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot4 > 1 then
		slot4 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot4)
	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot2 > 0)
	slot0:CheckGet()
end

slot0_0.CheckGet = function(slot0)
	setActive(findTF(slot0.menuUI, "got"), false)

	if slot0:getUltimate() and slot0:getUltimate() ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0_0.openSelectUI = function(slot0)
	setActive(slot0.selectUI, true)

	slot0.selectPlayer = true
	slot0.selectPartner = false

	slot0:updateSelectUI()
end

slot0_0.updateSelectUI = function(slot0)
	local slot1, slot2
	slot1 = slot8_0.playerChar

	if slot1 then
		local slot2_1, slot4_1
		slot2_1 = findTF(slot0.selectUI, "ad/player/icon/img")
		slot4_1 = slot0:getCharData(slot1, "pos")

		GetSpriteFromAtlasAsync("ui/minigameui/" .. slot5_0, slot0:getCharData(slot1, "icon"), function (slot0)
			slot2_1.anchoredPosition = slot4_1

			setActive(slot2_1, true)
			setImageSprite(slot2_1, slot0, true)
		end)
	else
		setActive(findTF(slot0.selectUI, "ad/player/icon/img"), false)
	end

	slot2 = slot8_0.partnerChar

	if slot2 then
		local slot3_1, slot5_1
		slot3_1 = findTF(slot0.selectUI, "ad/partner/icon/img")
		slot5_1 = slot0:getCharData(slot2, "pos")

		GetSpriteFromAtlasAsync("ui/minigameui/" .. slot5_0, slot0:getCharData(slot2, "icon"), function (slot0)
			slot3_1.anchoredPosition = slot5_1

			setActive(slot3_1, true)
			setImageSprite(slot3_1, slot0, true)
		end)
	else
		setActive(findTF(slot0.selectUI, "ad/partner/icon/img"), false)
	end

	if slot0.selectPlayer then
		setActive(findTF(slot0.selectUI, "ad/player/selected"), true)
		setActive(findTF(slot0.selectUI, "ad/partner/selected"), false)
	elseif slot0.selectPartner then
		setActive(findTF(slot0.selectUI, "ad/player/selected"), false)
		setActive(findTF(slot0.selectUI, "ad/partner/selected"), true)
	end
end

slot0_0.selectChar = function(slot0, slot1)
	local slot6, slot7
	slot0.selectCharId = slot1

	for slot5 = 1, #slot0.selectChars do
		slot6 = slot0.selectChars[slot5].data

		if slot6 then
			slot7 = slot0.selectChars[slot5].tf

			if slot6.id == slot1 then
				setActive(findTF(slot7, "selected"), true)
			else
				setActive(findTF(slot7, "selected"), false)
			end
		end
	end

	if slot0.selectPlayer then
		if slot8_0.partnerChar and slot8_0.partnerChar == slot1 then
			slot8_0.partnerChar = slot8_0.playerChar or nil
		end

		slot8_0.playerChar = slot1

		if not slot8_0.partnerChar then
			slot0.selectPlayer = false
			slot0.selectPartner = true
		end
	elseif slot0.selectPartner then
		if slot8_0.playerChar and slot8_0.playerChar == slot1 then
			slot8_0.playerChar = slot8_0.partnerChar
		end

		slot8_0.partnerChar = slot1

		if not slot8_0.playerChar then
			slot0.selectPlayer = true
			slot0.selectPartner = false
		end
	end

	if slot8_0.playerChar and CookGameConst.char_battle_data[slot8_0.playerChar].pet then
		slot8_0.partnerPet = CookGameConst.char_battle_data[slot8_0.playerChar].pet
	elseif slot8_0.partnerChar and CookGameConst.char_battle_data[slot8_0.partnerChar].pet then
		slot8_0.partnerPet = CookGameConst.char_battle_data[slot8_0.partnerChar].pet
	else
		slot8_0.partnerPet = nil
	end

	slot0:updateSelectUI()
end

slot0_0.getCharDataById = function(slot0, slot1)
	for slot5, slot6 in pairs(CookGameConst.char_data) do
		if slot6.id == slot1 then
			return Clone(slot6)
		end
	end

	return nil
end

slot0_0.getCharData = function(slot0, slot1, slot2)
	local slot7
	for slot6 = 1, #CookGameConst.char_data do
		slot7 = CookGameConst.char_data[slot6]

		if slot7.id == slot1 then
			if not slot2 then
				return Clone(slot7)
			else
				return Clone(slot7[slot2])
			end
		end
	end

	return nil
end

slot0_0.randomAIShip = function(slot0)
	local slot1, slot2
	slot1 = {}

	for slot5, slot6 in pairs(CookGameConst.char_battle_data) do
		if slot6.extend then
			table.insert(slot1, slot6.id)
		end
	end

	if slot8_0.playerChar then
		table.insert(slot1, slot8_0.playerChar)
	end

	if slot8_0.partnerChar then
		table.insert(slot1, slot8_0.partnerChar)
	end

	slot2 = Clone(CookGameConst.random_ids)

	for slot6 = #slot2, 1, -1 do
		if table.contains(slot1, slot2[slot6]) then
			table.remove(slot2, slot6)
		end
	end

	slot8_0.enemy1Char = table.remove(slot2, math.random(1, #slot2))
	slot8_0.enemy2Char = table.remove(slot2, math.random(1, #slot2))
	slot8_0.enemyPet = CookGameConst.char_battle_data[slot8_0.enemy1Char].pet or CookGameConst.char_battle_data[slot8_0.enemy2Char].pet or nil
end

slot0_0.openMenuUI = function(slot0)
	setActive(findTF(slot0.sceneContainer, "scene_front"), false)
	setActive(findTF(slot0.sceneContainer, "scene_background"), false)
	setActive(findTF(slot0.sceneContainer, "scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	slot0:openCoinLayer(true)
	setActive(slot0.bg, true)
	slot0:updateMenuUI()
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneContainer, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, false)
	setActive(slot0.gameUI, false)
	setActive(slot0.selectUI, false)
end

slot0_0.readyStart = function(slot0)
	slot0.readyStartFlag = true

	slot0:controllerReady()
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)

	slot0.readyStartFlag = false
end

slot0_0.gameStart = function(slot0_1)
	local slot1
	setActive(findTF(slot0_1.sceneContainer, "scene_front"), true)
	setActive(findTF(slot0_1.sceneContainer, "scene_background"), true)
	setActive(findTF(slot0_1.sceneContainer, "scene"), true)

	GetComponent(findTF(slot0_1.sceneContainer, "scene"), typeof(CanvasGroup)).alpha = 1

	setActive(slot0_1.bg, false)

	slot0_1.sceneContainer.anchoredPosition = Vector2(0, 0)
	slot0_1.offsetPosition = Vector2(0, 0)

	setActive(slot0_1.gameUI, true)

	slot0_1.gameStartFlag = true
	slot0_1.scoreNum = 0
	slot0_1.otherScoreNum = 0
	slot0_1.gameStepTime = 0
	slot0_1.gameTime = slot4_0
	slot0_1.extendTime = nil
	slot0_1.waitingExtendTime = false

	if slot8_0.playerChar == 6 or slot8_0.partnerChar == 6 then
		slot0_1.waitingExtendTime = true
	end

	for slot4 = #slot0_1.showScores, 1, -1 do
		if not table.contains(slot0_1.showScoresPool, slot0_1.showScores[slot4]) then
			table.insert(slot0_1.showScoresPool, table.remove(slot0_1.showScores, slot4))
		end
	end

	for slot4 = #slot0_1.showScoresPool, 1, -1 do
		setActive(slot0_1.showScoresPool[slot4], false)
	end

	slot1 = function(slot0, slot1_2)
		local slot3
		slot3 = slot0_1:getCharData(slot0, "pos")

		GetSpriteFromAtlasAsync("ui/minigameui/" .. slot5_0, slot0_1:getCharData(slot0, "icon"), function (slot0)
			setActive(slot1_2, true)
			setImageSprite(slot1_2, slot0, true)
		end)
	end

	slot1(slot8_0.playerChar, findTF(slot0_1.gameUI, "top/leftCharPos/player/img"))
	slot1(slot8_0.partnerChar, findTF(slot0_1.gameUI, "top/leftCharPos/partner/img"))
	slot1(slot8_0.enemy1Char, findTF(slot0_1.gameUI, "top/rightCharPos/enemy1/img"))
	slot1(slot8_0.enemy2Char, findTF(slot0_1.gameUI, "top/rightCharPos/enemy2/img"))
	slot0_1:updateGameUI()
	slot0_1:timerStart()
	slot0_1:controllerStart()
end

slot0_0.controllerReady = function(slot0)
	GetComponent(findTF(slot0.sceneContainer, "scene"), typeof(CanvasGroup)).alpha = 0

	setActive(findTF(slot0.sceneContainer, "scene"), true)
	slot0.charController:readyStart()
end

slot0_0.controllerStart = function(slot0)
	slot0.judgesController:start()
	slot0.charController:start()
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.getGameUsedTimes = function(slot0)
	return slot0:GetMGHubData().usedtime
end

slot0_0.getUltimate = function(slot0)
	return slot0:GetMGHubData().ultimate
end

slot0_0.getGameTotalTime = function(slot0)
	return slot0:GetMGHubData():getConfig("reward_need")
end

slot0_0.changeSpeed = function(slot0, slot1)
	if slot0.judgesController then
		slot0.judgesController:changeSpeed(slot1)
	end

	if slot0.charController then
		slot0.charController:changeSpeed(slot1)
	end
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	if slot0.gameTime and slot0.gameTime > 3 and slot0.gameTime - Time.deltaTime < 3 and slot8_0.playerChar ~= 6 and slot8_0.playerChar ~= 6 then
		slot0.judgesController:timeUp()
	end

	if slot0.extendTime and slot0.extendTime > 3 and slot0.extendTime - Time.deltaTime < 3 then
		slot0.judgesController:timeUp()
	end

	slot0.gameTime = slot0.gameTime - Time.deltaTime

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot8_0.gameTime = slot0.gameTime

	if slot0.extendTime and slot0.extendTime > 0 then
		slot0.extendTime = slot0.extendTime - Time.deltaTime

		if slot0.extendTime < 0 then
			slot0.extendTime = 0
		end
	end

	slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime

	slot0:controllerStep(Time.deltaTime)
	slot0:updateGameUI()

	if not slot0.waitingExtendTime and slot0.gameTime <= 0 then
		if slot0.extendTime then
			if slot0.extendTime <= 0 then
				slot0:onGameOver()
			end
		else
			slot0:onGameOver()
		end

		return
	end
end

slot0_0.controllerStep = function(slot0, slot1)
	slot0.judgesController:step(slot1)
	slot0.charController:step(slot1)
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.updateGameUI = function(slot0)
	setText(slot0.scoreTf, slot0.scoreNum)
	setText(slot0.otherScoreTf, slot0.otherScoreNum)

	if slot0.extendTime and slot0.extendTime > 0 then
		setText(slot0.gameTimeS, math.ceil(slot0.extendTime))
	else
		setText(slot0.gameTimeS, math.ceil(slot0.gameTime))
	end
end

slot0_0.addScore = function(slot0, slot1, slot2)
	if slot2 then
		slot0.otherScoreNum = slot0.otherScoreNum + slot1

		if slot0.otherScoreNum < 0 then
			slot0.otherScoreNum = 0
		end
	else
		slot0.scoreNum = slot0.scoreNum + slot1

		if slot0.scoreNum < 0 then
			slot0.scoreNum = 0
		end
	end
end

slot0_0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()
	slot0_1:controllerClear()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 0.1, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0)
	local slot2, slot3, slot4, slot6, slot7, slot8, slot12, slot13
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0.scoreNum
	slot3 = getProxy(GameRoomProxy):getRoomScore(slot0:getGameRoomData().id)
	slot4 = slot0.otherScoreNum
	slot4 = slot4 or 0

	setActive(findTF(slot0.settlementUI, "ad/new"), slot3 < slot2)

	if slot3 <= slot2 then
		slot3 = slot2

		slot0:StoreDataToServer({
			slot3
		})
	end

	slot6 = findTF(slot0.settlementUI, "ad/currentText")
	slot7 = findTF(slot0.settlementUI, "ad/otherText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot3)
	setText(slot6, slot2)
	setText(slot7, slot4)

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0.sendSuccessFlag = true

		slot0:SendSuccess(slot2)
	end

	if slot4 < slot2 then
		setActive(findTF(slot0.settlementUI, "ad/win"), true)
		setActive(findTF(slot0.settlementUI, "ad/defeat"), false)
	elseif slot2 < slot4 then
		setActive(findTF(slot0.settlementUI, "ad/win"), false)
		setActive(findTF(slot0.settlementUI, "ad/defeat"), true)
	else
		setActive(findTF(slot0.settlementUI, "ad/win"), false)
		setActive(findTF(slot0.settlementUI, "ad/defeat"), false)
	end

	slot8 = {}

	table.insert(slot8, {
		name = "player",
		char_id = slot8_0.playerChar
	})
	table.insert(slot8, {
		name = "partner",
		char_id = slot8_0.partnerChar
	})
	table.insert(slot8, {
		name = "enemy1",
		char_id = slot8_0.enemy1Char
	})

	slot12 = slot8_0.enemy2Char

	table.insert(slot8, {
		name = "enemy2",
		char_id = slot12
	})

	for slot12 = 1, #slot8 do
		local slot14_1, slot16_1
		slot13 = slot8[slot12].char_id
		slot14_1 = findTF(slot0.settlementUI, "ad/" .. slot8[slot12].name)
		slot16_1 = slot0:getCharData(slot13, "pos")

		GetSpriteFromAtlasAsync("ui/minigameui/" .. slot5_0, slot0:getCharData(slot13, "icon"), function (slot0)
			local slot1
			slot1 = findTF(slot14_1, "mask/img")

			setActive(slot1, true)

			slot1.anchoredPosition = slot16_1

			setImageSprite(slot1, slot0, true)
		end)
	end
end

slot0_0.OnApplicationPaused = function(slot0)
	if not slot0.gameStartFlag then
		return
	end

	if slot0.readyStartFlag then
		return
	end

	if slot0.settlementFlag then
		return
	end

	if isActive(slot0.pauseUI) or isActive(slot0.leaveUI) then
		return
	end

	if not isActive(slot0.pauseUI) then
		setActive(slot0.pauseUI, true)
	end

	slot0:stopGame()
end

slot0_0.controllerClear = function(slot0)
	slot0.judgesController:clear()
	slot0.charController:clear()
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)
	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
	slot0:changeSpeed(0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.readyStartFlag then
		return
	end

	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.settlementFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			setActive(slot0.pauseUI, false)
		end

		slot0:stopGame()
		setActive(slot0.leaveUI, true)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.cookGameUIAtlasStored then
		AssetBundleHelper.UnstoreAssetBundle(slot8_0.path, true)

		slot0.cookGameUIAtlasStored = false
	end

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	if slot0._tf and LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	slot0:destroyController()

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.scrollRect.onValueChanged:RemoveAllListeners()

	Time.timeScale = 1
	slot0.timer = nil
end

slot0_0.destroyController = function(slot0)
end

return slot0_0
