local slot19, slot22, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot20_0, slot21_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0
slot0_0 = class("VolleyballGameView", import("..BaseMiniGameView"))
slot1_0 = {
	"maliluosi_2_DOA",
	"suixiang_2_doa",
	"xia_2_DOA",
	"haixiao_2_DOA",
	"zhixiao_2_DOA",
	"nvtiangou_2_DOA",
	"monika_2_DOA"
}
slot2_0 = {
	10600010,
	10600020,
	10600030,
	10600040,
	10600050,
	10600060,
	10600070
}
slot3_0 = 1
slot4_0 = 2
slot5_0 = -1
slot6_0 = 0
slot7_0 = 0.35
slot8_0 = 0.15
slot9_0 = 0
slot10_0 = 1
slot11_0 = 2
slot12_0 = 0
slot13_0 = 1
slot14_0 = 2
slot15_0 = 1.5
slot16_0 = 1
slot17_0 = 0.5
slot18_0 = 0.5
slot19 = 0.43
slot20_0 = 0.5
slot21_0 = 0.76
slot22 = 0.83
slot23_0 = -30
slot24_0 = 50
slot25_0 = 60
slot26_0 = 230
slot27_0 = 60
slot28_0 = "event:/ui/ddldaoshu2"
slot29_0 = "event:/ui/fighterplane_click"
slot30_0 = "event:/ui/jieqiu"
slot31_0 = "event:/ui/kouqiu"
slot32_0 = 0.8
slot33_0 = -1000

slot0_0.getUIName = function(slot0)
	return "VolleyballGameUI"
end

slot0_0.init = function(slot0)
	slot0.countTimeUI = slot0._tf:Find("count_time_ui")
	slot0.countTimeImage = slot0.countTimeUI:Find("time")
	slot0.countTimeNumImage = slot0.countTimeUI:Find("nums")
	slot0.mainUI = slot0._tf:Find("main_ui")
	slot0.returnBtn = slot0.mainUI:Find("return_btn")
	slot0.mainStartBtn = slot0.mainUI:Find("start_btn")
	slot0.ruleBtn = slot0.mainUI:Find("rule_btn")
	slot0.progressScroll = slot0.mainUI:Find("right_panel/scroll_view/")
	slot0.progressContent = slot0.mainUI:Find("right_panel/scroll_view/viewport/content")
	slot0.colors = slot0.mainUI:Find("right_panel/colors")
	slot0.icons = slot0.mainUI:Find("right_panel/icons")
	slot0.gotIcon = slot0.mainUI:Find("bg/got")
	slot0.selectUI = slot0._tf:Find("select_ui")
	slot0.selectBackBtn = slot0.selectUI:Find("back_btn")
	slot0.selectStartBtn = slot0.selectUI:Find("start_btn")
	slot0.tags = slot0.selectUI:Find("select_panel/tags")
	slot0.paints = slot0.selectUI:Find("select_panel/paints")
	slot0.freeTitle = slot0.selectUI:Find("select_panel/title/free")
	slot0.dayTitle = slot0.selectUI:Find("select_panel/title/challenge")
	slot0.titleDayNum = slot0.selectUI:Find("select_panel/title/challenge/num")
	slot0.ruleTxt = slot0.selectUI:Find("select_panel/rule/rule_txt")
	slot0.select4Chars = slot0.selectUI:Find("select_panel/chars")
	slot0.selectWindow = slot0.selectUI:Find("select_windows")
	slot0.selectSureBtn = slot0.selectWindow:Find("windows/sure_btn")
	slot0.select9Chars = slot0.selectWindow:Find("windows/char_layout")
	slot0.selectNum = slot0.selectWindow:Find("windows/tips/num")
	slot0.gameUI = slot0._tf:Find("game_ui")
	slot0.bgEffect = slot0.gameUI:Find("bg/shatanpaiqiu_hailang")
	slot0.hitEffect = slot0.gameUI:Find("shatanpaiqiu_jida")
	slot0.upEffect = slot0.gameUI:Find("shatanpaiqiu_jieqiu")
	slot0.ball = slot0.gameUI:Find("ball")
	slot0.ballShadow = slot0.gameUI:Find("ball_shadow")
	slot0.pauseBtn = slot0.gameUI:Find("pause_btn")
	slot0.backBtn = slot0.gameUI:Find("back_btn")
	slot0.qteBtn = slot0.gameUI:Find("qte_btn")
	slot0.pos = slot0.gameUI:Find("pos")

	slot0:initPos()

	slot0.ourScore = slot0.gameUI:Find("score/our")
	slot0.enemyScore = slot0.gameUI:Find("score/enemy")
	slot0.qte = slot0.gameUI:Find("qte")
	slot0.qteCircles = slot0.qte:Find("circles")
	slot0.qteCircle = slot0.qte:Find("circles/big")
	slot0.result = slot0.qte:Find("result")
	slot0.resultTxt = slot0.qte:Find("txts")
	slot0.cutin = slot0.gameUI:Find("cutin")
	slot0.cutinPaint = slot0.gameUI:Find("cutin/paint")
	slot0.cutinPaints = slot0.gameUI:Find("cutin_paints")
	slot0.scoreCutin = slot0.gameUI:Find("score_cutin")
	slot0.scoreCutinNums = slot0.gameUI:Find("score_cutin/nums")
	slot0.ourScoreCutin = slot0.gameUI:Find("score_cutin/our")
	slot0.enemyScoreCutin = slot0.gameUI:Find("score_cutin/enemy")
	slot0.charTF = {
		our1 = slot0.gameUI:Find("char/our1"),
		our2 = slot0.gameUI:Find("char/our2"),
		enemy1 = slot0.gameUI:Find("char/enemy1"),
		enemy2 = slot0.gameUI:Find("char/enemy2")
	}
	slot0.charModels = {}
	slot0.charactor = {}
	slot0.cutinMask = slot0.gameUI:Find("cutin_mask")
	slot0.endUI = slot0._tf:Find("end_ui")
	slot0.endDayTitle = slot0.endUI:Find("title/race")
	slot0.endFreeTitle = slot0.endUI:Find("title/free")
	slot0.endTitleDay = slot0.endUI:Find("title/race/num")
	slot0.titleDays = slot0.endUI:Find("title_days")
	slot0.endOurScore = slot0.endUI:Find("score_panel/score/our")
	slot0.endEnemyScore = slot0.endUI:Find("score_panel/score/enemy")
	slot0.endScoreNums = slot0.endUI:Find("nums")
	slot0.sureBtn = slot0.endUI:Find("sure_btn")
	slot0.winTag = slot0.endUI:Find("score_panel/score/win")
	slot0.loseTag = slot0.endUI:Find("score_panel/score/lose")
	slot0.helpUI = slot0._tf:Find("help_ui")
	slot0.miniGameHudId = slot0:GetMiniGameHudId(ActivityConst.MINIGAME_VOLLEYBALL)
	slot0.miniGameId = slot0:GetDOA2MiniGameId(ActivityConst.MINIGAME_VOLLEYBALL)
end

slot0_0.initPos = function(slot0)
	slot0.orgPos = {
		our_serve = slot0.pos:Find("our_pos/serve_pos").anchoredPosition,
		our1 = slot0.pos:Find("our_pos/drop_pos1").anchoredPosition,
		our2 = slot0.pos:Find("our_pos/drop_pos2").anchoredPosition,
		enemy_serve = slot0.pos:Find("enemy_pos/serve_pos").anchoredPosition,
		enemy1 = slot0.pos:Find("enemy_pos/drop_pos1").anchoredPosition,
		enemy2 = slot0.pos:Find("enemy_pos/drop_pos2").anchoredPosition
	}

	slot0:resetPos()
