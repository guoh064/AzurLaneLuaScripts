local slot0_0
slot0_0 = class("LinkLinkScene", import("..base.BaseUI"))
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

slot0_0.getUIName = function(slot0)
	return "LinkLinkUI"
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("BackBtn")
	slot0.helpBtn = slot0._tf:Find("top/help_btn")
	slot0.resetBtn = slot0._tf:Find("info/reset_button")
	slot0.awardTxt = slot0._tf:Find("info/award_txt")
	slot0.timeTxt = slot0._tf:Find("info/time_txt")
	slot0.bestTxt = slot0._tf:Find("info/best_txt")
	slot0.layout = slot0._tf:Find("card_con/layout")
	slot0.item = slot0.layout:Find("card")
	slot0.bottom = slot0._tf:Find("card_con/bottom")
	slot0.line = slot0.bottom:Find("card")
	slot0.result = slot0._tf:Find("result")
	slot0.countDown = slot0._tf:Find("count_down")
	slot0.resource = slot0._tf:Find("resource")
	slot0.bestTitleText = slot0._tf:Find("info/BestTitle")
	slot0.curTitleText = slot0._tf:Find("info/CurTitle")

	setText(slot0.bestTitleText, i18n("LinkLinkGame_BestTime"))
	setText(slot0.curTitleText, i18n("LinkLinkGame_CurTime"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	slot0_1:SetState(slot0_0.GAME_STATE_BEGIN)
end

slot0_0.willExit = function(slot0)
	slot0:HideResult()
	LeanTween.cancel(go(slot0.countDown))

	for slot4 = 0, slot0.layout.childCount - 1 do
		LeanTween.cancel(go(slot0.layout:GetChild(slot4)))
	end

	if slot0.countTimer then
		slot0.countTimer:Stop()

		slot0.countTimer = nil
	end
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.SetActivity = function(slot0, slot1)
	local slot2
	slot0.activity = slot1
	slot0.activityAchieved = slot1.data1
	slot0.activityProgress = slot1.data2
	slot0.activityStartTime = slot1.data3
	slot0.activityBestRecord = slot1.data4
	slot2 = slot0.activity:getConfig("config_client")[3]
	slot3 = pg.TimeMgr.GetInstance()
	slot0.activityRestTimes = slot3:DiffDay(slot0.activityStartTime, slot3:GetServerTime()) + 1 - slot0.activityProgress
	slot0.activityRestTimes = math.clamp(slot0.activityRestTimes, 0, #slot2 - slot0.activityProgress)

	setText(slot0.awardTxt, slot0.activityRestTimes > 0 and slot2[slot0.activityProgress + 1] or 0)
	setText(slot0.bestTxt, slot0:FormatRecordTime(slot0.activityBestRecord))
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
	slot1 = {}

	for slot5 = 0, 17 do
		table.insert(slot1, slot5)
		table.insert(slot1, slot5)
	end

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
		local slot3, slot4, slot5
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

	slot6 = slot0_0.MAX_COLUMN

	slot0_1.llist:align(slot0_0.MAX_ROW * slot6)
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
		local slot1, slot2, slot7, slot8, slot9, slot10, slot11, slot12, slot13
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

			if slot9 ~= slot1 and slot10 ~= slot2 then
				slot12 = 0
				slot13 = slot11:Find("joint")

				setActive(slot13, true)

				slot13.localEulerAngles = Vector3(0, 0, (slot9 == -1 and slot2 == 1 or slot1 == 1 and slot10 == -1) and 0 or (slot10 == -1 and slot1 == -1 or slot9 == 1 and slot2 == 1) and 90 or (slot9 == 1 and slot2 == -1 or slot1 == -1 and slot10 == 1) and 180 or 270)
			elseif slot1 == 0 and slot9 ~= 0 or slot1 ~= 0 and slot9 == slot1 then
				slot12 = slot11:Find("cross")

				setActive(slot12, true)

				slot12.localEulerAngles = Vector3(0, 0, 90)
			elseif slot2 == 0 and slot10 ~= 0 or slot2 ~= 0 and slot10 == slot2 then
				slot12 = slot11:Find("cross")

				setActive(slot12, true)

				slot12.localEulerAngles = Vector3(0, 0, 0)
			end

			slot2 = slot10
			slot1 = slot9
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
			local slot2, slot6, slot10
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
					local slot5_3, slot4_3
					slot2.state = slot0_0.CARD_STATE_LINKED
					slot3_1.state = slot0_0.CARD_STATE_LINKED
					slot5_3 = slot1_2

					setActive(slot5_3:Find("display/selected"), true)
					slot1_1(slot3_3)

					slot5_1 = true
					slot4_3 = slot1_2
					slot5_3 = slot4_1
					slot10 = 0.3
					slot6 = LeanTween.value(go(slot4_3), 1, 0.15, slot10)
					slot6 = slot6:setEase(LeanTweenType.easeInBack)
					slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
						slot4_3.localScale = Vector3(slot0, slot0, 1)
						slot5_3.localScale = Vector3(slot0, slot0, 1)
					end))

					slot6:setOnComplete(System.Action(function ()
						slot2_1(slot3_3)
						setActive(slot4_3:Find("display"), false)
						setActive(slot5_3:Find("display"), false)

						slot5_1 = false
					end))

					slot4_1 = nil
					slot3_1 = nil
					slot6 = true

					for slot10 = 0, slot0_0.MAX_ROW - 1 do
						for slot14 = 0, slot0_0.MAX_COLUMN - 1 do
							if slot0_1.cards[slot10][slot14].state == slot0_0.CARD_STATE_NORMAL then
								slot6 = false

								break
							end
						end
					end

					if slot6 then
						slot0_1:SetState(slot0_0.GAME_STATE_END)
					end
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
		setText(slot0_1.timeTxt, slot0_1:FormatRecordTime(math.floor((Time.realtimeSinceStartup - slot0_1.startTime) * 1000)))
	end, 0.033, -1)

	slot0_1.countTimer:Start()
	slot0_1.countTimer.func()
