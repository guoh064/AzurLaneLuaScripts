local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0
slot0_0 = class("Match3GameView", import("..BaseMiniGameView"))
slot1_0 = 6
slot2_0 = 7
slot3_0 = -405
slot4_0 = -275
slot5_0 = 135
slot6_0 = 110
slot7_0 = false
slot8_0 = 0.1
slot9_0 = 0
slot10_0 = 0.3
slot11_0 = 0.5
slot12_0 = 100
slot13_0 = 0.2
slot14_0 = 0.4
slot15_0 = 180
slot16_0 = 60
slot17_0 = 3
slot18_0 = 2
slot19_0 = 0.3
slot20_0 = 0.3
slot21_0 = 2.5
slot22_0 = "event:/ui/ddldaoshu2"
slot23_0 = "event:/ui/boat_drag"
slot24_0 = "event:/ui/break_out_full"
slot25_0 = "event:/ui/sx-good"
slot26_0 = "event:/ui/sx-perfect"
slot27_0 = "event:/ui/sx-jishu"
slot28_0 = "event:/ui/furnitrue_save"

slot0_0.getUIName = function(slot0)
	return "Match3GameUI"
end

slot0_0.getBGM = function(slot0)
	return "backyard"
end

slot0_0.init = function(slot0)
	slot0.matchEffect = slot0._tf:Find("effects/sanxiaoxiaoshi")
	slot0.goodEffect = slot0._tf:Find("effects/sanxiaoGood")
	slot0.greatEffect = slot0._tf:Find("effects/sanxiaoGreat")
	slot0.perfectEffect = slot0._tf:Find("effects/sanxiaoPerfect")
	slot0.hintEffect = slot0._tf:Find("effects/hint")
	slot0.selectedEffect = slot0._tf:Find("effects/selected")
	slot0.whitenMat = slot0._tf:Find("effects/whiten"):GetComponent("Image").material
	slot0.backBtn = slot0._tf:Find("button/back")
	slot0.mainPage = slot0._tf:Find("main")
	slot0.startBtn = slot0._tf:Find("main/start")
	slot0.helpBtn = slot0._tf:Find("main/rule")
	slot0.countdownPage = slot0._tf:Find("countdown")
	slot0.countdownAnim = slot0._tf:Find("countdown")
	slot0.gamePage = slot0._tf:Find("game")
	slot0.gameMask = slot0._tf:Find("game/mask")
	slot0.warning = slot0._tf:Find("game/warning")
	slot0.countdownTf = slot0._tf:Find("game/countdown")
	slot0.countdownText = slot0._tf:Find("game/countdown/Text")
	slot0.inf = slot0._tf:Find("game/countdown/inf")
	slot0.scoreText = slot0._tf:Find("game/score/Text")
	slot0.floatText = slot0._tf:Find("game/floatText")
	slot0.floatChar = {}
	slot0.pausePage = slot0._tf:Find("game/pause")
	slot0.pauseYes = slot0._tf:Find("game/pause/yes")
	slot0.pauseNo = slot0._tf:Find("game/pause/no")

	for slot4 = 0, 9 do
		slot0.floatChar[slot4] = slot0._tf:Find("game/floatText/" .. slot4)
	end

	slot0.tilesRoot = slot0._tf:Find("game/tiles")
	slot0.gameListener = slot0.tilesRoot:GetComponent("EventTriggerListener")
	slot0.longPressListener = slot0.tilesRoot:GetComponent("UILongPressTrigger")
	slot0.endPage = slot0._tf:Find("end")
	slot0.endBtn = slot0._tf:Find("end/end_btn")
	slot0.endScore = slot0._tf:Find("end/score/Text")
	slot0.newSign = slot0._tf:Find("end/score/Text/new")
	slot1 = slot0._tf
	slot0.bestScore = slot1:Find("end/highest/Text")
	slot0.tiles = {
		slot0._tf:Find("tiles/Akashi"),
		slot0._tf:Find("tiles/Ayanami"),
		slot0._tf:Find("tiles/Javelin"),
		slot0._tf:Find("tiles/Laffey"),
		slot0._tf:Find("tiles/Z23")
	}
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.mainPage) then
		slot0:emit(slot0_0.ON_BACK)
	elseif isActive(slot0.pausePage) then
		triggerButton(slot0.pauseNo)
	elseif isActive(slot0.gamePage) then
		slot0:pause()
	elseif isActive(slot0.endPage) and slot0.endBtn:GetComponent("Button").enabled then
		triggerButton(slot0.endBtn)
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot2_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		if slot7_0 then
			setActive(slot0_1.mainPage, false)
			setActive(slot0_1.gamePage, true)
			slot0_1:startGame()
		else
			slot0_1.mainPage:GetComponent("CanvasGroup").blocksRaycasts = false

			slot0_1:managedTween(LeanTween.value, function ()
				slot0_1.mainPage:GetComponent("CanvasGroup").alpha = 1
				slot0_1.mainPage:GetComponent("CanvasGroup").blocksRaycasts = true

				setActive(slot0_1.mainPage, false)
				setActive(slot0_1.countdownPage, true)
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot22_0)
			end, go(slot0_1.mainPage), 1, 0, slot20_0):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.mainPage:GetComponent("CanvasGroup").alpha = slot0
			end))
		end
	end)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("3match_tip")
		})
	end, SFX_PANEL)
	slot0_1.countdownAnim:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		setActive(slot0_1.countdownPage, false)
		setActive(slot0_1.gamePage, true)
		slot0_1:startGame()
	end)
	onButton(slot0_1, slot0_1.endBtn, function ()
		slot0_1.mainPage:GetComponent("CanvasGroup").blocksRaycasts = false

		slot0_1:managedTween(LeanTween.value, function ()
			slot0_1.mainPage:GetComponent("CanvasGroup").alpha = 1
			slot0_1.mainPage:GetComponent("CanvasGroup").blocksRaycasts = true
		end, go(slot0_1.endPage), 0, 1, slot20_0):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.mainPage:GetComponent("CanvasGroup").alpha = slot0
		end))
		setActive(slot0_1.mainPage, true)
		setActive(slot0_1.countdownPage, false)
		setActive(slot0_1.gamePage, false)
		setActive(slot0_1.endPage, false)
	end)
	onButton(slot0_1, slot0_1.pauseYes, function ()
		slot0_1:stopGame()
	end)
	onButton(slot0_1, slot0_1.pauseNo, function ()
		setActive(slot0_1.pausePage, false)
		slot0_1:resumeGame()
	end)

	slot2_1 = false

	slot0_1.gameListener:AddPointClickFunc(function (slot0, slot1)
		local slot3, slot4
		if slot2_1 then
			slot2_1 = false

			return
		end

		if slot0_1.updating then
			return
		end

		if not slot0_1.inGame then
			return
		end

		slot3, slot4 = slot0_1:pos2index(LuaHelper.ScreenToLocal(slot0_1.tilesRoot, slot1.position, GameObject.Find("UICamera"):GetComponent(typeof(Camera))))

		if slot0_1.selected then
			if slot0_1.selected == slot0_1.tileTfs[slot3][slot4] then
				slot0_1:unselect()
			elseif math.abs(slot3 - slot0_1.selectedIndex.i) + math.abs(slot4 - slot0_1.selectedIndex.j) == 1 then
				slot0_1:tryMoveTo({
					i = slot3,
					j = slot4
				})
			else
				slot0_1:select(slot3, slot4)
			end
		else
			slot0_1:select(slot3, slot4)
		end
	end)
	slot0_1.longPressListener.onLongPressed:AddListener(function ()
		local slot1, slot2
		if slot0_1.updating then
			return
		end

		if not slot0_1.inGame then
			return
		end

		slot1, slot2 = slot0_1:pos2index(LuaHelper.ScreenToLocal(slot0_1.tilesRoot, Input.mousePosition, GameObject.Find("UICamera"):GetComponent(typeof(Camera))))

		slot0_1:unselect()
		slot0_1:animate(slot1, slot2, true)
	end)
	slot0_1.gameListener:AddBeginDragFunc(function (slot0, slot1)
		local slot2, slot4, slot5
		if slot0_1.updating then
			return
		end

		if not slot0_1.inGame then
			return
		end

		slot2_1 = true
		slot2 = slot1.delta
		slot4, slot5 = slot0_1:pos2index(LuaHelper.ScreenToLocal(slot0_1.tilesRoot, slot1.position, GameObject.Find("UICamera"):GetComponent(typeof(Camera))))

		slot0_1:animate(slot4, slot5, false)
		slot0_1:unselect()

		slot0_1.selected = slot0_1.tileTfs[slot4][slot5]
		slot0_1.selectedIndex = {
			i = slot4,
			j = slot5
		}

		if math.abs(slot2.y) < math.abs(slot2.x) then
			slot4 = 0
			slot5 = slot2.x > 0 and 1 or -1
		else
			slot4 = slot2.y > 0 and 1 or -1
			slot5 = 0
		end

		slot0_1:tryMoveTo({
			i = slot0_1.selectedIndex.i + slot4,
			j = slot0_1.selectedIndex.j + slot5
		})
	end)
	setActive(slot0_1.mainPage, true)
	slot0_1:updateData()