end

slot0_0.resetPos = function(slot0)
	slot0.anchoredPos = Clone(slot0.orgPos)
	slot0.anchoredPos.our1 = slot0:getRandomPos("our1")
	slot0.anchoredPos.our2 = slot0:getRandomPos("our2")
	slot0.anchoredPos.enemy1 = slot0:getRandomPos("enemy1")
	slot0.anchoredPos.enemy2 = slot0:getRandomPos("enemy2")
end

slot0_0.GetMiniGameHudId = function(slot0, slot1)
	local slot2
	slot2 = pg.activity_template[slot1]

	if not slot2 then
		return nil
	end

	return slot2.config_id
end

slot0_0.GetDOA2MiniGameId = function(slot0, slot1)
	local slot2, slot8, slot9
	slot2 = pg.activity_template[slot1]

	if not slot2 then
		error("未找到对应DOA活动ID")

		return nil
	end

	slot3 = slot2.config_id

	for slot7 = #pg.mini_game.all, 1, -1 do
		slot8 = pg.mini_game.all[slot7]
		slot9 = pg.mini_game[slot8]

		if slot9 and slot9.hub_id == slot3 then
			return slot8
		end
	end

	error("未找到对应DOA活动的miniGameID")

	return nil
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.returnBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ruleBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("venusvolleyball_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainStartBtn, function ()
		setActive(slot0_1.selectUI, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.selectUI)
		slot0_1:initSelectUI()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectBackBtn, function ()
		setActive(slot0_1.selectUI, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.selectUI, slot0_1._tf)
	end, SFX_PANEL)

	slot0_1.canStartGame = false

	onButton(slot0_1, slot0_1.selectStartBtn, function ()
		if not slot0_1.canStartGame then
			return
		end

		setActive(slot0_1.mainUI, false)
		setActive(slot0_1.selectUI, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.selectUI, slot0_1._tf)
		setActive(slot0_1.gameUI, true)
		slot0_1:resetGameData()

		if slot0_1.isFirstgame == 0 then
			slot0_1:firstShow(function ()
				slot0_1:startCountTimer()
			end)
		else
			slot0_1:startCountTimer()
		end
	end, SFX_PANEL)

	slot0_1.canSureChar = false

	onButton(slot0_1, slot0_1.selectSureBtn, function ()
		if not slot0_1.canSureChar then
			return
		end

		if slot0_1.selectCharCamp == "enemy" then
			slot0_1.charNames.enemy1 = slot1_0[slot0_1.selectSDIndex1]
			slot0_1.charNames.enemy2 = slot1_0[slot0_1.selectSDIndex2]
		elseif slot0_1.selectCharCamp == "our" then
			slot0_1.charNames.our1 = slot1_0[slot0_1.selectSDIndex1]
			slot0_1.charNames.our2 = slot1_0[slot0_1.selectSDIndex2]
		end

		setActive(slot0_1.selectWindow, false)
		slot0_1:refreshSelectUI()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectWindow:Find("mask"), function ()
		setActive(slot0_1.selectWindow, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.pauseBtn, function ()
		local slot0
		if not slot0_1.btnAvailable then
			return
		end

		slot0_1:pauseGame()

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = true,
			content = i18n("venusvolleyball_suspend_tip"),
			onNo = function ()
				slot0_1:resumeGame()
			end,
			onYes = function ()
				slot0_1:resumeGame()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		local slot0
		if not slot0_1.btnAvailable then
			return
		end

		slot0_1:pauseGame()

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("venusvolleyball_return_tip"),
			onNo = function ()
				slot0_1:resumeGame()
			end,
			onYes = function ()
				slot0_1:endGame()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.qteBtn, function ()
		if slot0_1.qteBtnStatus == slot5_0 then
			return
		end

		slot0_1:qteResult()
	end)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		setActive(slot0_1.mainUI, true)
		slot0_1:initMainUI()
		setActive(slot0_1.gameUI, false)
		setActive(slot0_1.endUI, false)
		slot0_1:clearSpineChars()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.endUI, slot0_1._tf)
	end, SFX_PANEL)
	slot0_1:initMainUI()
end

slot0_0.playEffect = function(slot0, slot1, slot2)
	if slot2 then
		slot1.anchoredPosition = slot2
	else
		slot1.anchoredPosition = slot0.ball.anchoredPosition
	end

	setActive(slot1, false)
	setActive(slot1, true)
end

slot0_0.getGameData = function(slot0)
	local slot1
	slot0.mgProxy = getProxy(MiniGameProxy)
	slot0.hubData = slot0.mgProxy:GetHubByHubId(slot0.miniGameHudId)
	slot1 = slot0.hubData.ultimate == 0 and slot0.hubData.usedtime + 1
	slot0.curDay = slot1 or 8
	slot0.unlockDay = slot0.hubData.usedtime + slot0.hubData.count
	slot0.curDay = slot0.curDay <= slot0.unlockDay and slot0.curDay or slot0.unlockDay
	slot0.mgData = slot0.mgProxy:GetMiniGameData(slot0.miniGameId)
	slot0.endScore = slot0.mgData:GetSimpleValue("endScore")[slot0.curDay]
	slot0.storylist = slot0.mgData:GetSimpleValue("story")
	slot0.isFirstgame = PlayerPrefs.GetInt("volleyballgame_first_" .. getProxy(PlayerProxy):getData().id)
end

slot0_0.getEnemyCharsIndex = function(slot0)
	return slot0.mgData:GetSimpleValue("mainChar")[slot0.curDay], slot0.mgData:GetSimpleValue("minorChar")[slot0.curDay]
end

slot0_0.initMainUI = function(slot0_1)
	slot0_1.isInGame = false

	slot0_1:getGameData()

	if slot0_1.hubData.ultimate == 0 and slot0_1.hubData:getConfig("reward_need") <= slot0_1.hubData.usedtime then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0_1.hubData.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end

	slot0_1.isFree = slot0_1.hubData.ultimate ~= 0 and true or false

	setActive(slot0_1.mainStartBtn:Find("free_tag"), slot0_1.isFree)
	setActive(slot0_1.gotIcon, slot0_1.isFree)
	eachChild(slot0_1.progressContent, function (slot0)
		local slot1, slot2, slot3
		slot1 = ""
		slot2 = tonumber(slot0.name)
		slot3 = slot1_0[slot0_1.mgData:GetSimpleValue("mainChar")[slot2]]

		setActive(slot0:Find("char_bg/mask"), false)
		setActive(slot0:Find("name_bg/mask"), false)
		setActive(slot0:Find("pass"), false)

		if slot2 == slot0_1.curDay and slot0_1.hubData.count > 0 then
			slot1 = "red"

			setImageSprite(slot0:Find("char_bg/icon"), slot0_1.icons:Find(slot0_1:getCharIndex(slot3)):GetComponent(typeof(Image)).sprite, true)
		elseif slot2 < slot0_1.curDay or slot2 == slot0_1.curDay and slot0_1.hubData.count == 0 then
			slot1 = "grey"

			setImageSprite(slot0:Find("char_bg/icon"), slot0_1.icons:Find(slot0_1:getCharIndex(slot3)):GetComponent(typeof(Image)).sprite, true)
			setActive(slot0:Find("char_bg/mask"), true)
			setActive(slot0:Find("name_bg/mask"), true)
			setActive(slot0:Find("pass"), true)
		elseif slot0_1.curDay < slot2 and slot2 <= slot0_1.unlockDay then
			slot1 = "blue"

			setImageSprite(slot0:Find("char_bg/icon"), slot0_1.icons:Find(slot0_1:getCharIndex(slot3)):GetComponent(typeof(Image)).sprite, true)
		else
			slot1 = "grey"

			setImageSprite(slot0:Find("char_bg/icon"), slot0_1.colors:Find("unkonwn"):GetComponent(typeof(Image)).sprite)
		end

		setImageSprite(slot0:Find("name_bg"), slot0_1.colors:Find(slot1):GetComponent(typeof(Image)).sprite)
	end)

	slot0_1.progressContent.anchoredPosition = {
		x = 0,
		y = math.min(645, (slot0_1.curDay - 1) * 215)
	}

	onScroll(slot0_1, slot0_1.progressScroll, function (slot0)
		setActive(slot0_1.mainUI:Find("right_panel/arraws_up"), slot0.y < 1 and true or false)
		setActive(slot0_1.mainUI:Find("right_panel/arraws_down"), slot0.y > 0 and true or false)
	end)