end

slot0_0.GameEnd = function(slot0)
	slot0.countTimer:Stop()

	slot0.countTimer = nil
	slot0.lastRecord = math.floor((Time.realtimeSinceStartup - slot0.startTime) * 1000)

	if slot0.activityRestTimes > 0 or slot0.lastRecord < slot0.activityBestRecord then
		slot0:emit(LinkLinkMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0.activity.id,
			arg1 = slot0.activityProgress + (slot0.activityRestTimes > 0 and 1 or 0),
			arg2 = slot0.lastRecord
		})
	else
		slot0:DisplayResult(slot0.activity)
	end
end

slot0_0.DisplayResult = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.result, true)

	slot2 = slot0_1.result:Find("bg")

	setActive(slot2:Find("pic_new_record"), slot1_1.data4 < slot0_1.activityBestRecord)
	setActive(slot2:Find("pic_win"), slot0_1.activityBestRecord <= slot1_1.data4)
	setText(slot2:Find("time_txt"), slot0_1:FormatRecordTime(slot0_1.lastRecord))
	setText(slot2:Find("award_txt"), slot0_1.activityProgress < slot1_1.data2 and slot1_1:getConfig("config_client")[3][slot1_1.data2] or 0)
	onButton(slot0_1, slot2:Find("button"), function ()
		slot0_1:HideResult()
		slot0_1:SetActivity(slot1_1)
		slot0_1:SetState(slot0_0.GAME_STATE_BEGIN)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.result, function ()
		triggerButton(slot0_1.backBtn)
	end, SFX_CANCEL)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.result)
end

slot0_0.HideResult = function(slot0)
	if isActive(slot0.result) then
		setActive(slot0.result, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.result, slot0._tf)
	end
end

slot0_0.FormatRecordTime = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = math.floor(slot1 / 60000)
	slot3 = math.floor(slot1 % 60000 / 1000)
	slot4 = math.floor(slot1 % 1000 / 10)

	return (slot2 >= 10 and slot2 or "0" .. slot2) .. "'" .. (slot3 >= 10 and slot3 or "0" .. slot3) .. "'" .. (slot4 >= 10 and slot4 or "0" .. slot4)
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
	local slot13
	for slot8 = 1, #slot3 do
		slot13 = slot4_1

		for slot13, slot14 in ipairs(slot0:FindDirectLinkPoint(slot2, slot3[slot8], slot13)) do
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