end

slot0_0.updateData = function(slot0)
	local slot2
	slot0.infinite = slot0:GetMGHubData().count == 0
	slot2 = slot0:GetMGData():GetRuntimeData("elements")
	slot0.best = slot2 and slot2[1] or 0
end

slot0_0.index2pos = function(slot0, slot1, slot2)
	return Vector3.New(slot3_0 + (slot2 - 1) * slot5_0, slot4_0 + (slot1 - 1) * slot6_0)
end

slot0_0.pos2index = function(slot0, slot1)
	return math.ceil((slot1.y - (slot4_0 - slot6_0 / 2)) / slot6_0), math.ceil((slot1.x - (slot3_0 - slot5_0 / 2)) / slot5_0)
end

slot0_0.dropTime = function(slot0)
	return math.max(slot0 * slot8_0, slot9_0)
end

slot0_0.cancelHint = function(slot0)
	if slot0.hint then
		Destroy(slot0.hint)
		slot0.hint1:GetComponent("Animator"):SetBool("selected", false)
		slot0.hint2:GetComponent("Animator"):SetBool("selected", false)

		slot0.hint = nil
		slot0.hint1 = nil
		slot0.hint2 = nil
	end
end

slot29_0 = {
	{
		0,
		1
	},
	{
		0,
		-1
	},
	{
		-1,
		0
	},
	{
		1,
		0
	}
}

