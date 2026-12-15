local slot0_0
slot0_0 = class("HoloLiveLinkGameView", import("..BaseMiniGameView"))
slot0_0.MAX_ROW = 6
slot0_0.MAX_COLUMN = 11
slot0_0.COUNT_DOWN = 3
slot0_0.RESET_CD = 5
slot0_0.GAME_STATE_BEGIN = 0
slot0_0.GAME_STATE_GAMING = 1
slot0_0.GAME_STATE_END = 2
slot0_0.CARD_STATE_NORMAL = 0
slot0_0.CARD_STATE_LINKED = 1
slot0_0.CARD_STATE_BLANK = 2
slot0_0.NAME_TO_INDEX = {
	mio = 4,
	shion = 5,
	aqua = 2,
	fubuki = 0,
	Purifier = 8,
	Kawakaze = 7,
	matsuri = 1,
	sora = 6,
	ayame = 3
}

slot0_0.getUIName = function(slot0)
	return "HoloLiveLinkGameUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0.miniGameData = slot0:GetMGData()
	slot0.linkGameID = slot0.miniGameData:GetRuntimeData("curLinkGameID")
	slot0.bestScoreTable = slot0.miniGameData:GetRuntimeData("elements")

	if #slot0.bestScoreTable == 0 then
		slot0.bestScoreTable = {
			0,
			0,
			0,
			0,
			0,
			0,
			0,
			0
		}

		slot0.miniGameData:SetRuntimeData("elements", slot0.bestScoreTable)
	end

	setText(slot0.bestTxt, slot0:FormatRecordTime(slot0.bestScoreTable[slot0.linkGameID]))
	slot0:SetState(slot0_0.GAME_STATE_BEGIN)
end

slot0_0.OnSendMiniGameOPDone = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.backBtn)
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.countDown))

	for slot4 = 0, slot0.layout.childCount - 1 do
		LeanTween.cancel(go(slot0.layout:GetChild(slot4)))
	end

	if slot0.countTimer then
		slot0.countTimer:Stop()

		slot0.countTimer = nil
	end
end

slot0_0.initData = function(slot0)
end

slot0_0.findUI = function(slot0)
	slot0.backBtn = slot0._tf:Find("ForNotchPanel/BackBtn")
	slot0.helpBtn = slot0._tf:Find("ForNotchPanel/HelpBtn")
	slot0.resetBtn = slot0._tf:Find("ResetBtn")
	slot0.timeTxt = slot0._tf:Find("ForNotchPanel/CurTime/Text")
	slot0.bestTxt = slot0._tf:Find("ForNotchPanel/BestTime/Text")
	slot0.layout = slot0._tf:Find("card_con/layout")
	slot0.item = slot0.layout:Find("card")
	slot0.bottom = slot0._tf:Find("card_con/bottom")
	slot0.line = slot0.bottom:Find("card")
	slot0.countDown = slot0._tf:Find("count_down")
	slot0.resource = slot0._tf:Find("resource")
	slot0.resultPanel = slot0._tf:Find("ResultPanel")
	slot0.resultPanelBG = slot0.resultPanel:Find("BG")
	slot1 = slot0.resultPanel:Find("Result")
	slot0.resultNewImg = slot1:Find("NewImg")
	slot0.resultTimeText = slot1:Find("TimeText")
	slot0.resultRestartBtn = slot1:Find("RestartBtn")
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.hololive_lianliankan.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resultPanelBG, function ()
		slot0_1:showResultPanel(false)
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.resultRestartBtn, function ()
		slot0_1:showResultPanel(false)
		slot0_1:SetState(slot0_0.GAME_STATE_BEGIN)
	end, SFX_PANEL)
end

slot0_0.showResultPanel = function(slot0, slot1)
	if not slot1 then
		SetActive(slot0.resultPanel, false)

		return
	end

	setText(slot0.resultTimeText, slot0:FormatRecordTime(slot0.lastRecord))
	SetActive(slot0.resultPanel, true)
end