end

slot0_0.initSelectUI = function(slot0_1)
	local slot1, slot2
	setActive(slot0_1.freeTitle, slot0_1.isFree)
	setActive(slot0_1.dayTitle, not slot0_1.isFree)
	setText(slot0_1.titleDayNum, slot0_1.curDay)
	setText(slot0_1.ruleTxt, i18n("venusvolleyball_rule_tip", slot0_1.endScore))

	slot0_1.charNames = {}
	slot0_1.lastSelectNames = {}

	eachChild(slot0_1.select4Chars, function (slot0)
		local slot1_2
		slot1_2 = slot0.name

		onButton(slot0_1, slot0, function ()
			if not slot0_1.isFree and string.find(slot1_2, "enemy") then
				return
			end

			slot0_1.selectCharCamp = string.find(slot1_2, "enemy") and "enemy" or "our"

			slot0_1:openSelectWindow()
		end)
	end)

	if not slot0_1.isFree then
		slot1, slot2 = slot0_1:getEnemyCharsIndex()
		slot0_1.charNames.enemy2 = slot1_0[slot2]
		slot0_1.charNames.enemy1 = slot1_0[slot1]
	end

	slot0_1:refreshSelectUI()
end

slot0_0.getCharIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1_0) do
		if slot6 == slot1 then
			return slot5
		end
	end

	return 1
end

slot0_0.refreshSelectUI = function(slot0_1)
	eachChild(slot0_1.select4Chars, function (slot0)
		local slot1
		slot1 = slot0.name

		if slot0_1.charNames[slot1] then
			setActive(slot0:Find("select_btn"), false)
			setActive(slot0:Find("char"), true)
			setImageSprite(slot0:Find("char/icon"), slot0_1.paints:Find(slot0_1:getCharIndex(slot0_1.charNames[slot1])):GetComponent(typeof(Image)).sprite, true)
			setImageSprite(slot0:Find("char/tag"), slot0_1.tags:Find(slot0_1:getCharIndex(slot0_1.charNames[slot1])):GetComponent(typeof(Image)).sprite, true)
		else
			setActive(slot0:Find("select_btn"), true)
			setActive(slot0:Find("char"), false)
		end
	end)

	slot0_1.canStartGame = slot0_1.charNames.our1 and slot0_1.charNames.our2 and slot0_1.charNames.enemy1 and slot0_1.charNames.enemy2 and true or false

	setGray(slot0_1.selectStartBtn, not slot0_1.canStartGame, not slot0_1.canStartGame)
end

slot0_0.isSelected = function(slot0, slot1, slot2)
	slot3 = false

	for slot7, slot8 in pairs(slot0.charNames) do
		if slot1 == slot8 then
			slot3 = not string.find(slot7, slot2) and true or false
		end
	end

	return slot3
end

slot0_0.openSelectWindow = function(slot0_1)
	setActive(slot0_1.selectWindow, true)

	slot0_1.hasSelectNum = 0

	setText(slot0_1.selectNum, setColorStr(slot0_1.hasSelectNum, COLOR_GREEN) .. "/2")

	slot0_1.selectSDIndex1 = nil
	slot0_1.selectSDIndex2 = nil

	eachChild(slot0_1.select9Chars, function (slot0_2)
		local slot1_2
		slot1_2 = tonumber(slot0_2.name)

		setImageSprite(slot0_2:Find("char/frame/icon"), slot0_1.icons:Find(slot1_2):GetComponent(typeof(Image)).sprite, true)
		onButton(slot0_1, slot0_2, function ()
			if slot0_1:isSelected(slot1_0[slot1_2], slot0_1.selectCharCamp) then
				return
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot29_0)

			if isActive(slot0_2:Find("selected")) then
				setActive(slot0_2:Find("selected"), false)

				if slot0_1.selectSDIndex1 and slot0_1.selectSDIndex1 == slot1_2 then
					slot0_1.selectSDIndex1 = nil
				end

				if slot0_1.selectSDIndex2 and slot0_1.selectSDIndex2 == slot1_2 then
					slot0_1.selectSDIndex2 = nil
				end

				slot0_1.hasSelectNum = slot0_1.hasSelectNum - 1
			elseif slot0_1.selectSDIndex1 and slot0_1.selectSDIndex2 then
				-- Nothing
			elseif slot0_1.selectSDIndex1 then
				slot0_1.selectSDIndex2 = slot1_2
				slot0_1.hasSelectNum = slot0_1.hasSelectNum + 1
			else
				slot0_1.selectSDIndex1 = slot1_2
				slot0_1.hasSelectNum = slot0_1.hasSelectNum + 1
			end

			slot0_1:refreshSelectWindow()
		end)
	end)
	slot0_1:refreshSelectWindow()
end

slot0_0.refreshSelectWindow = function(slot0_1)
	eachChild(slot0_1.select9Chars, function (slot0)
		local slot1
		slot1 = tonumber(slot0.name)

		setActive(slot0:Find("char/mask"), slot0_1:isSelected(slot1_0[slot1], slot0_1.selectCharCamp) and true or false)

		if slot1 == slot0_1.selectSDIndex1 or slot1 == slot0_1.selectSDIndex2 then
			setActive(slot0:Find("selected"), true)
		else
			setActive(slot0:Find("selected"), false)
		end
	end)
	setText(slot0_1.selectNum, setColorStr(slot0_1.hasSelectNum, COLOR_GREEN) .. "/2")

	slot0_1.canSureChar = slot0_1.selectSDIndex1 and slot0_1.selectSDIndex2 and true or false

	setGray(slot0_1.selectSureBtn, not slot0_1.canSureChar, not slot0_1.canSureChar)
end

slot0_0.firstShow = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.helpUI, true)

	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1.helpUI)
	onButton(slot0_1, slot0_1.helpUI, function ()
		PlayerPrefs.SetInt("volleyballgame_first_" .. getProxy(PlayerProxy):getData().id, 1)
		setActive(slot0_1.helpUI, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.helpUI, slot0_1._tf)

		if slot1_1 then
			slot1_1()
		end
	end, SFX_PANEL)
end