slot0_0.unselect = function(slot0)
	if slot0.selectedEffectTf then
		Destroy(slot0.selectedEffectTf)

		slot0.selectedEffectTf = nil
	end

	if slot0.selected then
		slot0:animate(slot0.selectedIndex.i, slot0.selectedIndex.j, false)

		slot0.selected = nil
		slot0.selectedIndex = nil

		slot0:reorderTiles()
	end
end

slot0_0.select = function(slot0, slot1, slot2)
	slot0:unselect()

	slot0.selected = slot0.tileTfs[slot1][slot2]
	slot0.selectedIndex = {
		i = slot1,
		j = slot2
	}
	slot0.selectedEffectTf = rtf(cloneTplTo(slot0.selectedEffect, slot0.tilesRoot))
	slot0.selectedEffectTf.anchoredPosition = slot0.selected.anchoredPosition

	slot0.selected:SetAsLastSibling()
	slot0:animate(slot1, slot2, true)
end

slot0_0.animate = function(slot0, slot1, slot2, slot3)
	local slot7, slot9
	if not slot0.tileTfs[slot1][slot2] then
		warning("bad position", slot1, slot2)
	end

	slot7 = slot3

	slot0.tileTfs[slot1][slot2]:GetComponent("Animator"):SetBool("selected", slot7)

	for slot7, slot8 in pairs(slot29_0) do
		slot9 = slot0.tileTfs[slot1 + slot8[1]][slot2 + slot8[2]]

		if slot9 then
			slot9:GetComponent("Animator"):SetBool("selected", slot3)
		end
	end

	if slot0.hint then
		slot0.hint1:GetComponent("Animator"):SetBool("selected", true)
		slot0.hint2:GetComponent("Animator"):SetBool("selected", true)
	end
end

slot0_0.tryMoveTo = function(slot0_1, slot1)
	local slot4
	if slot0_1.selectedIndex == nil then
		return
	end

	if slot0_1.hintTimer then
		slot0_1.hintTimer:Pause()
	end

	if not slot0_1.tileIndicies[slot1.i][slot1.j] then
		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot23_0)

	if slot0_1:moveValid(slot0_1.selectedIndex, slot1) then
		slot0_1:unselect()

		slot0_1.updating = true

		slot0_1:swap(slot0_1.selectedIndex, slot1)
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			if not slot0_1.inGame then
				return
			end

			slot0_1.combo = 0

			slot0_1:update()
		end, slot13_0, nil)
	else
		slot4 = slot0_1:index2pos(slot0_1.selectedIndex.i, slot0_1.selectedIndex.j)

		slot0_1:managedTween(LeanTween.move, nil, slot0_1.tileTfs[slot0_1.selectedIndex.i][slot0_1.selectedIndex.j], slot0_1:index2pos(slot1.i, slot1.j), slot13_0):setLoopPingPong(1)
		slot0_1:managedTween(LeanTween.move, nil, slot0_1.tileTfs[slot1.i][slot1.j], slot4, slot13_0):setLoopPingPong(1)

		slot0_1.updating = true

		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_1.updating = false

			slot0_1.hintTimer:Resume()
		end, slot13_0 * 2 + 0.1, nil)
		slot0_1:unselect()
	end