slot0_0.FindDirectLinkPoint = function(slot0, slot1, slot2, slot3)
	local slot4, slot9, slot10
	slot4 = {}

	for slot8 = slot2.row - 1, 0, -1 do
		slot9 = slot8 .. "_" .. slot2.column
		slot10 = slot0.cards[slot8][slot2.column]

		if slot10.state == slot0_0.CARD_STATE_NORMAL and slot10.id ~= slot1 or slot3[slot9] then
			break
		end

		table.insert(slot4, {
			row = slot8,
			column = slot2.column,
			from = slot2
		})
	end

	for slot8 = slot2.row + 1, slot0_0.MAX_ROW - 1 do
		slot9 = slot8 .. "_" .. slot2.column
		slot10 = slot0.cards[slot8][slot2.column]

		if slot10.state == slot0_0.CARD_STATE_NORMAL and slot10.id ~= slot1 or slot3[slot9] then
			break
		end

		table.insert(slot4, {
			row = slot8,
			column = slot2.column,
			from = slot2
		})
	end

	for slot8 = slot2.column - 1, 0, -1 do
		slot9 = slot2.row .. "_" .. slot8
		slot10 = slot0.cards[slot2.row][slot8]

		if slot10.state == slot0_0.CARD_STATE_NORMAL and slot10.id ~= slot1 or slot3[slot9] then
			break
		end

		table.insert(slot4, {
			row = slot2.row,
			column = slot8,
			from = slot2
		})
	end

	for slot8 = slot2.column + 1, slot0_0.MAX_COLUMN - 1 do
		slot9 = slot2.row .. "_" .. slot8
		slot10 = slot0.cards[slot2.row][slot8]

		if slot10.state == slot0_0.CARD_STATE_NORMAL and slot10.id ~= slot1 or slot3[slot9] then
			break
		end

		table.insert(slot4, {
			row = slot2.row,
			column = slot8,
			from = slot2
		})
	end

	return slot4
end

slot0_0.LinkLink1 = function(slot0_1, slot1_1, slot2)
	local slot3, slot6, slot4_1, slot7_1, slot8_1
	assert(slot1_1.row ~= slot2.row or slot1_1.column ~= slot2.column)
	assert(slot1_1.id == slot2.id)

	slot3 = nil
	slot4_1 = {
		[slot1_1.row .. "_" .. slot1_1.column] = {
			rdir = 0,
			cdir = 0,
			snap = 0,
			row = slot1_1.row,
			column = slot1_1.column,
			path = {}
		}
	}
	slot6 = {
		row = slot2.row,
		column = slot2.column
	}
	slot7_1 = {
		{
			row = slot1_1.row,
			column = slot1_1.column
		}
	}
	slot8_1 = {}

	while #slot7_1 > 0 do
		local slot9_1
		slot9_1 = table.remove(slot7_1, 1)

		if slot9_1.row == slot6.row and slot9_1.column == slot6.column then
			return slot4_1[slot9_1.row .. "_" .. slot9_1.column].path
		end

		table.insert(slot8_1, slot9_1)
		_.each({
			{
				row = 1,
				column = 0
			},
			{
				row = -1,
				column = 0
			},
			{
				row = 0,
				column = 1
			},
			{
				row = 0,
				column = -1
			}
		}, function (slot0_2)
			local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot13, slot14
			slot0_2.row = slot9_1.row + slot0_2.row
			slot0_2.column = slot9_1.column + slot0_2.column
			slot1 = _.any(slot7_1, function (slot0)
				return slot0.row == slot0_2.row and slot0.column == slot0_2.column
			end) or _.any(slot8_1, function (slot0)
				return slot0.row == slot0_2.row and slot0.column == slot0_2.column
			end)
			slot2 = slot0_1.cards[slot0_2.row] and slot0_1.cards[slot0_2.row][slot0_2.column]
			slot2 = slot2 or nil

			if not slot1 and (not slot2 or slot2.state == slot0_0.CARD_STATE_LINKED or slot2.state == slot0_0.CARD_STATE_BLANK or slot2.id == slot1_1.id) and slot0_2.row >= 0 and slot0_2.row < slot0_0.MAX_ROW and slot0_2.column >= 0 and slot0_2.column < slot0_0.MAX_COLUMN then
				slot3 = slot4_1[slot9_1.row .. "_" .. slot9_1.column]
				slot4 = slot3.snap
				slot5 = slot0_2.row - slot9_1.row
				slot6 = slot0_2.column - slot9_1.column

				if slot3.rdir ~= 0 and slot3.rdir ~= slot5 or slot3.cdir ~= 0 and slot3.cdir ~= slot6 then
					slot4 = slot4 + 1
				end

				if slot4 <= 2 then
					slot7 = Clone(slot3.path)

					table.insert(slot7, slot0_2)

					slot4_1[slot0_2.row .. "_" .. slot0_2.column] = {
						row = slot0_2.row,
						column = slot0_2.column,
						snap = slot4,
						rdir = slot5,
						cdir = slot6,
						path = slot7
					}
					slot8 = 0

					for slot12 = #slot7_1, 1, -1 do
						slot13 = slot7_1[slot12]
						slot14 = slot4_1[slot13.row .. "_" .. slot13.column]

						if slot14.snap < slot4 or slot4 == slot14.snap and #slot7 > #slot14.path then
							slot8 = slot12

							break
						end
					end

					table.insert(slot7_1, slot8 + 1, slot0_2)
				end
			end
		end)
	end
end

return slot0_0