slot0_0.startCountTimer = function(slot0_1)
	local slot1, slot3
	slot0_1:setBtnAvailable(false)
	setActive(slot0_1.countTimeUI, true)

	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1.countTimeUI)

	slot0_1.countTime = 3
	slot1 = pg.CriMgr.GetInstance()

	slot1:PlaySoundEffect_V3(slot28_0)

	slot3 = slot0_1.countTimeNumImage
	slot3 = slot3:Find(slot0_1.countTime)

	setImageSprite(slot0_1.countTimeImage, slot3:GetComponent(typeof(Image)).sprite)

	slot1 = function()
		slot0_1.countTime = slot0_1.countTime - 1

		if slot0_1.countTime <= 0 then
			setActive(slot0_1.countTimeUI, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.countTimeUI, slot0_1._tf)
			slot0_1:resetGameAni()
			slot0_1:startGame()
		else
			setImageSprite(slot0_1.countTimeImage, slot0_1.countTimeNumImage:Find(slot0_1.countTime):GetComponent(typeof(Image)).sprite)
		end
	end

	if slot0_1.countTimer then
		slot0_1.countTimer:Reset(slot1, 1, -1)
	else
		slot0_1.countTimer = Timer.New(slot1, 1, -1)
	end

	slot0_1.countTimer:Start()
end

slot0_0.setBtnAvailable = function(slot0, slot1)
	slot0.btnAvailable = slot1

	setGray(slot0.backBtn, not slot1, not slot1)
	setGray(slot0.pauseBtn, not slot1, not slot1)
end

slot0_0.startGame = function(slot0_1)
	slot0_1.isInGame = true

	slot0_1:setBtnAvailable(true)
	setActive(slot0_1.bgEffect, false)
	setActive(slot0_1.bgEffect, true)

	if slot0_1.beginTeam == slot3_0 then
		slot0_1:ourServe(function ()
			local slot0
			slot0 = slot0_1

			slot0:enemyUp2Up(function ()
				local slot0
				slot0 = slot0_1

				slot0:enemyUp2Hit(function ()
					local slot0
					slot0 = slot0_1

					slot0:enemyThrow(function ()
						slot0_1:enterLoop()
					end)
				end)
			end)
		end)
	else
		slot0_1:enemyServe(function ()
			slot0_1:enterLoop()
		end)
	end
end

slot0_0.enterLoop = function(slot0_1)
	slot0_1:ourUp2Up(function ()
		local slot0
		slot0 = slot0_1

		slot0:ourUp2Hit(function ()
			local slot0
			slot0 = slot0_1

			slot0:ourThrow(function ()
				local slot0
				slot0 = slot0_1

				slot0:enemyUp2Up(function ()
					local slot0
					slot0 = slot0_1

					slot0:enemyUp2Hit(function ()
						local slot0
						slot0 = slot0_1

						slot0:enemyThrow(function ()
							slot0_1:enterLoop()
						end)
					end)
				end)
			end)
		end)
	end)
end

slot0_0.ourServe = function(slot0_1, slot1_1)
	slot0_1.ballPosTag = "our_serve"

	setActive(slot0_1.ball, true)
	slot0_1:charServeBall()
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		local slot0, slot1, slot3
		slot0 = "enemy" .. math.random(2)
		slot0_1.ballPosTag = slot0
		slot3 = slot0_1
		slot0_1.anchoredPos[slot0_1.ballPosTag] = slot3:getRandomPos(slot0_1.ballPosTag)
		slot1 = slot0_1

		slot1:ballServe(slot0_1.ball, slot15_0, slot0_1.anchoredPos[slot0], function ()
			if slot1_1 then
				slot1_1()
			end
		end)

		slot1 = slot0_1

		slot1:managedTween(LeanTween.delayedCall, function ()
			slot0_1:charUpBall()
		end, slot15_0 - slot21_0, nil)
	end, slot20_0 + 0.5, nil)
end

slot0_0.enemyServe = function(slot0_1, slot1_1)
	slot0_1.ballPosTag = "enemy_serve"

	setActive(slot0_1.ball, true)
	slot0_1:charServeBall()
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		local slot0, slot1, slot3
		slot0 = "our" .. math.random(2)
		slot0_1.ballPosTag = slot0
		slot3 = slot0_1
		slot0_1.anchoredPos[slot0_1.ballPosTag] = slot3:getRandomPos(slot0_1.ballPosTag)
		slot1 = slot0_1

		slot1:ballServe(slot0_1.ball, slot15_0, slot0_1.anchoredPos[slot0], function ()
			if slot1_1 then
				slot1_1()
			end
		end)

		slot1 = slot0_1

		slot1:managedTween(LeanTween.delayedCall, function ()
			slot0_1:charUpBall()
		end, slot15_0 - slot21_0, nil)
	end, slot20_0 + 0.5, nil)
end

slot0_0.ourUp2Up = function(slot0_1, slot1_1)
	if slot0_1.qteStatus == slot11_0 and slot0_1.qteType == slot13_0 then
		slot0_1:ourFly()

		return
	end

	slot0_1.ballPosTag = slot0_1.ballPosTag == "our1" and "our2" or "our1"

	slot0_1:ballUp2Up(slot0_1.ball, slot16_0, slot0_1.anchoredPos[slot0_1.ballPosTag], function ()
		if slot1_1 then
			slot1_1()
		end
	end)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:charUpBall()
	end, 0.3, nil)
end

slot0_0.ourUp2Hit = function(slot0_1, slot1_1)
	local slot2, slot4_1, slot5_1
	slot2 = {}
	slot0_1.ballPosTag = slot0_1.ballPosTag == "our1" and "our2" or "our1"
	slot0_1.anchoredPos[slot0_1.ballPosTag] = slot0_1:getRandomPos(slot0_1.ballPosTag)
	slot0_1.qteType = slot14_0

	slot0_1:charHitBall()

	slot4_1 = false

	slot5_1 = function(slot0)
		if slot4_1 then
			slot0()
		else
			slot4_1 = true
		end
	end

	table.insert(slot2, function (slot0_2)
		local slot1_2
		slot1_2 = function()
			if slot0_1.isCutin then
				slot0_1:showcutin(function ()
					slot0_1.isCutin = false

					slot0_2()
				end)
			else
				slot0_2()
			end
		end

		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot5_1(slot1_2)
		end, slot16_0 - 0.2, nil)
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_1:startQTE(slot32_0, 200, slot0_1.anchoredPos[slot0_1.ballPosTag], function ()
				slot5_1(slot1_2)
			end)
		end, slot16_0 - slot32_0 - 0.2, nil)
	end)
	table.insert(slot2, function (slot0)
		slot0_1:ballUp2Hit(slot0_1.ball, slot16_0, slot0_1.anchoredPos[slot0_1.ballPosTag], slot0)
	end)
	parallelAsync(slot2, function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.ourThrow = function(slot0, slot1_1)
	local slot2
	slot2 = "enemy" .. math.random(2)
	slot0.ballPosTag = slot2
	slot0.anchoredPos[slot0.ballPosTag] = slot0:getRandomPos(slot0.ballPosTag)

	slot0:ballHit(slot0.ball, slot17_0, slot0.anchoredPos[slot2], function ()
		if slot1_1 then
			slot1_1()
		end
	end)
	slot0:charUpBall()
end

slot0_0.enemyUp2Up = function(slot0_1, slot1_1)
	if slot0_1.qteStatus == slot10_0 and slot0_1.qteType == slot14_0 then
		slot0_1:enemyFly()

		return
	end

	slot0_1.ballPosTag = slot0_1.ballPosTag == "enemy1" and "enemy2" or "enemy1"

	slot0_1:ballUp2Up(slot0_1.ball, slot16_0, slot0_1.anchoredPos[slot0_1.ballPosTag], function ()
		if slot1_1 then
			slot1_1()
		end
	end)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:charUpBall()
	end, 0.3, nil)