end

slot30_0 = {
	{
		{
			0,
			-2
		},
		{
			0,
			-1
		}
	},
	{
		{
			0,
			-1
		},
		{
			0,
			1
		}
	},
	{
		{
			0,
			1
		},
		{
			0,
			2
		}
	}
}

slot0_0.isConnected = function(slot0, slot1)
	local slot7, slot8, slot9
	for slot5, slot6 in pairs(slot30_0) do
		slot7, slot8, slot9 = nil
		slot7 = slot0.tileIndicies[slot1.i][slot1.j]
		slot9 = slot0.tileIndicies[slot1.i + slot6[2][1]][slot1.j + slot6[2][2]]

		if slot7 == slot0.tileIndicies[slot1.i + slot6[1][1]][slot1.j + slot6[1][2]] and slot7 == slot9 then
			return true
		end

		slot9 = slot0.tileIndicies[slot1.i + slot6[2][2]][slot1.j + slot6[2][1]]

		if slot7 == slot0.tileIndicies[slot1.i + slot6[1][2]][slot1.j + slot6[1][1]] and slot7 == slot9 then
			return true
		end
	end

	return false
end

slot0_0.moveValid = function(slot0, slot1, slot2)
	local slot7, slot8
	slot7 = slot0.tileIndicies[slot2.i][slot2.j]
	slot0.tileIndicies[slot2.i][slot2.j] = slot0.tileIndicies[slot1.i][slot1.j]
	slot0.tileIndicies[slot1.i][slot1.j] = slot7
	slot8 = slot0.tileIndicies[slot2.i][slot2.j]
	slot0.tileIndicies[slot2.i][slot2.j] = slot0.tileIndicies[slot1.i][slot1.j]
	slot0.tileIndicies[slot1.i][slot1.j] = slot8

	return slot0:isConnected(slot1) or slot0:isConnected(slot2)
end

slot0_0.moveTile = function(slot0, slot1, slot2, slot3)
	slot0:managedTween(LeanTween.move, nil, slot1, slot0:index2pos(slot2.i, slot2.j), slot3 or 0):setEase(LeanTweenType.easeInQuad)
end

slot0_0.swap = function(slot0, slot1, slot2)
	local slot9
	slot0:moveTile(slot0.tileTfs[slot1.i][slot1.j], slot2, slot13_0)
	slot0:moveTile(slot0.tileTfs[slot2.i][slot2.j], slot1, slot13_0)

	slot9 = slot0.tileTfs[slot2.i][slot2.j]
	slot0.tileTfs[slot2.i][slot2.j] = slot0.tileTfs[slot1.i][slot1.j]
	slot0.tileTfs[slot1.i][slot1.j] = slot9
	slot9 = slot0.tileIndicies[slot2.i][slot2.j]
	slot0.tileIndicies[slot2.i][slot2.j] = slot0.tileIndicies[slot1.i][slot1.j]
	slot0.tileIndicies[slot1.i][slot1.j] = slot9
end

slot0_0.formatTime = function(slot0, slot1)
	slot2 = math.floor(slot1 / 60)

	return slot2 .. ":" .. math.floor(slot1 - slot2 * 60)
end

dir2Angle = function(slot0)
	if slot0[1] == 1 then
		return -90
	elseif slot0[1] == -1 then
		return 90
	elseif slot0[2] == 1 then
		return 180
	elseif slot0[2] == -1 then
		return 0
	end
end