slot0_0.playStory = function(slot0_1)
	local slot2, slot3, slot4
	slot2 = slot0_1.miniGameData:GetConfigCsvLine(slot0_1.linkGameID).story

	if slot2 == "" then
		slot0_1:showResultPanel(true)
	else
		slot3 = slot2[1]
		slot4 = pg.NewStoryMgr.GetInstance()

		if not slot4:IsPlayed(slot3) then
			slot4:Play(slot3, function ()
				slot0_1:showResultPanel(true)
			end)
		end
	end
end

slot0_0.SetState = function(slot0, slot1)
	if slot0.state ~= slot1 then
		slot0.state = slot1

		if slot1 == slot0_0.GAME_STATE_BEGIN then
			slot0:GameBegin()
		elseif slot1 == slot0_0.GAME_STATE_GAMING then
			slot0:GameLoop()
		elseif slot1 == slot0_0.GAME_STATE_END then
			slot0:GameEnd()
		end
	end
end

slot0_0.GameBegin = function(slot0_1)
	local slot1, slot2, slot5, slot6, slot3_1, slot4_1
	slot0_1.cards = {}
	slot1 = slot0_1:setIconList()
	slot2 = 0

	while #slot1 > 0 do
		slot3_1 = math.clamp(math.floor(math.random() * #slot1 + 1), 1, #slot1)
		slot4_1 = math.floor(slot2 / (slot0_0.MAX_COLUMN - 2)) + 1
		slot5 = slot2 % (slot0_0.MAX_COLUMN - 2) + 1
		slot0_1.cards[slot4_1] = slot0_1.cards[slot4_1] or {}
		slot0_1.cards[slot4_1][slot5] = {
			row = slot4_1,
			column = slot5,
			id = slot1[slot3_1],
			state = slot0_0.CARD_STATE_NORMAL
		}

		table.remove(slot1, slot3_1)

		slot2 = slot2 + 1
	end

	for slot6 = 0, slot0_0.MAX_ROW - 1 do
		for slot10 = 0, slot0_0.MAX_COLUMN - 1 do
			slot0_1.cards[slot6] = slot0_1.cards[slot6] or {}
			slot0_1.cards[slot6][slot10] = slot0_1.cards[slot6][slot10] or {
				row = slot6,
				column = slot10,
				state = slot0_0.CARD_STATE_BLANK
			}
		end
	end

	slot0_1.list = UIItemList.New(slot0_1.layout, slot0_1.item)

	slot0_1.list:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = math.floor(slot1 / slot0_0.MAX_COLUMN)
			slot4 = slot1 % slot0_0.MAX_COLUMN
			slot5 = slot0_1.cards[slot3][slot4]
			slot2.name = slot3 .. "_" .. slot4
			slot2.localScale = Vector3.one

			setActive(slot2:Find("display"), slot5.state == slot0_0.CARD_STATE_NORMAL)

			if slot5.state == slot0_0.CARD_STATE_NORMAL then
				setImageSprite(slot2:Find("display/icon"), getImageSprite(slot0_1.resource:GetChild(slot5.id)))
				setActive(slot2:Find("display/selected"), false)

				slot7 = GetComponent(slot2, typeof(Animator))
				slot7.enabled = true

				slot7:SetBool("AniSwitch", false)
			end
		end
	end)
	slot0_1.list:align(slot0_0.MAX_ROW * slot0_0.MAX_COLUMN)

	slot0_1.llist = UIItemList.New(slot0_1.bottom, slot0_1.line)

	slot0_1.llist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("lines")

			for slot7 = 0, slot3.childCount - 1 do
				setActive(slot3:GetChild(slot7), false)
			end
		end
	end)
	slot0_1.llist:align(slot0_0.MAX_ROW * slot0_0.MAX_COLUMN)

	slot6 = slot0_1

	setText(slot0_1.timeTxt, slot0_1.FormatRecordTime(slot6, 0))
	setActive(slot0_1.countDown, true)

	for slot6 = 0, slot0_1.countDown.childCount - 1 do
		setActive(slot0_1.countDown:GetChild(slot6), false)
	end

	slot3_1 = 0
	slot4_1 = slot0_1.countDown:GetChild(slot3_1)

	setActive(slot4_1, true)
	setImageAlpha(slot4_1, 0)
	LeanTween.value(go(slot0_1.countDown), 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0 = math.min(slot0 / 0.3, 1)

		setImageAlpha(slot4_1, slot0)
		setLocalScale(slot4_1, {
			x = (1 - slot0) * 2 + 1,
			y = (1 - slot0) * 2 + 1
		})
	end)):setOnComplete(System.Action(function ()
		setActive(slot4_1, false)

		slot3_1 = slot3_1 + 1

		if slot3_1 < slot0_1.countDown.childCount then
			slot4_1 = slot0_1.countDown:GetChild(slot3_1)

			setActive(slot4_1, true)
			setImageAlpha(slot4_1, 0)
		else
			setActive(slot0_1.countDown, false)
			slot0_1:SetState(slot0_0.GAME_STATE_GAMING)
		end
	end)):setRepeat(4):setLoopType(LeanTweenType.punch):setOnCompleteOnRepeat(true):setEase(LeanTweenType.easeOutSine)