end

slot0_0.enemyUp2Hit = function(slot0_1, slot1_1)
	slot0_1.ballPosTag = slot0_1.ballPosTag == "enemy1" and "enemy2" or "enemy1"
	slot0_1.anchoredPos[slot0_1.ballPosTag] = slot0_1:getRandomPos(slot0_1.ballPosTag)
	slot0_1.randomQtePos = "our" .. math.random(2)
	slot0_1.anchoredPos[slot0_1.randomQtePos] = slot0_1:getRandomPos(slot0_1.randomQtePos)
	slot0_1.qteType = slot13_0

	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:startQTE(slot32_0, 0, slot0_1.anchoredPos[slot0_1.randomQtePos])
	end, slot16_0 - slot32_0, nil)
	slot0_1:ballUp2Hit(slot0_1.ball, slot16_0, slot0_1.anchoredPos[slot0_1.ballPosTag], function ()
		if slot1_1 then
			slot1_1()
		end
	end)
	slot0_1:charHitBall()
end

slot0_0.enemyThrow = function(slot0, slot1_1)
	slot0.ballPosTag = slot0.randomQtePos

	slot0:ballHit(slot0.ball, slot17_0, slot0.anchoredPos[slot0.ballPosTag], function ()
		if slot1_1 then
			slot1_1()
		end
	end)
	slot0:charUpBall()
end

slot0_0.ourFly = function(slot0_1)
	local slot2
	slot0_1.ballPosTag = "out"
	slot2 = math.random(0, 200)

	slot0_1:hitFly(slot0_1.ball, slot18_0, {
		x = -math.random(1000, 1100),
		y = slot2 - 100
	}, function ()
		slot0_1.qteStatus = slot9_0

		setGray(slot0_1.qteBtn, true, true)

		slot0_1.enemyScoreNum = slot0_1.enemyScoreNum + 1

		slot0_1:updateScore()
	end)
end

slot0_0.enemyFly = function(slot0_1)
	local slot2
	slot0_1.ballPosTag = "out"
	slot2 = math.random(0, 200)

	slot0_1:hitFly(slot0_1.ball, slot18_0, {
		x = math.random(1000, 1100),
		y = slot2 - 100
	}, function ()
		slot0_1.qteStatus = slot9_0

		setGray(slot0_1.qteBtn, true, true)

		slot0_1.ourScoreNum = slot0_1.ourScoreNum + 1

		slot0_1:updateScore()
	end)
end

slot0_0.qteSuccess = function(slot0)
	slot0.qteStatus = slot10_0
	slot0.beginTeam = slot3_0

	slot0:changeQTEBtnStatus(slot5_0)
end

slot0_0.qteFail = function(slot0)
	slot0.qteStatus = slot11_0
	slot0.beginTeam = slot4_0

	slot0:changeQTEBtnStatus(slot5_0)
end

slot0_0.GetBeziersPoints = function(slot0, slot1_1, slot2_1, slot3_1, slot4)
	local slot5, slot6, slot10
	slot5 = function(slot0)
		return slot1_1:Clone():Mul((1 - slot0) * (1 - slot0)):Clone():Add(slot2_1:Clone():Mul(2 * slot0 * (1 - slot0))):Add(slot3_1:Clone():Mul(slot0 * slot0))
	end

	slot6 = {}

	table.insert(slot6, Vector3(0, 0, 0))

	slot10 = 0

	table.insert(slot6, slot5(slot10))

	for slot10 = 1, slot4 do
		table.insert(slot6, slot5(slot10 / slot4))
	end

	table.insert(slot6, Vector3(0, 0, 0))

	return slot6
end

slot0_0.ballParabolaMove = function(slot0, slot1_1, slot2_1, slot3, slot4_1, slot5_1, slot6)
	local slot8, slot11, slot12, slot13, slot14, slot16, slot7_1, slot9_1, slot10_1, slot15_1
	slot7_1 = Vector2(slot1_1.anchoredPosition.x, slot1_1.anchoredPosition.y - slot5_1)
	slot8 = Vector2(slot3.x, slot3.y)
	slot9_1 = slot8.x - slot7_1.x
	slot10_1 = slot8.y - slot7_1.y
	slot11 = math.abs(slot6 - slot5_1)
	slot12 = DOAParabolaCalc(slot2_1, math.abs(slot33_0), slot11)
	slot13, slot14 = nil

	if slot5_1 < slot6 then
		slot13 = slot12 + slot11
		slot14 = slot12
	else
		slot13 = slot12
		slot14 = slot12 + slot11
	end

	slot15_1 = math.sqrt(2 * math.abs(slot33_0) * slot13)
	slot16 = slot0:managedTween(LeanTween.value, function ()
		if slot4_1 then
			slot4_1()
		end
	end, go(slot1_1), 0, slot2_1, slot2_1)

	slot16:setOnUpdate(System.Action_float(function (slot0)
		slot1_1.anchoredPosition = Vector2(slot7_1.x + slot9_1 * slot0 / slot2_1, slot7_1.y + slot10_1 * slot0 / slot2_1 + slot5_1 + slot15_1 * slot0 + 0.5 * slot33_0 * slot0 * slot0)
	end))
end

slot0_0.ballServe = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:ballParabolaMove(slot1, slot2, slot3, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot24_0, slot25_0)
	slot0:managedTween(LeanTween.move, nil, slot0.ballShadow, Vector3(slot3.x, slot3.y + slot23_0), slot2):setEase(LeanTweenType.linear)
end

slot0_0.ballUp2Up = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:ballParabolaMove(slot1, slot2, slot3, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot25_0, slot25_0)
	slot0:managedTween(LeanTween.move, nil, slot0.ballShadow, Vector3(slot3.x, slot3.y + slot23_0), slot2):setEase(LeanTweenType.linear)
end

slot0_0.ballUp2Hit = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:ballParabolaMove(slot1, slot2, {
		x = slot3.x,
		y = slot3.y
	}, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot25_0, slot26_0)
	slot0:managedTween(LeanTween.move, nil, slot0.ballShadow, Vector3(slot3.x, slot3.y + slot23_0), slot2):setEase(LeanTweenType.linear)
end

slot0_0.ballHit = function(slot0, slot1, slot2, slot3, slot4_1)
	slot3 = Vector2(slot3.x, slot3.y + slot25_0)

	slot0:managedTween(LeanTween.moveX, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot1, slot3.x, slot2):setEase(LeanTweenType.linear)
	slot0:managedTween(LeanTween.moveY, nil, slot1, slot3.y, slot2):setEase(LeanTweenType.linear)
	slot0:managedTween(LeanTween.move, nil, slot0.ballShadow, Vector3(slot3.x, slot3.y + slot23_0), slot2):setEase(LeanTweenType.linear)
end

slot0_0.charMove = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:managedTween(LeanTween.moveX, nil, slot1, slot3.x, slot2):setEase(LeanTweenType.easeOutQuad)
	slot0:managedTween(LeanTween.moveY, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot1, slot3.y, slot2):setEase(LeanTweenType.linear)
end