slot0_0.startGame = function(slot0_1)
	local slot2, slot3, slot1_1
	slot0_1:updateData()

	slot1_1 = Timer.New

	slot2 = function()
		slot0_1:managedTween(LeanTween.value, function ()
			slot0_1.gamePage:GetComponent("CanvasGroup").alpha = 1

			slot0_1:stopGame()
		end, go(slot0_1.gamePage), 1, 0, slot10_0):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.gamePage:GetComponent("CanvasGroup").alpha = slot0
		end))
		UpdateBeat:RemoveListener(slot0_1.handle)
	end

	slot3 = slot0_1.infinite and slot15_0
	slot1_1 = slot1_1(slot2, slot3 or slot16_0)
	slot0_1.handle = UpdateBeat:CreateListener(function ()
		setText(slot0_1.countdownText, math.floor(slot1_1.time))

		if slot1_1.time <= slot17_0 and not isActive(slot0_1.warning) then
			setActive(slot0_1.warning, true)
		end
	end, slot0_1)

	slot1_1:Start()
	UpdateBeat:AddListener(slot0_1.handle)

	slot0_1.timer = slot1_1

	setActive(slot0_1.inf, false)
	setActive(slot0_1.countdownText, true)

	slot0_1.tileIndicies = {}

	for slot5 = -1, slot1_0 + 2 do
		slot0_1.tileIndicies[slot5] = {}
	end

	slot0_1.tileTfs = {}

	for slot5 = -1, slot1_0 + 2 do
		slot0_1.tileTfs[slot5] = {}
	end

	slot0_1:fillTileIndicies()
	slot0_1:fillTiles(true)

	slot0_1.selected = nil
	slot0_1.updating = false
	slot0_1.score = 0
	slot0_1.combo = 0
	slot0_1.inGame = true

	setText(slot0_1.scoreText, slot0_1.score)

	slot0_1.hintFunc = function()
		local slot0, slot1, slot2, slot4
		if slot0_1.hint then
			return
		end

		slot0, slot1, slot2 = slot0_1:findMove()
		slot4 = rtf(cloneTplTo(slot0_1.hintEffect, slot0_1.tilesRoot))
		slot4.anchoredPosition = (slot0_1:index2pos(slot0, slot1) + slot0_1:index2pos(slot0 + slot2[1], slot1 + slot2[2])) / 2
		slot4.localEulerAngles = Vector3.New(0, 0, dir2Angle(slot2))
		slot0_1.hint = slot4
		slot0_1.hint1 = slot0_1.tileTfs[slot0][slot1]
		slot0_1.hint2 = slot0_1.tileTfs[slot0 + slot2[1]][slot1 + slot2[2]]

		slot0_1.hint1:GetComponent("Animator"):SetBool("selected", true)
		slot0_1.hint2:GetComponent("Animator"):SetBool("selected", true)
	end

	slot0_1.hintTimer = Timer.New(slot0_1.hintFunc, slot21_0)

	slot0_1.hintTimer:Start()
end

slot0_0.pauseGame = function(slot0)
	if slot0.timer then
		slot0.timer:Pause()
	end

	if slot0.hintTimer then
		slot0.hintTimer:Pause()
	end

	if slot0.warning then
		slot0.warning:GetComponent("Animator").enabled = false
	end

	slot0:pauseManagedTween()
end

slot0_0.pause = function(slot0)
	setActive(slot0.pausePage, true)
	slot0:pauseGame()
end

slot0_0.resumeGame = function(slot0)
	if slot0.timer then
		slot0.timer:Resume()
	end

	if slot0.hintTimer then
		slot0.hintTimer:Resume()
	end

	if slot0.warning then
		slot0.warning:GetComponent("Animator").enabled = true
	end

	slot0:resumeManagedTween()
end