end

slot0_0.GameLoop = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot1_1 = function(slot0)
		local slot1, slot2, slot7, slot8, slot9, slot10, slot11
		slot1 = 0
		slot2 = 0

		for slot6 = 1, #slot0 - 1 do
			slot7 = slot0[slot6]
			slot8 = slot0[slot6 + 1]
			slot9 = slot8.row - slot7.row
			slot10 = slot8.column - slot7.column
			slot11 = slot0_1.bottom:GetChild(slot7.row * slot0_0.MAX_COLUMN + slot7.column):Find("lines")

			for slot15 = 0, slot11.childCount - 1 do
				setActive(slot11:GetChild(slot15), false)
			end

			if slot9 ~= 0 then
				setActive(slot11:Find("y" .. slot9), true)
			elseif slot10 ~= 0 then
				setActive(slot11:Find("x" .. slot10), true)
			end
		end
	end

	slot2_1 = function(slot0)
		local slot5, slot7
		for slot4 = 1, #slot0 - 1 do
			slot5 = slot0[slot4]
			slot7 = slot0_1.bottom:GetChild(slot5.row * slot0_0.MAX_COLUMN + slot5.column):Find("lines")

			for slot11 = 0, slot7.childCount - 1 do
				setActive(slot7:GetChild(slot11), false)
			end
		end
	end

	slot3_1, slot4_1, slot5_1 = nil
	slot6_1 = slot0_1.list

	slot6_1:each(function (slot0_2, slot1_2)
		onButton(slot0_1, slot1_2:Find("display/icon"), function ()
			local slot2, slot4, slot5, slot6, slot7, slot8, slot9
			slot2 = slot0_1.cards[math.floor(slot0_2 / slot0_0.MAX_COLUMN)][slot0_2 % slot0_0.MAX_COLUMN]

			if slot2.state ~= slot0_0.CARD_STATE_NORMAL then
				return
			elseif not slot3_1 then
				slot3_1 = slot2
				slot4_1 = slot1_2

				setActive(slot1_2:Find("display/selected"), true)
			elseif slot5_1 then
				return
			elseif slot3_1 == slot2 then
				setActive(slot1_2:Find("display/selected"), false)

				slot4_1 = nil
				slot3_1 = nil
			elseif slot3_1.id ~= slot2.id then
				setActive(slot4_1:Find("display/selected"), false)

				slot4_1 = nil
				slot3_1 = nil
			else
				local slot3_3
				slot3_3 = slot0_1:LinkLink(slot3_1, slot2)

				if not slot3_3 then
					setActive(slot4_1:Find("display/selected"), false)

					slot4_1 = nil
					slot3_1 = nil
				else
					slot2.state = slot0_0.CARD_STATE_LINKED
					slot3_1.state = slot0_0.CARD_STATE_LINKED
					slot5 = slot1_2

					setActive(slot5:Find("display/selected"), true)
					slot1_1(slot3_3)

					slot5_1 = true
					slot4 = slot1_2
					slot5 = slot4_1
					slot6 = GetComponent(slot4, typeof(Animator))
					slot7 = GetComponent(slot5, typeof(Animator))
					slot8 = GetComponent(slot4, "DftAniEvent")
					slot9 = GetComponent(slot5, "DftAniEvent")

					slot6:SetBool("AniSwitch", true)
					slot7:SetBool("AniSwitch", true)
					slot9:SetEndEvent(function (slot0)
						local slot1
						slot2_1(slot3_3)

						slot5_1 = false
						slot4_1 = nil
						slot3_1 = nil
						slot1 = true

						for slot5 = 0, slot0_0.MAX_ROW - 1 do
							for slot9 = 0, slot0_0.MAX_COLUMN - 1 do
								if slot0_1.cards[slot5][slot9].state == slot0_0.CARD_STATE_NORMAL then
									slot1 = false

									break
								end
							end
						end

						if slot1 then
							slot0_1:SetState(slot0_0.GAME_STATE_END)
						end
					end)
				end
			end
		end, SFX_PANEL)
	end)

	if IsUnityEditor and AUTO_LINKLINK then
		setActive(slot0_1.helpBtn, true)
		onButton(slot0_1, slot0_1.helpBtn, function ()
			local slot8, slot10, slot19, slot21
			slot3_1 = nil
			slot4_1 = nil

			for slot3 = 0, slot0_0.MAX_ROW - 1 do
				for slot7 = 0, slot0_0.MAX_COLUMN - 1 do
					slot8 = slot0_1.cards[slot3][slot7]
					slot10 = slot0_1.layout:GetChild(slot8.row * slot0_0.MAX_COLUMN + slot8.column)

					if slot8.state == slot0_0.CARD_STATE_NORMAL then
						for slot14 = 0, slot0_0.MAX_ROW - 1 do
							for slot18 = 0, slot0_0.MAX_COLUMN - 1 do
								if slot3 ~= slot14 or slot7 ~= slot18 then
									slot19 = slot0_1.cards[slot14][slot18]
									slot21 = slot0_1.layout:GetChild(slot19.row * slot0_0.MAX_COLUMN + slot19.column)

									if slot8.id == slot19.id then
										triggerButton(slot10:Find("display/icon"))
										triggerButton(slot21:Find("display/icon"))

										if slot5_1 then
											Timer.New(function ()
												triggerButton(slot0_1.helpBtn)
											end, 0.4, 1):Start()

											return
										end
									end
								end
							end
						end
					end
				end
			end
		end)
	end

	slot6_1 = 0

	onButton(slot0_1, slot0_1.resetBtn, function ()
		local slot0, slot1, slot2, slot3, slot10
		if slot0_1.state ~= slot0_0.GAME_STATE_GAMING then
			return
		elseif Time.realtimeSinceStartup - slot6_1 < slot0_0.RESET_CD then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_wait"))
		else
			if slot3_1 then
				setActive(slot4_1:Find("display/selected"), false)

				slot4_1 = nil
				slot3_1 = nil
			end

			slot0 = {}
			slot1 = {}

			for slot5 = 0, slot0_0.MAX_ROW - 1 do
				for slot9 = 0, slot0_0.MAX_COLUMN - 1 do
					slot10 = slot0_1.cards[slot5][slot9]

					if slot10.state == slot0_0.CARD_STATE_NORMAL then
						table.insert(slot0, {
							row = slot5,
							column = slot9
						})
						table.insert(slot1, slot10.id)
					end
				end
			end

			slot2 = 1

			while #slot1 > 0 do
				slot3 = math.clamp(math.floor(math.random() * #slot1 + 1), 1, #slot1)
				slot0_1.cards[slot0[slot2].row][slot0[slot2].column].id = slot1[slot3]

				table.remove(slot1, slot3)

				slot2 = slot2 + 1
			end

			slot0_1.list:each(function (slot0, slot1)
				local slot4
				slot4 = slot0_1.cards[math.floor(slot0 / slot0_0.MAX_COLUMN)][slot0 % slot0_0.MAX_COLUMN]

				if slot4.state == slot0_0.CARD_STATE_NORMAL then
					setImageSprite(slot1:Find("display/icon"), getImageSprite(slot0_1.resource:GetChild(slot4.id)))
				end
			end)

			slot6_1 = Time.realtimeSinceStartup
		end
	end, SFX_PANEL)

	slot0_1.startTime = Time.realtimeSinceStartup
	slot0_1.countTimer = Timer.New(function ()
		slot0_1.lastRecord = math.floor((Time.realtimeSinceStartup - slot0_1.startTime) * 1000)

		setText(slot0_1.timeTxt, slot0_1:FormatRecordTime(math.floor(slot0_1.lastRecord)))
	end, 0.033, -1)

	slot0_1.countTimer:Start()
	slot0_1.countTimer.func()
end

slot0_0.GameEnd = function(slot0)
	slot0.countTimer:Stop()

	slot0.countTimer = nil

	if slot0.bestScoreTable[slot0.linkGameID] == 0 then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0.miniGameData:getConfig("hub_id"),
			cmd = MiniGameOPCommand.CMD_COMPLETE,
			args1 = {
				slot0.linkGameID == #pg.activity_event_linkgame.all and 0 or 1,
				slot0.linkGameID
			}
		})

		slot0.bestScoreTable[slot0.linkGameID] = slot0.lastRecord

		setText(slot0.bestTxt, slot0:FormatRecordTime(slot0.bestScoreTable[slot0.linkGameID]))
		SetActive(slot0.resultNewImg, true)
		slot0:StoreDataToServer(slot0.bestScoreTable)
	elseif slot0.lastRecord < slot0.bestScoreTable[slot0.linkGameID] then
		slot0.bestScoreTable[slot0.linkGameID] = slot0.lastRecord

		setText(slot0.bestTxt, slot0:FormatRecordTime(slot0.bestScoreTable[slot0.linkGameID]))
		SetActive(slot0.resultNewImg, true)
		slot0:StoreDataToServer(slot0.bestScoreTable)
		slot0:showResultPanel(true)
	else
		SetActive(slot0.resultNewImg, false)
		slot0:showResultPanel(true)
	end