slot0_0.hitFly = function(slot0, slot1, slot2, slot3, slot4_1)
	slot0:ballParabolaMove(slot1, slot2, slot3, function ()
		if slot4_1 then
			slot4_1()
		end
	end, slot27_0, slot26_0)
	slot0:managedTween(LeanTween.move, nil, slot0.ballShadow, Vector3(slot3.x, slot3.y + slot23_0), slot2):setEase(LeanTweenType.linear)
end

slot0_0.startQTE = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6
	slot0_1:changeQTEBtnStatus(slot6_0)

	slot0_1.qte.anchoredPosition = {
		x = slot3.x,
		y = slot3.y + slot2
	}

	setActive(slot0_1.qte, true)
	setActive(slot0_1.qteCircles, true)
	setActive(slot0_1.result, false)
	setLocalScale(slot0_1.qteCircle, Vector3(1, 1, 1))

	slot5 = slot0_1.result
	slot5 = slot5:GetComponent(typeof(DftAniEvent))

	slot5:SetEndEvent(function (slot0)
		setActive(slot0_1.result, false)
	end)

	slot0_1.qteCallback = slot4
	slot6 = LeanTween.scale(slot0_1.qteCircle, Vector3(0, 0, 1), slot1)
	slot0_1.qteTween = slot6:setOnComplete(System.Action(function ()
		slot0_1:changeQTEBtnStatus(slot5_0)
		setImageSprite(slot0_1.result, slot0_1.resultTxt:Find("miss"):GetComponent(typeof(Image)).sprite, true)
		setActive(slot0_1.result, true)
		slot0_1:qteFail()

		slot0_1.isCutin = false

		setActive(slot0_1.qteCircles, false)
		existCall(slot0_1.qteCallback)

		slot0_1.qteCallback = nil
	end)).uniqueId
end

slot0_0.qteResult = function(slot0)
	local slot1
	if LeanTween.isTweening(slot0.qteTween) then
		LeanTween.cancel(slot0.qteTween, false)
	end

	slot1 = math.abs(slot0.qteCircle.localScale.x)

	setActive(slot0.result, true)

	slot0.isCutin = false

	if slot1 <= 0 or slot7_0 < slot1 then
		setImageSprite(slot0.result, slot0.resultTxt:Find("miss"):GetComponent(typeof(Image)).sprite, true)
		slot0:qteFail()
	elseif slot8_0 < slot1 then
		setImageSprite(slot0.result, slot0.resultTxt:Find("good"):GetComponent(typeof(Image)).sprite, true)
		slot0:qteSuccess()
	else
		setImageSprite(slot0.result, slot0.resultTxt:Find("perfect"):GetComponent(typeof(Image)).sprite, true)
		slot0:qteSuccess()

		if slot0.qteType == slot14_0 then
			slot0.isCutin = true
		else
			slot0.isCutin = false
		end
	end

	setActive(slot0.qteCircles, false)
	existCall(slot0.qteCallback)

	slot0.qteCallback = nil
end

slot34_0 = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot5_1
	slot5_1 = {
		_tf = slot1,
		spineAnim = slot2,
		skele = slot3,
		posTag = slot4_1
	}

	slot5_1.ctor = function(slot0)
		slot5_1._tf.anchoredPosition = slot0_1.anchoredPos[slot4_1]
	end

	slot5_1.setPosTag = function(slot0, slot1)
		slot5_1._tf.anchoredPosition = slot0_1.anchoredPos[slot1]
		slot5_1.posTag = slot1
	end

	slot5_1.getPosTag = function(slot0)
		return slot5_1.posTag
	end

	slot5_1.pauseSpine = function(slot0)
		slot5_1.skele.timeScale = 0
	end

	slot5_1.resumeSpine = function(slot0)
		slot5_1.skele.timeScale = 1
	end

	slot5_1.setActionOnce = function(slot0, slot1_2, slot2_2)
		slot5_1.spineAnim:SetActionCallBack(function (slot0)
			if slot0 == "action" then
				if slot1_2 == "chuanqiu" or slot1_2 == "dianqiu" then
					slot0_1:playEffect(slot0_1.upEffect, Vector2(slot5_1._tf.anchoredPosition.x, slot5_1._tf.anchoredPosition.y + slot25_0))
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot30_0)
				elseif slot1_2 == "kouqiu" then
					slot0_1:playEffect(slot0_1.hitEffect, Vector2(slot5_1._tf.anchoredPosition.x, slot5_1._tf.anchoredPosition.y + slot25_0 + slot26_0))
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot31_0)
				elseif slot1_2 == "faqiu" then
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot30_0)
					slot0_1:playEffect(slot0_1.upEffect, Vector2(slot5_1._tf.anchoredPosition.x, slot5_1._tf.anchoredPosition.y + slot24_0))
				end
			end

			if slot0 == "finish" then
				slot5_1.spineAnim:SetActionCallBack(nil)

				if slot2_2 then
					slot2_2()
				else
					slot5_1.spineAnim:SetAction("normal2", 0)
				end
			end
		end)
		slot5_1.spineAnim:SetAction(slot1_2, 0)
	end

	slot5_1.move = function(slot0, slot1_2, slot2_2, slot3, slot4_2)
		local slot5_2
		slot5_2 = function()
			slot5_1.spineAnim:SetAction("run", 0)

			slot5_1.posTag = slot2_2

			slot0_1:charMove(slot5_1._tf, slot1_2, slot0_1.anchoredPos[slot2_2], function ()
				if slot4_2 then
					slot4_2()
				else
					slot5_1.spineAnim:SetAction("normal2", 0)
				end
			end)
		end

		if slot3 then
			slot5_1:setActionOnce(slot3, function ()
				slot5_2()
			end)
		else
			slot5_2()
		end
	end

	slot5_1:ctor()

	return slot5_1
end

slot0_0.getRandomPos = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = math.random(0, 300)
	slot3 = math.random(0, 50)
	slot4 = slot0.orgPos[slot1]
	slot5 = slot4

	return (not string.find(slot1, "our") or {
		x = slot4.x + slot2 - 50,
		y = slot4.y + slot3 - 25
	}) and {
		x = slot4.x + slot2 - 250,
		y = slot4.y + slot3 - 25
	}
end

slot0_0.loadSpineChars = function(slot0)
	slot0:clearSpineChars()

	slot0.beginTeam = math.random(2)

	if slot0.beginTeam == slot3_0 then
		slot0.serveChar = "our" .. math.random(2)
	else
		slot0.serveChar = "enemy" .. math.random(2)
	end

	slot0:setBallPos()

	for slot4, slot5 in pairs(slot0.charNames) do
		slot0:loadOneSpineChar(slot4, slot0.serveChar)
	end
end

slot0_0.loadOneSpineChar = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if not slot0_1.charNames[slot1_1] then
		slot0_1.charNames[slot1_1] = false

		return
	end

	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()

	slot3 = PoolMgr.GetInstance()

	slot3:GetSpineChar(slot0_1.charNames[slot1_1], true, function (slot0)
		local slot1, slot2, slot3, slot4
		pg.UIMgr.GetInstance():LoadingOff()

		slot1 = ""

		if string.find(slot1_1, "our") then
			tf(slot0).localScale = Vector3(0.6, 0.6, 1)
			tf(slot0).localPosition = Vector3(-20, 0, 0)

			if string.find(slot1_1, "1") then
				slot1 = "our1"
			else
				slot1 = "our2"
			end
		else
			tf(slot0).localScale = Vector3(-0.6, 0.6, 1)
			tf(slot0).localPosition = Vector3(20, 0, 0)
			slot1 = string.find(slot1_1, "1") and "enemy1" or "enemy2"
		end

		slot0_1.charModels[slot1_1] = slot0
		slot2 = slot0:GetComponent("SpineAnimUI")
		slot3 = slot0:GetComponent("SkeletonGraphic")

		slot2:SetAction("normal2", 0)

		slot3.timeScale = 1
		slot4 = slot0_1._tf:Find("game_ui/char/" .. slot1_1)

		setParent(slot0, slot4)

		slot0_1.charactor[slot1_1] = slot34_0(slot0_1, slot4, slot2, slot3, slot1)

		if slot1_1 == slot2_1 then
			if slot0_1.beginTeam == slot3_0 then
				slot0_1.charactor[slot1_1]:setPosTag("our_serve")
			else
				slot0_1.charactor[slot1_1]:setPosTag("enemy_serve")
			end
		end
	end)