slot0_0.fillTileIndicies = function(slot0)
	local slot1, slot10, slot11, slot12
	slot1 = {}

	for slot5 = -1, slot1_0 + 2 do
		slot1[slot5] = {}

		for slot9 = 1, slot2_0 do
			slot1[slot5][slot9] = slot0.tileIndicies[slot5][slot9]
		end
	end

	repeat
		slot0.tileIndicies = {}

		for slot5 = -1, slot1_0 + 2 do
			slot0.tileIndicies[slot5] = {}

			for slot9 = 1, slot2_0 do
				slot0.tileIndicies[slot5][slot9] = slot1[slot5][slot9]
			end
		end

		for slot5 = 1, slot1_0 do
			for slot9 = 1, slot2_0 do
				if not slot0.tileIndicies[slot5][slot9] then
					slot10, slot11 = nil

					if slot0.tileIndicies[slot5 - 1][slot9] and slot0.tileIndicies[slot5 - 1][slot9] == slot0.tileIndicies[slot5 - 2][slot9] then
						slot10 = slot0.tileIndicies[slot5 - 1][slot9]
					end

					if slot0.tileIndicies[slot5][slot9 - 1] and slot0.tileIndicies[slot5][slot9 - 1] == slot0.tileIndicies[slot5][slot9 - 2] then
						slot11 = slot0.tileIndicies[slot5][slot9 - 2]
					end

					slot12 = math.random(1, #slot0.tiles)

					while slot12 == slot10 or slot12 == slot11 do
						slot12 = math.random(1, #slot0.tiles)
					end

					slot0.tileIndicies[slot5][slot9] = slot12
				end
			end
		end
	until slot0:findMove()
end

slot0_0.reorderTiles = function(slot0)
	for slot4 = 1, slot1_0 do
		for slot8 = 1, slot2_0 do
			if slot0.tileTfs[slot4][slot8] then
				slot0.tileTfs[slot4][slot8]:SetAsFirstSibling()
			end
		end
	end
end

slot0_0.fillTiles = function(slot0, slot1)
	local slot2, slot7, slot12
	slot2 = 0

	for slot6 = 1, slot2_0 do
		slot7 = 0

		for slot11 = slot1_0, 1, -1 do
			if not slot0.tileTfs[slot11][slot6] then
				slot7 = slot7 + 1
			end
		end

		slot2 = math.max(slot7, slot2)

		for slot11 = 1, slot1_0 do
			if not slot0.tileTfs[slot11][slot6] then
				slot12 = rtf(cloneTplTo(slot0.tiles[slot0.tileIndicies[slot11][slot6]], slot0.tilesRoot))

				if slot1 then
					slot12.anchoredPosition = slot0:index2pos(slot11, slot6)
				else
					slot12.anchoredPosition = slot0:index2pos(slot11 + slot7, slot6)

					slot0:moveTile(slot12, {
						i = slot11,
						j = slot6
					}, slot0.dropTime(slot7))
				end

				slot0.tileTfs[slot11][slot6] = slot12
			end
		end
	end

	slot0:reorderTiles()

	return slot2
end

slot31_0 = {
	{
		{
			-1,
			-2
		},
		{
			-1,
			-1
		}
	},
	{
		{
			-1,
			-1
		},
		{
			-1,
			1
		}
	},
	{
		{
			-1,
			1
		},
		{
			-1,
			2
		}
	}
}

slot0_0.findMove = function(slot0)
	local slot9, slot10, slot11
	for slot4 = 1, slot1_0 do
		for slot8 = 1, slot2_0 do
			slot9 = slot0.tileIndicies[slot4][slot8]
			slot10, slot11 = nil

			for slot15, slot16 in pairs(slot31_0) do
				slot11 = slot0.tileIndicies[slot4 + slot16[2][1]][slot8 + slot16[2][2]]

				if slot9 == slot0.tileIndicies[slot4 + slot16[1][1]][slot8 + slot16[1][2]] and slot9 == slot11 then
					return slot4, slot8, {
						-1,
						0
					}
				end

				slot11 = slot0.tileIndicies[slot4 - slot16[2][1]][slot8 - slot16[2][2]]

				if slot9 == slot0.tileIndicies[slot4 - slot16[1][1]][slot8 - slot16[1][2]] and slot9 == slot11 then
					return slot4, slot8, {
						1,
						0
					}
				end

				slot11 = slot0.tileIndicies[slot4 - slot16[2][2]][slot8 + slot16[2][1]]

				if slot9 == slot0.tileIndicies[slot4 - slot16[1][2]][slot8 + slot16[1][1]] and slot9 == slot11 then
					return slot4, slot8, {
						0,
						-1
					}
				end

				slot11 = slot0.tileIndicies[slot4 + slot16[2][2]][slot8 - slot16[2][1]]

				if slot9 == slot0.tileIndicies[slot4 + slot16[1][2]][slot8 - slot16[1][1]] and slot9 == slot11 then
					return slot4, slot8, {
						0,
						1
					}
				end
			end
		end
	end
end

slot0_0.stopGame = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8
	slot0_1.inGame = false

	setActive(slot0_1.warning, false)
	slot0_1.hintTimer:Reset(slot0_1.hintFunc, 5)
	slot0_1.hintTimer:Stop()
	slot0_1:cleanManagedTween(true)
	slot0_1:cancelHint()

	if slot0_1.timer then
		slot0_1.timer:Pause()
	end

	if slot0_1.handle then
		UpdateBeat:RemoveListener(slot0_1.handle)
	end

	for slot4 = 1, slot1_0 do
		for slot8 = 1, slot2_0 do
			if slot0_1.tileTfs[slot4][slot8] then
				Destroy(slot0_1.tileTfs[slot4][slot8])
			end
		end
	end

	if slot0_1.selectedEffectTf then
		Destroy(slot0_1.selectedEffectTf)

		slot0_1.selectedEffectTf = nil
	end

	setText(slot0_1.bestScore, math.max(slot0_1.best, slot0_1.score))
	setActive(slot0_1.gamePage, false)
	setActive(slot0_1.pausePage, false)
	setActive(slot0_1.endBtn, false)
	setActive(slot0_1.endPage, true)

	if slot0_1.score > 0 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot27_0)
	end

	setActive(slot0_1.newSign, false)
	setText(slot0_1.endScore, 0)

	slot2 = slot0_1
	slot1 = slot0_1.managedTween
	slot3 = LeanTween.value

	slot4 = function()
		setActive(slot0_1.newSign, slot0_1.best < slot0_1.score)
		setActive(slot0_1.endBtn, true)
		setImageAlpha(slot0_1.endBtn, 0)

		slot0_1.endBtn:GetComponent("Button").enabled = false

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot28_0)
		slot0_1:managedTween(LeanTween.value, function ()
			slot0_1.endBtn:GetComponent("Button").enabled = true

			if slot0_1.infinite or slot0_1.timer and slot0_1.timer.time <= 0 then
				if not slot0_1.infinite then
					slot0_1:SendSuccess(0)
				end

				if slot0_1.best < slot0_1.score then
					slot0_1:StoreDataToServer({
						slot0_1.score
					})
				end
			end

			slot0_1.timer = nil
		end, go(slot0_1.endBtn), 0, 1, slot19_0):setOnUpdate(System.Action_float(function (slot0)
			setImageAlpha(slot0_1.endBtn, slot0)
		end))
	end

	slot5 = go(slot0_1.endScore)
	slot6 = 0
	slot7 = slot0_1.score
	slot8 = slot0_1.score > 0 and slot18_0

	slot1(slot2, slot3, slot4, slot5, slot6, slot7, slot8 or 0):setOnUpdate(System.Action_float(function (slot0)
		setText(slot0_1.endScore, math.floor(slot0))
	end))
