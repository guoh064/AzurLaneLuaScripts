local slot0_0
slot0_0 = class("LinerScene", import("view.base.BaseUI"))
slot0_0.AUTO_DELAY_TIME = 0.5
slot0_0.SCALE_ANIM_TIME = 0.5
slot0_0.FINISH_TARGET_ROOM_ID = 4
slot0_0.FINISH_CHAR_CNT = 10
slot0_0.GUIDE_ROOM_ID = 22
slot0_0.MODE_NORMAL = 1
slot0_0.MODE_FULLVIEW = 2

slot0_0.getUIName = function(slot0)
	return "LinerMainUI"
end

slot0_0.PlayBGM = function(slot0)
	local slot1, slot3
	slot1 = slot0.activity

	if not slot1 then
		slot2 = getProxy(ActivityProxy)
		slot3 = slot2
		slot1 = slot2.getActivityByType(slot3, ActivityConst.ACTIVITY_TYPE_LINER)

		assert(slot1 and not slot1:isEnd(), "not exist liner act, type: " .. ActivityConst.ACTIVITY_TYPE_LINER)
	end

	pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1:GetBgmName())
end

slot0_0.init = function(slot0)
	slot0.mapTF = slot0._tf:Find("map")
	slot0.bgTF = slot0.mapTF:Find("bg")
	slot0.roomsTF = slot0.mapTF:Find("content")
	slot0.topUI = slot0._tf:Find("top")
	slot0.nameBgTF = slot0.topUI:Find("name_bg")
	slot0.nameInput = slot0.topUI:Find("name/input")
	slot0.logBtn = slot0.topUI:Find("logbook")
	slot0.timeBgTF = slot0.topUI:Find("time/bg")
	slot0.timeTF = slot0.topUI:Find("time/Text")
	slot0.targetTagTF = slot0.topUI:Find("time/target/tag")
	slot0.targetLayoutCom = slot0.topUI:Find("time/target"):GetComponent(typeof(HorizontalLayoutGroup))
	slot0.targetTF = slot0.topUI:Find("time/target/Text")
	slot1 = slot0.topUI
	slot0.focusTF = slot1:Find("focus")

	setActive(slot0.focusTF:Find("tpl"), false)

	slot0.bgDiffList = {
		slot0.bgTF,
		slot0.nameBgTF,
		slot0.timeBgTF,
		slot0.roomsTF:Find("1/icon"),
		slot0.roomsTF:Find("3/icon"),
		slot0.roomsTF:Find("4/icon")
	}
	slot1 = slot0._tf:Find("pages")
	slot0.timePage = LinerPassTimePage.New(slot1, slot0)
	slot0.roomPage = LinerRoomInfoPage.New(slot1, slot0)
	slot2, slot3, slot4 = getSizeRate()
	slot0.delta = Vector2(slot3 - 100, slot4 - 100) / 2
	slot0.extendLimit = Vector2(slot0.mapTF.rect.width - slot0._tf.rect.width, slot0.mapTF.rect.height - slot0._tf.rect.height) / 2
	slot0.fullFactor = math.max(slot0._tf.rect.width / slot0.mapTF.rect.width, slot0._tf.rect.height / slot0.mapTF.rect.height)
end