end

slot0_0.clearSpineChars = function(slot0)
	for slot4, slot5 in pairs(slot0.charModels) do
		if slot0.charModels[slot4] and slot0.charNames[slot4] then
			PoolMgr.GetInstance():ReturnSpineChar(slot0.charNames[slot4], slot0.charModels[slot4])
		end
	end

	slot0.charModels = {}
end

slot0_0.getCharWithTag = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.charactor) do
		if slot6:getPosTag() == slot1 then
			return slot5, slot6
		end
	end

	return nil
end

slot0_0.getAnotherChar = function(slot0, slot1)
	local slot2
	slot2 = ""

	if string.find(slot1, "our") then
		slot2 = slot1 == "our1" and "our2" or "our1"
	elseif string.find(slot1, "enemy") then
		slot2 = slot1 == "enemy1" and "enemy2" or "enemy1"
	end

	return slot2, slot0.charactor[slot2]
end

slot0_0.setBallPos = function(slot0)
	local slot1
	setActive(slot0.ball, true)

	slot1 = string.find(slot0.serveChar, "our") and "our_serve" or "enemy_serve"
	slot0.ball.anchoredPosition = {
		x = slot0.orgPos[slot1].x,
		y = slot0.orgPos[slot1].y + 300
	}
	slot0.ballShadow.anchoredPosition = Vector3(slot0.orgPos[slot1].x, slot0.orgPos[slot1].y, 0)

	slot0:managedTween(LeanTween.rotate, nil, slot0.ball, 360, 0.5):setLoopClamp()
end

slot0_0.resetChar = function(slot0)
	slot0:resetPos()

	for slot4, slot5 in pairs(slot0.charactor) do
		if LeanTween.isTweening(go(slot5._tf)) then
			LeanTween.cancel(go(slot5._tf))
		end
	end

	slot0.charactor.our1:setPosTag("our1")
	slot0.charactor.our2:setPosTag("our2")
	slot0.charactor.enemy1:setPosTag("enemy1")
	slot0.charactor.enemy2:setPosTag("enemy2")

	if slot0.beginTeam == slot3_0 then
		slot0.serveChar = "our" .. math.random(2)

		slot0.charactor[slot0.serveChar]:setPosTag("our_serve")
	else
		slot0.serveChar = "enemy" .. math.random(2)

		slot0.charactor[slot0.serveChar]:setPosTag("enemy_serve")
	end

	slot0:setBallPos()
end

slot0_0.charServeBall = function(slot0_1)
	local slot1_1
	slot0_1:managedTween(LeanTween.rotate, nil, slot0_1.ball, 360, 0.5):setLoopClamp()

	slot1_1 = string.find(slot0_1.serveChar, "our") and "our_serve" or "enemy_serve"

	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:managedTween(LeanTween.moveY, nil, slot0_1.ball, slot0_1.orgPos[slot1_1].y + slot24_0, 0.5):setEase(LeanTweenType.linear)
		slot0_1.charactor[slot0_1.serveChar]:setActionOnce("faqiu", function ()
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_1.charactor[slot0_1.serveChar]:move(1, slot0_1.serveChar)
			end, 0.2, nil)
		end)
	end, 0.5, nil)
end

slot0_0.charUpBall = function(slot0, slot1)
	local slot2, slot3_1
	slot2, slot3_1 = slot0:getCharWithTag(slot0.ballPosTag)

	if not slot3_1 then
		return
	end

	slot0.upChar = slot2
	slot0.hitChar = slot0:getAnotherChar(slot0.upChar)

	slot3_1:move(0.45, slot0.ballPosTag, nil, function ()
		slot3_1:setActionOnce("chuanqiu")
	end)
end

slot0_0.charHitBall = function(slot0)
	local slot1_1
	slot1_1 = slot0.charactor[slot0.hitChar]

	slot1_1:move(0.5, slot0.ballPosTag, nil, function ()
		slot1_1:setActionOnce("kouqiu")
	end)
end

slot0_0.showcutin = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8
	slot0_1:setBtnAvailable(false)
	slot0_1:pauseGame()
	setActive(slot0_1.cutin, true)

	slot2 = ""

	for slot6, slot7 in pairs(slot0_1.charNames) do
		if slot6 == slot0_1.hitChar then
			slot2 = slot7
		end
	end

	slot3, slot4, slot5 = ShipWordHelper.GetWordAndCV(slot2_0[slot0_1:getCharIndex(slot2)], "skill")
	slot6 = pg.CriMgr.GetInstance()

	slot6:PlaySoundEffect_V3(slot4)

	slot7 = slot0_1.gameUI

	setActive(slot7:Find("line"), true)

	slot7 = slot0_1.cutin

	setActive(slot7:Find("shatanpaiqiu_cutin"), false)

	slot7 = slot0_1.cutin

	setActive(slot7:Find("shatanpaiqiu_cutin"), true)

	slot8 = slot0_1.cutinPaints
	slot8 = slot8:Find(slot0_1:getCharIndex(slot2))

	setImageSprite(slot0_1.cutinPaint, slot8:GetComponent(typeof(Image)).sprite, true)

	slot6 = LeanTween.moveX(slot0_1.cutin, 0, 0.3)

	slot6:setOnComplete(System.Action(function ()
		LeanTween.delayedCall(1, System.Action(function ()
			local slot0, slot1
			slot1 = slot0_1.gameUI

			setActive(slot1:Find("line"), false)

			slot0 = LeanTween.moveX(slot0_1.cutin, -567, 0.3)

			slot0:setOnComplete(System.Action(function ()
				setActive(slot0_1.cutin, false)
				slot0_1:setBtnAvailable(true)
				slot0_1:resumeGame()

				if slot1_1 then
					slot1_1()
				end
			end))
		end))
	end))
end

slot0_0.showScoreCutin = function(slot0_1, slot1_1)
	local slot2, slot4
	slot0_1:setBtnAvailable(false)
	slot0_1:pauseGame()

	slot4 = slot0_1.scoreCutinNums
	slot4 = slot4:Find(slot0_1.ourScoreNum)

	setImageSprite(slot0_1.ourScoreCutin, slot4:GetComponent(typeof(Image)).sprite, true)

	slot4 = slot0_1.scoreCutinNums
	slot4 = slot4:Find(slot0_1.enemyScoreNum)

	setImageSprite(slot0_1.enemyScoreCutin, slot4:GetComponent(typeof(Image)).sprite, true)
	setActive(slot0_1.scoreCutin, true)
	setLocalScale(slot0_1.scoreCutin, Vector3(1, 0, 1))

	slot2 = LeanTween.scale(slot0_1.scoreCutin, Vector3(1, 1, 1), 0.2)

	slot2:setOnComplete(System.Action(function ()
		local slot0
		slot0 = slot0_1

		slot0:resetChar()
		LeanTween.delayedCall(0.6, System.Action(function ()
			local slot0
			slot0 = LeanTween.scale(slot0_1.scoreCutin, Vector3(1, 0, 1), 0.2)

			slot0:setOnComplete(System.Action(function ()
				setActive(slot0_1.scoreCutin, false)
				slot0_1:setBtnAvailable(true)
				slot0_1:resumeGame()

				if slot1_1 then
					slot1_1()
				end
			end))
		end))
	end))