end

slot0_0.LinkLink = function(slot0, slot1, slot2)
	local slot5, slot6, slot11, slot12, slot13
	assert(slot1.row ~= slot2.row or slot1.column ~= slot2.column)
	assert(slot1.id == slot2.id)

	slot3 = {
		row = slot1.row,
		column = slot1.column
	}
	slot4 = {
		row = slot2.row,
		column = slot2.column
	}
	slot5 = {}
	slot6 = {}

	table.insert(slot5, slot3)
	table.insert(slot6, slot3)

	for slot10 = 1, 3 do
		slot11 = slot0:IterateByOneSnap(slot4, slot1.id, slot5, slot6)

		if slot11 then
			slot12 = {
				slot11
			}

			while slot11 and slot11.from do
				if slot11.row ~= slot11.from.row then
					slot13 = slot11.from.row < slot11.row and -1 or 1

					for slot17 = slot11.row + slot13, slot11.from.row, slot13 do
						table.insert(slot12, {
							row = slot17,
							column = slot11.column
						})
					end
				elseif slot11.from.column ~= slot11.column then
					slot13 = slot11.from.column < slot11.column and -1 or 1

					for slot17 = slot11.column + slot13, slot11.from.column, slot13 do
						table.insert(slot12, {
							row = slot11.row,
							column = slot17
						})
					end
				else
					assert(false)
				end

				slot11 = slot11.from
			end

			return slot12
		end
	end