end

slot0_0.formatScore = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	while slot2 > 0 do
		table.insert(slot3, math.fmod(slot2, 10))

		slot2 = math.floor(slot2 / 10)
	end

	for slot7 = #slot3, 1, -1 do
		cloneTplTo(slot0.floatChar[slot3[slot7]], slot1)
	end
end

slot0_0.update = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1.hintTimer:Stop()

	slot1 = true
	slot0_1.updating = true
	slot2 = slot0_1:tryMatch()

	if next(slot2) ~= nil then
		slot0_1:cancelHint()

		slot1 = false
		slot0_1.combo = slot0_1.combo + 1

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot24_0)

		slot3 = nil

		for slot7, slot8 in pairs(slot2) do
			local slot9_1, slot10_1
			slot3 = #slot8 == 3 and 30 * slot0_1.combo or #slot8 == 4 and 60 * slot0_1.combo or 20 * #slot8 * slot0_1.combo
			slot0_1.score = slot0_1.score + slot3

			setText(slot0_1.scoreText, slot0_1.score)

			slot9_1 = Vector2.zero

			_.each(slot8, function (slot0)
				local slot2
				slot0_1.tileIndicies[slot0[1]][slot0[2]] = nil

				if slot0_1.tileTfs[slot0[1]][slot0[2]] then
					local slot1_2, slot3_2
					slot1_2 = slot0_1.tileTfs[slot0[1]][slot0[2]]
					slot9_1 = slot9_1 + slot1_2.anchoredPosition
					slot1_2:GetComponent("Image").material = slot0_1.whitenMat
					slot2 = slot1_2.localPosition
					slot2.z = -50
					slot3_2 = cloneTplTo(slot0_1.matchEffect, slot0_1.tilesRoot)
					slot3_2.localPosition = slot2

					slot0_1:managedTween(LeanTween.value, function ()
						Destroy(slot1_2)
						Destroy(slot3_2)
					end, go(slot1_2), 1, 0, slot10_0):setOnUpdate(System.Action_float(function (slot0)
						setImageAlpha(slot1_2, slot0)
						setLocalScale(slot1_2, Vector3.one * slot0 * 2.7)
					end))
				end

				slot0_1.tileTfs[slot0[1]][slot0[2]] = nil
			end)

			slot9_1 = slot9_1 / #slot8
			slot10_1 = rtf(cloneTplTo(slot0_1.floatText, slot0_1.tilesRoot))
			slot10_1.anchoredPosition = slot9_1

			slot0_1:formatScore(slot10_1, slot3)
			slot0_1:managedTween(LeanTween.moveY, function ()
				Destroy(slot10_1)
			end, slot10_1, slot9_1.y + slot12_0, slot11_0)
		end

		slot0_1:managedTween(LeanTween.delayedCall, function ()
			local slot0, slot1, slot2, slot3, slot4, slot9, slot10
			if not slot0_1.inGame then
				return
			end

			slot0 = 0

			for slot4 = 1, slot1_0 do
				for slot8 = 1, slot2_0 do
					if slot0_1.tileIndicies[slot4][slot8] then
						slot9 = slot4

						for slot13 = slot4, 1, -1 do
							if slot0_1.tileIndicies[slot13 - 1][slot8] or slot13 == 1 then
								slot9 = slot13

								break
							end
						end

						if slot9 ~= slot4 then
							slot10 = slot4 - slot9
							slot0 = math.max(slot10, slot0)

							slot0_1:moveTile(slot0_1.tileTfs[slot4][slot8], {
								i = slot9,
								j = slot8
							}, slot0_1.dropTime(slot10))

							slot0_1.tileTfs[slot9][slot8] = slot0_1.tileTfs[slot4][slot8]
							slot0_1.tileIndicies[slot9][slot8] = slot0_1.tileIndicies[slot4][slot8]
							slot0_1.tileTfs[slot4][slot8] = nil
							slot0_1.tileIndicies[slot4][slot8] = nil
						end
					end
				end
			end

			slot0_1:fillTileIndicies()

			slot1 = slot0_1:tryMatch()

			if slot0_1.combo > 1 and next(slot1) == nil then
				local slot2_2
				slot2_2 = nil
				slot3 = Vector3.New(0, 0, -50)

				if slot0_1.combo == 2 then
					slot2_2 = cloneTplTo(slot0_1.goodEffect, slot0_1.tilesRoot)

					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot25_0)
				elseif slot0_1.combo == 3 then
					slot2_2 = cloneTplTo(slot0_1.greatEffect, slot0_1.tilesRoot)

					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot25_0)
				else
					slot2_2 = cloneTplTo(slot0_1.perfectEffect, slot0_1.tilesRoot)

					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot26_0)
				end

				slot2_2.localPosition = slot3
				slot4 = slot0_1

				slot4:managedTween(LeanTween.delayedCall, function ()
					Destroy(slot2_2)
				end, slot14_0, nil)
			end

			slot3 = slot0_1
			slot2 = slot0_1

			slot2:managedTween(LeanTween.delayedCall, function ()
				if not slot0_1.inGame then
					return
				end

				slot0_1:update()
			end, math.max(slot14_0, slot0_1.dropTime(math.max(slot3:fillTiles(), slot0))), nil)
		end, slot10_0, nil)
	end

	if slot0_1.inGame then
		slot0_1.hintTimer:Reset(slot0_1.hintFunc, slot21_0)
		slot0_1.hintTimer:Start()
	end

	slot0_1.updating = not slot1