slot0_0.addListeners = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.LINER_NAMED_ID)

	assert(slot1_1 and not slot1_1:isEnd(), "not exist named act, id: " .. ActivityConst.LINER_NAMED_ID)

	slot0_1.linerName = slot1_1:getStrData1()

	setInputText(slot0_1.nameInput, slot0_1.linerName)

	slot0_1.defaultName = getProxy(PlayerProxy):getRawData():GetName()

	onInputEndEdit(slot0_1, slot0_1.nameInput, function (slot0)
		if slot0 ~= slot0_1.defaultName and not nameValidityCheck(slot0, 4, 14, {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"login_newPlayerScene_invalideName"
		}) then
			setInputText(slot0_1.nameInput, slot0_1.linerName)

			return
		else
			local slot1_2
			slot1_2 = getInputText(slot0_1.nameInput)

			slot0_1:emit(LinerMediator.SET_NAME, {
				actId = slot1_1.id,
				strValue = slot1_2,
				callback = function ()
					slot0_1.linerName = slot1_2

					setInputText(slot0_1.nameInput, slot0_1.linerName)
					pg.TipsMgr.GetInstance():ShowTips(i18n("liner_name_modify"))
				end
			})
		end
	end)

	slot2 = PLATFORM_CODE == PLATFORM_CH and LOCK_NAMED
	slot0_1.nameInput:GetComponent(typeof(InputField)).interactable = not slot2

	setActive(slot0_1.topUI:Find("name/edit"), not slot2)
	onButton(slot0_1, slot0_1.topUI:Find("back"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.liner_help.tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.logBtn, function ()
		slot0_1:emit(LinerMediator.GO_SUBLAYER, Context.New({
			mediator = LinerLogBookMediator,
			viewComponent = LinerLogBookLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("fullview"), function ()
		if slot0_1.mode == slot0_0.MODE_NORMAL then
			slot0_1:SwitchMode(slot0_0.MODE_FULLVIEW)
		else
			slot0_1:SwitchMode(slot0_0.MODE_NORMAL)
		end
	end, SFX_PANEL)
	onScroll(slot0_1, slot0_1.mapTF, function (slot0)
		slot0_1:onDragFunction()
	end)
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot0_1:addListeners()

	slot0_1.mode = slot0_0.MODE_NORMAL
	slot0_1.isFirstUpdate = true

	slot0_1:UpdateData()
	slot0_1:InitRooms()

	slot1_1 = {}

	table.insert(slot1_1, function (slot0)
		local slot1
		if slot0_1.activity:GetCurIdx() == 1 then
			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				triggerButton(slot0_1._tf:Find(tostring(slot0_1.targetIds[1]), slot0_1.roomsTF))
			end, slot0_0.AUTO_DELAY_TIME, nil)
		else
			slot0()
		end
	end)
	slot0_1:UpdateView(function ()
		seriesAsync(slot1_1, function ()
		end)
	end)
end

slot0_0.InitRooms = function(slot0_1)
	local slot1, slot3
	slot0_1.rooms = {}
	slot0_1.roomChars = {}
	slot0_1.requestChars = {}
	slot1 = slot0_1.activity
	slot0_1.roomIds = slot1:GetAllExploreRoomIds()

	eachChild(slot0_1.roomsTF, function (slot0)
		local slot1
		slot1 = tonumber(slot0.name)

		if not slot1 then
			return
		end

		if table.contains(slot0_1.roomIds, slot1) then
			slot0_1.rooms[slot1] = LinerRoom.New(slot1)
		end
	end)

	slot3 = slot0_1.focusTF
	slot0_1.floatItemList = UIItemList.New(slot0_1.focusTF, slot3:Find("tpl"))
	slot1 = slot0_1.floatItemList

	slot1:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.targetIds[slot1]
			slot2.name = slot3_2
			slot4_2 = slot0_1.curTime
			slot4_2 = slot4_2:GetType()

			eachChild(slot2:Find("tag"), function (slot0)
				setActive(slot0, slot0.name == "type" .. slot4_2)
			end)
			eachChild(slot2:Find("arrow"), function (slot0)
				setActive(slot0, slot0.name == "type" .. slot4_2)
			end)
			onButton(slot0_1, slot2, function ()
				slot0_1:FocusNode(slot3_2)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.UpdateRooms = function(slot0_1)
	eachChild(slot0_1.roomsTF, function (slot0)
		local slot1
		slot1 = tonumber(slot0.name)

		if not slot1 then
			return
		end

		slot0_1:OnUpdateRoom(slot1, slot0)
	end)

	if slot0_1.isReallyTime then
		slot0_1:InitRandomChars()
	else
		slot0_1:FillRandomChars()
	end

	slot0_1.isFirstUpdate = false
end

slot0_0.OnUpdateRoom = function(slot0_1, slot1_1, slot2)
	local slot5, slot3_1, slot4_1, slot6_1
	if not table.contains(slot0_1.roomIds, slot1_1) then
		setActive(slot2:Find("tag"), false)
		setActive(slot2:Find("mask"), false)
		setActive(slot2:Find("explore"), false)
		onButton(slot0_1, slot2, function ()
			if slot0_1.mode == slot0_0.MODE_FULLVIEW then
				slot0_1:SwitchMode(slot0_0.MODE_NORMAL)
				slot0_1:FocusNode(slot1_1)
			end
		end, SFX_CONFIRM)

		return
	end

	slot3_1 = slot0_1.curTime:GetType()
	slot4_1 = table.contains(slot0_1.targetIds, slot1_1)
	slot4_1 = slot4_1 or slot3_1 == LinerTime.TYPE.EXPLORE
	slot5 = slot2:Find("tag")

	setActive(slot5, slot4_1)
	eachChild(slot5, function (slot0)
		setActive(slot0, slot0.name == "type" .. slot3_1)
	end)

	slot6_1 = slot3_1 == LinerTime.TYPE.EXPLORE and table.contains(slot0_1.exploredRoomIds, slot1_1)

	setActive(slot2:Find("mask"), slot6_1)
	setActive(slot2:Find("explore"), slot3_1 == LinerTime.TYPE.EXPLORE and not table.contains(slot0_1.exploredRoomIds, slot1_1))
	onButton(slot0_1, slot2, function ()
		if slot0_1.mode == slot0_0.MODE_FULLVIEW then
			slot0_1:SwitchMode(slot0_0.MODE_NORMAL)
			slot0_1:FocusNode(slot1_1)

			return
		end

		if not slot4_1 or slot6_1 then
			return
		end

		if slot0_1.isFinishAll and not slot0_1.isReallyTime then
			pg.NewStoryMgr.GetInstance():Play(slot0_1.endingStory, function ()
				slot0_1:PlayAnim(function ()
					slot0_1:UpdateData()
					slot0_1:CheckTime()
				end)
			end)

			return
		end

		switch(slot3_1, {
			[LinerTime.TYPE.TARGET] = function ()
				pg.NewStoryMgr.GetInstance():Play(slot0_1.curTime:GetStory(), function ()
					slot0_1:emit(LinerMediator.CLICK_ROOM, slot0_1.activity.id, slot1_1)

					slot0_1.needAutoCheck = true
				end, true)
			end,
			[LinerTime.TYPE.EXPLORE] = function ()
				slot0_1.roomPage:ExecuteAction("ShowInfo", slot0_1.activity, slot1_1, function ()
					slot0_1:CheckTime()
				end)
			end,
			[LinerTime.TYPE.EVENT] = function ()
				local slot0
				slot0 = slot0_1.curTime:GetEventSubType(slot1_1)

				if slot0 == LinerTime.EVENT_SUB_TYPE.CLUE then
					slot0_1.roomPage:ExecuteAction("ShowInfo", slot0_1.activity, slot1_1, function ()
						slot0_1:CheckTime()
					end)
				elseif slot0 == LinerTime.EVENT_SUB_TYPE.STORY then
					pg.NewStoryMgr.GetInstance():Play(slot0_1.curTime:GetStory(slot1_1), function ()
						slot0_1:emit(LinerMediator.CLICK_ROOM, slot0_1.activity.id, slot1_1)

						slot0_1.needAutoCheck = true
					end, true)
				end
			end,
			[LinerTime.TYPE.STORY] = function ()
				seriesAsync({
					function (slot0)
						if slot0_1.activity:GetCurIdx() == 1 then
							slot0()
						else
							slot0_1:PlayAnim(function ()
								slot0_1:UpdateBg("day")
							end, slot0)
						end
					end,
					function (slot0)
						pg.NewStoryMgr.GetInstance():Play(slot0_1.curTime:GetStory(), slot0, true)
					end
				}, function ()
					slot0_1:emit(LinerMediator.CLICK_ROOM, slot0_1.activity.id, slot1_1)

					slot0_1.needAutoCheck = true
				end)
			end
		})
	end, SFX_CONFIRM)

	if not slot0_1.isFinishAll or slot0_1.isFinishAll and not slot0_1.isReallyTime then
		slot0_1:UpdateRoomChar(slot1_1, slot2)
	end
end

slot0_0.UpdateRoomChar = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot6, slot10, slot5_1, slot7_1, slot8_1
	if slot0_1.oldTime.id == slot0_1.curTime.id and not slot0_1.isFirstUpdate then
		return
	end

	slot3 = slot0_1.rooms[slot1_1]
	slot4 = slot3:GetSpineCharInfo(slot0_1.oldTime.id)
	slot5_1 = slot3:GetSpineCharInfo(slot0_1.curTime.id)
	slot6 = slot4 and slot4[1] or ""

	if slot5_1 then
		slot7_1 = slot5_1[1]

		if not slot7_1 then
			slot7_1 = ""
		end
	end

	if slot6 == slot7_1 and not slot0_1.isFirstUpdate then
		return
	end

	slot8_1 = slot2:Find("char")

	if slot0_1.roomChars[slot1_1] then
		if LeanTween.isTweening(slot0_1.roomChars[slot1_1][2]) then
			LeanTween.cancel(slot0_1.roomChars[slot1_1][2])
		end

		slot0_1.roomChars[slot1_1] = nil
	end

	if slot0_1.requestChars[slot1_1] then
		slot0_1._loader:CancelRequest(slot0_1.requestChars[slot1_1])

		slot0_1.requestChars[slot1_1] = nil
	end

	if slot7_1 ~= "" then
		slot10 = slot0_1._loader
		slot0_1.requestChars[slot1_1] = slot10:GetSpineChar(slot7_1, true, function (slot0)
			local slot2
			slot0_1.roomChars[slot1_1] = {
				slot7_1,
				slot0
			}
			slot2 = tf(slot0)

			setLocalScale(slot2, {
				x = LinerRoomCharPoint.SCALE,
				y = LinerRoomCharPoint.SCALE
			})
			setParent(slot0, slot8_1)
			slot0_1:InitCharBehavior(slot1_1, tf(slot0), slot5_1[2])
		end)
	end
end

slot0_0.InitCharBehavior = function(slot0, slot1, slot2_1, slot3)
	local slot4, slot5_1
	slot4 = LinerRoomCharPoint[slot1]
	slot5_1 = LinerRoomCharPoint.SCALE

	if slot4.type == 2 then
		setLocalPosition(slot2_1, slot4.idlePoint)
		slot2_1:GetComponent("SpineAnimUI"):SetAction(slot3 or LinerRoomCharPoint.IDLE_ACTION, 0)
	elseif slot4.type == 1 then
		local slot6_1, slot7_1
		slot6_1 = slot4.startPoint.x
		slot7_1 = slot4.endPoint.x

		setLocalPosition(slot2_1, slot4.startPoint)
		slot2_1:GetComponent("SpineAnimUI"):SetAction(slot3 or LinerRoomCharPoint.MOVE_ACTION, 0)
		slot0:managedTween(LeanTween.value, nil, go(slot2_1), slot6_1, slot7_1, (slot7_1 - slot6_1) / LinerRoomCharPoint.SPEED):setOnUpdate(System.Action_float(function (slot0)
			setLocalPosition(slot2_1, {
				x = slot0
			})

			if slot0 == slot6_1 then
				setLocalScale(slot2_1, {
					x = slot5_1,
					y = slot5_1
				})
			end

			if slot0 == slot7_1 then
				setLocalScale(slot2_1, {
					x = -slot5_1,
					y = slot5_1
				})
			end
		end)):setLoopPingPong()
	end
end

slot0_0.GetRandomItems = function(slot0, slot1, slot2)
	local slot3, slot4
	assert(slot2 <= #slot1, "不合法的随机数量")

	slot3 = {}

	for slot7 = 1, #slot1 do
		table.insert(slot3, slot7)
	end

	shuffle(slot3)

	slot4 = {}

	for slot8 = 1, slot2 do
		table.insert(slot4, slot1[slot3[slot8]])
	end

	return slot4
end

slot0_0.InitRandomChars = function(slot0_1)
	local slot2, slot10
	for slot4, slot5 in pairs(slot0_1.roomChars) do
		if LeanTween.isTweening(slot5[2]) then
			LeanTween.cancel(slot5[2])
		end

		slot0_1.roomChars[slot4] = nil
	end

	for slot4, slot5 in pairs(slot0_1.requestChars) do
		local slot7_1
		slot0_1._loader:CancelRequest(slot5)

		slot7_1 = nil
		slot0_1.requestChars[slot4] = slot7_1
	end

	slot2 = slot0_1:GetRandomItems(slot0_1.sdConfig, slot0_0.FINISH_CHAR_CNT)

	for slot6, slot7_1 in ipairs(slot0_1:GetRandomItems(underscore.filter(slot0_1.roomIds, function (slot0)
		return slot0 ~= 4 and slot0 ~= 31
	end), slot0_0.FINISH_CHAR_CNT)) do
		local slot8_1
		slot8_1 = slot2[slot6]
		slot10 = slot0_1._loader
		slot0_1.requestChars[slot7_1] = slot10:GetSpineChar(slot8_1, true, function (slot0)
			local slot1, slot3
			slot0_1.roomChars[slot7_1] = {
				slot8_1,
				slot0
			}
			slot1 = slot0_1.roomsTF:Find(slot7_1 .. "/char")
			slot3 = tf(slot0)

			setLocalScale(slot3, {
				x = LinerRoomCharPoint.SCALE,
				y = LinerRoomCharPoint.SCALE
			})
			setParent(slot0, slot1)
			slot0_1:InitCharBehavior(slot7_1, tf(slot0))
		end)
	end
end

slot0_0.FillRandomChars = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot9, slot13
	if slot0_1.oldTime.id == slot0_1.curTime.id and not slot0_1.isFirstUpdate then
		return
	end

	slot1 = Clone(slot0_1.roomIds)
	slot2 = Clone(slot0_1.sdConfig)
	slot3 = 0

	for slot7, slot8 in ipairs(slot0_1.roomIds) do
		slot9 = slot0_1.rooms[slot8]:GetSpineCharInfo(slot0_1.curTime.id)

		if slot9 and slot9[1] and slot9[2] then
			table.removebyvalue(slot1, slot8)

			if table.contains(slot2, slot9[1]) then
				table.removebyvalue(slot2, slot9[1])
			end

			slot3 = slot3 + 1
		end
	end

	if slot0_1.randomIds and #slot0_1.randomIds > 0 then
		for slot7, slot8 in pairs(slot0_1.roomChars) do
			if table.contains(slot0_1.randomIds, slot7) then
				if LeanTween.isTweening(slot8[2]) then
					LeanTween.cancel(slot8[2])
				end

				slot0_1.roomChars[slot7] = nil
			end
		end

		for slot7, slot8 in pairs(slot0_1.requestChars) do
			if table.contains(slot0_1.randomIds, slot7) then
				local slot10_1
				slot0_1._loader:CancelRequest(slot8)

				slot10_1 = nil
				slot0_1.requestChars[slot7] = slot10_1
			end
		end
	end

	slot0_1.randomIds = {}
	slot4 = slot0_0.FINISH_CHAR_CNT - slot3

	slot9 = function(slot0)
		return slot0 ~= 4 and slot0 ~= 31
	end

	slot0_1.randomIds = slot0_1:GetRandomItems(underscore.filter(slot1, slot9), slot4)
	slot5 = slot0_1:GetRandomItems(slot2, slot4)

	for slot9, slot10_1 in ipairs(slot0_1.randomIds) do
		local slot11_1
		slot11_1 = slot5[slot9]
		slot13 = slot0_1._loader
		slot0_1.requestChars[slot10_1] = slot13:GetSpineChar(slot11_1, true, function (slot0)
			local slot1, slot3
			slot0_1.roomChars[slot10_1] = {
				slot11_1,
				slot0
			}
			slot1 = slot0_1.roomsTF:Find(slot10_1 .. "/char")
			slot3 = tf(slot0)

			setLocalScale(slot3, {
				x = LinerRoomCharPoint.SCALE,
				y = LinerRoomCharPoint.SCALE
			})
			setParent(slot0, slot1)
			slot0_1:InitCharBehavior(slot10_1, tf(slot0))
		end)
	end
end

slot0_0.UpdateBg = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1 or slot0.curTime:GetBgType()

	for slot6, slot7 in ipairs(slot0.bgDiffList) do
		eachChild(slot7, function (slot0)
			setActive(slot0, slot0.name == slot2_1)
		end)
	end
end

slot0_0.UpdateFinishTime = function(slot0)
	local slot2
	slot1 = os.date("*t", os.time())
	slot2 = slot1.hour
	slot3 = slot1.min
	slot4 = slot2 < 12 and " AM" or " PM"

	slot0:UpdateBg(slot0.activity:GetReallyTimeType(slot2))

	if slot2 > 12 then
		slot2 = slot2 - 12
	end

	setText(slot0.timeTF, string.format("%d:%02d ", slot2, slot3) .. slot4)
end

slot0_0.UpdateTimeUI = function(slot0_1)
	local slot1_1, slot2_1
	if slot0_1.isReallyTime then
		eachChild(slot0_1.targetTagTF, function (slot0)
			setActive(slot0, false)
		end)

		slot0_1.targetLayoutCom.spacing = -60

		setText(slot0_1.targetTF, i18n("liner_target_type5"))

		slot0_1.finishTimer = Timer.New(function ()
			slot0_1:UpdateFinishTime()
		end, 60, -1)

		slot0_1.finishTimer:Start()
		slot0_1:UpdateFinishTime()

		return
	end

	setText(slot0_1.timeTF, slot0_1.curTime:GetStartTimeDesc())

	slot1_1 = slot0_1.curTime:GetType()

	eachChild(slot0_1.targetTagTF, function (slot0)
		setActive(slot0, not slot0_1.isFinishAll and slot0.name == "type" .. slot1_1)
	end)

	slot2_1 = ""

	switch(slot1_1, {
		[LinerTime.TYPE.TARGET] = function ()
			slot2_1 = i18n("liner_target_type1", slot0_1.rooms[slot0_1.targetIds[1]]:GetName())
		end,
		[LinerTime.TYPE.EXPLORE] = function ()
			local slot0
			slot0 = slot0_1.curTime:GetExploreCnt()
			slot2_1 = i18n("liner_target_type2") .. string.format("(%d/%d)", slot0 - slot0_1.activity:GetRemainExploreCnt(), slot0)
		end,
		[LinerTime.TYPE.EVENT] = function ()
			local slot0, slot1
			slot0 = #slot0_1.curTime:GetTargetRoomIds()
			slot1 = slot0_1.activity:GetRoomIdx() - 1

			if slot0_1.isFinishAll then
				slot1 = slot0
			end

			slot2_1 = i18n("liner_target_type3") .. string.format("(%d/%d)", slot1, slot0)
		end,
		[LinerTime.TYPE.STORY] = function ()
			slot2_1 = i18n("liner_target_type4", slot0_1.rooms[slot0_1.targetIds[1]]:GetName())
		end
	})

	slot0_1.targetLayoutCom.spacing = (slot1_1 == LinerTime.TYPE.EXPLORE or slot0_1.isFinishAll) and -60 or -10

	if slot0_1.isFinishAll then
		slot2_1 = i18n("liner_target_type4")
	end

	setText(slot0_1.targetTF, slot2_1)
end

slot0_0.CheckTime = function(slot0_1)
	local slot2, slot3, slot4
	slot2 = slot0_1.activity:GetCurIdx()
	slot3 = math.max(slot2 - 1, 1)

	if slot0_1.oldTime.id ~= slot0_1.curTime.id then
		slot4 = slot0_1.timePage

		slot4:ExecuteAction("ShowAnim", slot0_1.activity, slot3, slot2, function ()
			slot0_1:UpdateView()
		end)
	else
		slot0_1:UpdateView()
	end
end

slot0_0.UpdateView = function(slot0, slot1)
	slot0:UpdateBg()
	slot0:UpdateTimeUI()
	slot0:UpdateRooms()
	slot0:UpdateTips()
	slot0.floatItemList:align(#slot0.targetIds)

	if slot0.curTime:GetType() ~= LinerTime.TYPE.EXPLORE and slot0.targetIds[1] then
		slot0:FocusNode(slot0.targetIds[1], slot1)
	else
		slot0:onDragFunction()
	end

	if slot0.curTime:GetType() == LinerTime.TYPE.EXPLORE and not pg.NewStoryMgr.GetInstance():IsPlayed("Liner_1") then
		slot0:FocusNode(slot0_0.GUIDE_ROOM_ID, function ()
			pg.NewGuideMgr.GetInstance():Play("Liner_1")
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = "Liner_1"
			})
		end)
	end

	if slot0.oldTime.id ~= slot0.curTime.id then
		slot0:PlayBGM()
	end
end

slot0_0.UpdateData = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINER)

	assert(slot0.activity and not slot0.activity:isEnd(), "not exist liner act, type: " .. ActivityConst.ACTIVITY_TYPE_LINER)

	slot0.endingStory = slot0.activity:getConfig("config_client").endingstory[1]
	slot0.timeConfig = slot0.activity:getConfig("config_client").endingtime
	slot0.sdConfig = slot0.activity:getConfig("config_client").sd
	slot0.isFinishAll = slot0.activity:IsFinishAllTime()
	slot0.isReallyTime = slot0.isFinishAll and pg.NewStoryMgr.GetInstance():IsPlayed(slot0.endingStory)
	slot0.exploredRoomIds = slot0.activity:GetExploredRoomIds()
	slot0.curEventInfos = slot0.activity:GetCurEventInfo()
	slot0.oldTime = slot0.curTime and Clone(slot0.curTime) or nil
	slot0.curTime = slot0.activity:GetCurTime()

	if not slot0.oldTime then
		slot0.oldTime = Clone(slot0.curTime)
	end

	if slot0.isFinishAll then
		if not slot0.isReallyTime then
			slot0.targetIds = {
				slot0_0.FINISH_TARGET_ROOM_ID
			}
		else
			slot0.targetIds = {}
		end
	elseif slot0.curTime:GetType() == LinerTime.TYPE.EVENT then
		slot0.targetIds = {
			slot0:_getCurEventRoomId()
		}
	else
		slot0.targetIds = slot0.curTime:GetTargetRoomIds()
	end

	if slot0.needAutoCheck then
		slot0.needAutoCheck = false

		slot0:CheckTime()
	end
end

slot0_0._getCurEventRoomId = function(slot0)
	return slot0.curTime:GetParamInfo()[slot0.activity:GetRoomIdx()][1]
end

slot0_0.UpdateTips = function(slot0)
	setActive(slot0.logBtn:Find("tip"), LinerLogBookLayer.IsTip())
end

slot0_0.onDragFunction = function(slot0)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot15, slot16, slot17, slot18
	if not slot0_0.screenPoints then
		slot0_0.screenPoints = {
			Vector2(-slot0.delta.x, slot0.delta.y),
			Vector2(slot0.delta.x, slot0.delta.y),
			Vector2(slot0.delta.x, -slot0.delta.y),
			Vector2(-slot0.delta.x, -slot0.delta.y)
		}
	end

	for slot4, slot5 in ipairs(slot0.targetIds) do
		slot6 = slot0.roomsTF:Find(tostring(slot5))

		if slot6 then
			slot7 = slot0._tf:InverseTransformPoint(slot6.position)
			slot8 = nil

			for slot12, slot13 in ipairs(slot0_0.screenPoints) do
				slot15 = Vector2(slot7.x, slot7.y)
				slot16, slot17, slot18 = LineLine(Vector2.zero, slot15, slot13, slot0_0.screenPoints[slot12 % 4 + 1])

				if slot16 then
					slot8 = slot15 * slot17

					break
				end
			end

			slot9 = slot0.floatItemList.container:Find(tostring(slot5))
			slot10 = slot9:GetComponent(typeof(CanvasGroup))
			slot11 = tobool(slot8)
			slot10.interactable = slot11
			slot10.blocksRaycasts = slot11
			slot10.alpha = slot11 and 1 or 0

			setActive(slot0.roomsTF:Find(slot5 .. "/tag"), not slot11)

			if slot8 then
				setAnchoredPosition(slot9, slot8 * (1 - 50 / slot8:Magnitude()))

				slot15 = slot9:Find("arrow")

				setLocalEulerAngles(slot15, {
					z = math.rad2Deg * math.atan2(slot8.y, slot8.x)
				})
			end
		end
	end
end

slot0_0.FocusNode = function(slot0_1, slot1, slot2_1)
	local slot5, slot4_1
	slot4_1 = slot0_1.roomsTF:Find(tostring(slot1)).anchoredPosition * -1
	slot4_1.x = math.clamp(slot4_1.x, -slot0_1.extendLimit.x, slot0_1.extendLimit.x)
	slot4_1.y = math.clamp(slot4_1.y, -slot0_1.extendLimit.y, slot0_1.extendLimit.y)

	if slot0_1.twFocusId then
		LeanTween.cancel(slot0_1.twFocusId)

		slot0_1.twFocusId = nil
	end

	slot5 = {}

	table.insert(slot5, function (slot0)
		local slot1, slot2
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), false)

		slot1 = (slot0_1.mapTF.anchoredPosition - slot4_1).magnitude
		slot2 = slot1 > 0 and slot1 / (40 * math.sqrt(slot1))
		slot0_1.twFocusId = LeanTween.move(slot0_1.mapTF, Vector3(slot4_1.x, slot4_1.y, 0), slot2 or 0):setEase(LeanTweenType.easeInOutSine):setOnUpdate(System.Action_float(function (slot0)
			slot0_1:onDragFunction()
		end)):setOnComplete(System.Action(slot0)).uniqueId
	end)
	seriesAsync(slot5, function ()
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), true)

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.SwitchMode = function(slot0_1, slot1, slot2_1)
	local slot3, slot6
	slot0_1.mode = slot1
	slot3 = slot0_1.mode == slot0_0.MODE_NORMAL

	setActive(slot0_1.focusTF, slot3)
	slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.mapTF), slot0_1.mapTF.localScale.x, slot3 and 1 or slot0_1.fullFactor, slot0_0.SCALE_ANIM_TIME):setEase(LeanTweenType.easeInOutSine):setOnUpdate(System.Action_float(function (slot0)
		setLocalScale(slot0_1.mapTF, {
			x = slot0,
			y = slot0,
			z = slot0
		})
	end))

	if not slot3 then
		slot6 = slot0_1:managedTween(LeanTween.move, nil, go(slot0_1.mapTF), Vector3(0, 0, 0), slot0_0.SCALE_ANIM_TIME)
		slot6 = slot6:setEase(LeanTweenType.easeInOutSine)

		slot6:setOnComplete(System.Action(function ()
			if slot2_1 then
				slot2_1()
			end
		end))
	elseif slot2_1 then
		slot2_1()
	end