end

slot0_0.IterateByOneSnap = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot13, slot14
	for slot8 = 1, #slot3 do
		slot13 = slot4_1
		slot14 = slot1

		for slot13, slot14 in ipairs(slot0:FindDirectLinkPoint(slot2, slot3[slot8], slot13, slot14)) do
			if slot14.row == slot1.row and slot14.column == slot1.column then
				return slot14
			end

			table.insert(slot3, slot14)
		end
	end

	_.each(slot3, function (slot0)
		slot4_1[slot0.row .. "_" .. slot0.column] = true
	end)
end

slot0_0.FindDirectLinkPoint = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot10, slot11
	slot5 = {}

	for slot9 = slot2.row - 1, 0, -1 do
		slot10 = slot9 .. "_" .. slot2.column
		slot11 = slot0.cards[slot9][slot2.column]

		if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id == slot1 and slot9 == slot4.row and slot2.column == slot4.column then
			table.insert(slot5, {
				row = slot9,
				column = slot2.column,
				from = slot2
			})

			do break end

			if false then
				break
			end

			if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id ~= slot1 or slot3[slot10] then
				break
			end
		end

		table.insert(slot5, {
			row = slot9,
			column = slot2.column,
			from = slot2
		})
	end

	for slot9 = slot2.row + 1, slot0_0.MAX_ROW - 1 do
		slot10 = slot9 .. "_" .. slot2.column
		slot11 = slot0.cards[slot9][slot2.column]

		if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id == slot1 and slot9 == slot4.row and slot2.column == slot4.column then
			table.insert(slot5, {
				row = slot9,
				column = slot2.column,
				from = slot2
			})

			do break end

			if false then
				break
			end

			if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id ~= slot1 or slot3[slot10] then
				break
			end
		end

		table.insert(slot5, {
			row = slot9,
			column = slot2.column,
			from = slot2
		})
	end

	for slot9 = slot2.column - 1, 0, -1 do
		slot10 = slot2.row .. "_" .. slot9
		slot11 = slot0.cards[slot2.row][slot9]

		if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id == slot1 and slot2.row == slot4.row and slot9 == slot4.column then
			table.insert(slot5, {
				row = slot2.row,
				column = slot9,
				from = slot2
			})

			do break end

			if false then
				break
			end

			if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id ~= slot1 or slot3[slot10] then
				break
			end
		end

		table.insert(slot5, {
			row = slot2.row,
			column = slot9,
			from = slot2
		})
	end

	for slot9 = slot2.column + 1, slot0_0.MAX_COLUMN - 1 do
		slot10 = slot2.row .. "_" .. slot9
		slot11 = slot0.cards[slot2.row][slot9]

		if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id == slot1 and slot2.row == slot4.row and slot9 == slot4.column then
			table.insert(slot5, {
				row = slot2.row,
				column = slot9,
				from = slot2
			})

			do break end

			if false then
				break
			end

			if slot11.state == slot0_0.CARD_STATE_NORMAL and slot11.id ~= slot1 or slot3[slot10] then
				break
			end
		end

		table.insert(slot5, {
			row = slot2.row,
			column = slot9,
			from = slot2
		})
	end

	return slot5