end

slot0_0.tryMatch = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, slot1_0 do
		slot1[slot5] = {}
	end

	return slot0:bfs(slot1)
end

slot0_0.bfs = function(slot0, slot1)
	local slot2, slot11, slot12, slot13, slot14, slot15, slot21, slot22
	slot2 = {}

	for slot6 = 1, slot1_0 do
		for slot10 = 1, slot2_0 do
			if not slot1[slot6][slot10] then
				if not slot0:isConnected({
					i = slot6,
					j = slot10
				}) then
					slot1[slot6][slot10] = true
				else
					slot11 = {
						{
							slot6,
							slot10
						}
					}
					slot12 = {
						{
							slot6,
							slot10
						}
					}
					slot13 = slot0.tileIndicies[slot6][slot10]

					while next(slot11) ~= nil do
						slot14, slot15 = unpack(table.remove(slot11))
						slot1[slot14][slot15] = true

						for slot19, slot20 in pairs(slot29_0) do
							slot21 = slot14 + slot20[1]
							slot22 = slot15 + slot20[2]

							if slot0.tileIndicies[slot21][slot22] and not slot1[slot21][slot22] and slot0.tileIndicies[slot21][slot22] == slot13 and slot0:isConnected({
								i = slot21,
								j = slot22
							}) then
								table.insert(slot11, {
									slot21,
									slot22
								})
								table.insert(slot12, {
									slot21,
									slot22
								})
							end
						end
					end

					if #slot12 >= 3 then
						table.insert(slot2, slot12)
					end
				end
			end
		end
	end

	return slot2
end

return slot0_0