end

slot0_0.PlayAnim = function(slot0_1, slot1_1, slot2_1)
	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot0_1.swithAnimTF then
				slot1 = slot0_1._loader

				slot1:GetPrefab("ui/OtherworldCoverUI", "", true, function (slot0)
					slot0_1.swithAnimTF = slot0.transform

					setParent(slot0_1.swithAnimTF, slot0_1._tf, false)
					setActive(slot0_1.swithAnimTF, false)
					slot0_2()
				end)
			else
				slot0_2()
			end
		end,
		function (slot0)
			local slot1
			setActive(slot0_1.swithAnimTF, true)

			slot1 = slot0_1.swithAnimTF:Find("yuncaizhuanchang"):GetComponent(typeof(SpineAnimUI))

			slot1:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					if slot2_1 then
						slot2_1()
					end

					setActive(slot0_1.swithAnimTF, false)
				elseif slot0 == "action" and slot1_1 then
					slot1_1()
				end
			end)
			slot1:SetAction("action", 0)
		end
	}, function ()
	end)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.timePage and slot0.timePage:GetLoaded() and slot0.timePage:isShowing() then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.timePage:Destroy()

	slot0.timePage = nil

	slot0.roomPage:Destroy()

	slot0.roomPage = nil

	for slot4, slot5 in pairs(slot0.roomChars) do
		if LeanTween.isTweening(slot5[2]) then
			LeanTween.cancel(slot5[2])
		end
	end

	slot0.roomChars = nil

	if slot0.finishTimer ~= nil then
		slot0.finishTimer:Stop()

		slot0.finishTimer = nil
	end
end

return slot0_0