end

slot0_0.updateScore = function(slot0_1)
	setText(slot0_1.ourScore, slot0_1.ourScoreNum)
	setText(slot0_1.enemyScore, slot0_1.enemyScoreNum)
	setActive(slot0_1.qte, false)

	if slot0_1.endScore <= slot0_1.ourScoreNum or slot0_1.endScore <= slot0_1.enemyScoreNum then
		slot0_1:endGame()
	else
		slot0_1:showScoreCutin(function ()
			slot0_1:startGame()
		end)
	end
end

slot0_0.endGame = function(slot0_1)
	local slot1, slot2, slot3
	setActive(slot0_1.winTag, slot0_1.ourScoreNum ~= slot0_1.enemyScoreNum)
	setActive(slot0_1.loseTag, slot0_1.ourScoreNum ~= slot0_1.enemyScoreNum)
	slot0_1:setBtnAvailable(false)

	slot0_1.isInGame = false

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.endUI)
	setActive(slot0_1.endUI, true)
	setActive(slot0_1.endFreeTitle, slot0_1.isFree)
	setActive(slot0_1.endDayTitle, not slot0_1.isFree)
	setImageSprite(slot0_1.endTitleDay, slot0_1.titleDays:Find(slot0_1.curDay):GetComponent(typeof(Image)).sprite, true)
	setImageSprite(slot0_1.endOurScore, slot0_1.endScoreNums:Find(slot0_1.ourScoreNum):GetComponent(typeof(Image)).sprite, true)
	setImageSprite(slot0_1.endEnemyScore, slot0_1.endScoreNums:Find(slot0_1.enemyScoreNum):GetComponent(typeof(Image)).sprite, true)

	slot1 = -20

	if slot0_1.enemyScoreNum < slot0_1.ourScoreNum then
		slot0_1.winTag.anchoredPosition = Vector3(-170, 200, 0)
		slot0_1.loseTag.anchoredPosition = Vector3(180, 200, 0)
		slot1 = -20
	else
		slot0_1.winTag.anchoredPosition = Vector3(170, 200, 0)
		slot0_1.loseTag.anchoredPosition = Vector3(-180, 200, 0)
		slot1 = 20
	end

	slot3 = slot0_1.winTag

	setActive(slot3:GetChild(0), false)

	slot3 = slot0_1.winTag

	setActive(slot3:GetChild(0), true)
	setLocalRotation(slot0_1.loseTag, Vector3(0, 0, 0))

	slot2 = LeanTween.rotateZ(go(slot0_1.loseTag), slot1, 0.2)

	slot2:setOnComplete(System.Action(function ()
		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:emit(BaseMiniGameMediator.MINI_GAME_SUCCESS, 0)
		end
	end))
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	local slot2, slot3, slot4, slot7, slot8
	if slot1.cmd == MiniGameOPCommand.CMD_COMPLETE then
		slot2 = slot0:GetMGHubData()
		slot3 = slot2.ultimate
		slot4 = slot2.usedtime
		slot5 = slot2:getConfig("reward_need")
		slot6 = slot0:GetMGHubData().count
		slot7 = pg.NewStoryMgr.GetInstance()
		slot8 = slot0.storylist[slot0:GetMGHubData().usedtime] and slot0.storylist[slot0:GetMGHubData().usedtime][1]
		slot8 = slot8 or nil

		if slot4 ~= 7 and slot8 and not slot7:IsPlayed(slot8) then
			slot7:Play(slot8)
		end

		if slot3 == 0 and slot5 <= slot4 then
			pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
				hubid = slot2.id,
				cmd = MiniGameOPCommand.CMD_ULTIMATE,
				args1 = {}
			})
		end
	elseif slot1.cmd == MiniGameOPCommand.CMD_ULTIMATE then
		slot2 = slot0.storylist[7][1] and slot0.storylist[7][1]
		slot2 = slot2 or nil
		slot3 = pg.NewStoryMgr.GetInstance()

		if slot2 and not slot3:IsPlayed(slot2) then
			slot3:Play(slot2)
		end
	end
end

slot0_0.pauseGame = function(slot0)
	slot0:pauseManagedTween()

	if slot0.qteTimer then
		slot0.qteTimer:Pause()
	end

	if slot0.qteTween and LeanTween.isTweening(slot0.qteTween) then
		LeanTween.pause(slot0.qteTween)
	end

	for slot4, slot5 in pairs(slot0.charactor) do
		slot5:pauseSpine()
	end
end

slot0_0.resumeGame = function(slot0)
	slot0:resumeManagedTween()

	if slot0.qteTimer then
		slot0.qteTimer:Resume()
	end

	if slot0.qteTween and LeanTween.isTweening(slot0.qteTween) then
		LeanTween.resume(slot0.qteTween)
	end

	for slot4, slot5 in pairs(slot0.charactor) do
		slot5:resumeSpine()
	end
end

slot0_0.clearTimer = function(slot0)
	if slot0.qteTimer then
		slot0.qteTimer:Stop()

		slot0.qteTimer = nil
	end

	if slot0.countTimer then
		slot0.countTimer:Stop()

		slot0.countTimer = nil
	end
end

slot0_0.changeQTEBtnStatus = function(slot0, slot1)
	slot0.qteBtnStatus = slot1
end

slot0_0.resetGameData = function(slot0)
	slot0.qteStatus = slot9_0
	slot0.qteType = slot12_0

	slot0:changeQTEBtnStatus(slot5_0)

	slot0.ballPosTag = ""
	slot0.isCutin = false
	slot0.cutin.anchoredPosition = {
		x = -567,
		y = 582
	}
	slot0.isScoreCutin = false

	setActive(slot0.scoreCutin, false)

	slot0.ourScoreNum = 0
	slot0.enemyScoreNum = 0

	setText(slot0.ourScore, slot0.ourScoreNum)
	setText(slot0.enemyScore, slot0.enemyScoreNum)
	setActive(slot0.qte, false)
	slot0:loadSpineChars()
end

slot0_0.exitGame = function(slot0)
	slot0.isInGame = false

	slot0:setBtnAvailable(true)
	slot0:resetGameAni()
end

slot0_0.resetGameAni = function(slot0)
	slot0:cleanManagedTween()

	if slot0.qteTween and LeanTween.isTweening(slot0.qteTween) then
		LeanTween.cancel(slot0.qteTween, false)
	end

	slot0:clearTimer()
end

slot0_0.willExit = function(slot0)
	slot0:clearSpineChars()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.selectUI, slot0._tf)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.endUI, slot0._tf)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.countTimeUI, slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isInGame then
		triggerButton(slot0.backBtn)
	elseif isActive(slot0.selectUI) then
		triggerButton(slot0.selectBackBtn)
	elseif isActive(slot0.mainUI) then
		triggerButton(slot0.returnBtn)
	end
end

return slot0_0