end

slot0_0.setIconList = function(slot0)
	local slot1, slot2, slot3, slot11, slot12, slot13, slot17
	slot1 = {}
	slot2 = slot0:GetMGData()
	slot3 = slot2:GetRuntimeData("curLinkGameID")

	print("当前地图ID", tostring(slot3))

	for slot9, slot10 in ipairs(slot2:GetConfigCsvLine(slot3).block) do
		slot11 = slot10[1]
		slot12 = slot10[2]

		if slot12 % 2 ~= 0 then
			assert(false, "资源名" .. slot11 .. "数量不为偶数" .. slot12)
		end

		slot13 = slot0_0.NAME_TO_INDEX[slot11]
		slot17 = slot11

		assert(slot13, "没有定义该资源名" .. slot17)

		for slot17 = 1, slot12 do
			table.insert(slot1, slot13)
		end
	end

	if #slot1 ~= 36 then
		assert(false, "总数不为36")
	end

	return slot1
end

slot0_0.FormatRecordTime = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = math.floor(slot1 / 60000)
	slot3 = math.floor(slot1 % 60000 / 1000)
	slot4 = math.floor(slot1 % 1000 / 10)

	return (slot2 >= 10 and slot2 or "0" .. slot2) .. "'" .. (slot3 >= 10 and slot3 or "0" .. slot3) .. "'" .. (slot4 >= 10 and slot4 or "0" .. slot4)
end

return slot0_0
