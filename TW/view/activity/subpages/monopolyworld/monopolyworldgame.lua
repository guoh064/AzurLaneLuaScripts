local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0
slot0 = class("MonopolyWorldGame")
slot1_0 = 117
slot2_0 = 60
slot3_0 = {
	{
		0,
		4007,
		4008,
		4009,
		4010,
		0
	},
	{
		4005,
		4006,
		0,
		0,
		4011,
		4012
	},
	{
		4004,
		0,
		0,
		0,
		0,
		4013
	},
	{
		4003,
		4002,
		0,
		0,
		4015,
		4014
	},
	{
		0,
		4001,
		4018,
		4017,
		4016,
		0
	}
}
slot4_0 = "mengya"
slot5_0 = "monopoly_world_tip1"
slot6_0 = "monopoly_world_tip2"
slot7_0 = "monopoly_world_tip3"
slot8_0 = 0.6
slot9_0 = "dafuweng_gold"
slot10_0 = "dafuweng_oil"
slot11_0 = "dafuweng_event"
slot12_0 = "dafuweng_walk"
slot13_0 = "dafuweng_stand"
slot14_0 = "dafuweng_walk"
slot15_0 = "dafuweng_run"
slot16_0 = "dafuweng_touch"
slot17_0 = "cell gold"
slot18_0 = "cell move"
slot19_0 = "cell oil"
slot20_0 = "cell event"
slot21_0 = "cell item"
slot22_0 = {
	{
		name = "gulitemengya_1",
		path_length = 1,
		cell_type = slot18_0
	},
	{
		name = "gulitemengya_2",
		path_length = 2,
		cell_type = slot18_0
	},
	{
		name = "gulitemengya_3",
		path_length = 3,
		cell_type = slot18_0
	},
	{
		name = "gulitemengya_daoju",
		cell_type = slot21_0
	},
	{
		name = "gulitemengya_jinbi",
		cell_type = slot17_0
	},
	{
		name = "gulitemengya_mingyun",
		cell_type = slot20_0
	},
	{
		name = "gulitemengya_shiyou",
		cell_type = slot19_0
	}
}
slot23_0 = {
	84180,
	84181,
	84183,
	84179,
	84182
}
slot24_0, slot25_0 = nil

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._binder = slot1
	slot0._tf = slot2
	slot0._event = slot3
	slot0._loader = pg.AutoLoaderMgr.GetInstance():GetBaseLoader()

	slot0:initData()
	slot0:initUI()
	slot0:initEvent()
end

slot0.initData = function(slot0)
	slot0.leftCount = 0
	slot0.inAnimatedFlag = false
	slot0.mapCells = {}
end

slot0.initUI = function(slot0)
	slot0.tplMapCell = findTF(slot0._tf, "tplMapCell")
	slot0.gameTipUI1 = findTF(slot0._tf, "btnStart/desc")

	setText(slot0.gameTipUI1, i18n(slot5_0))

	slot0.gameTipUI2 = findTF(slot0._tf, "bg/desc")

	setText(slot0.gameTipUI2, "")

	slot0.mapContainer = findTF(slot0._tf, "mapContainer")
	slot0.char = findTF(slot0._tf, "mapContainer/char")

	setActive(slot0.char, false)

	slot0.btnStart = findTF(slot0._tf, "btnStart")
	slot0.effectStart = findTF(slot0.btnStart, "gulitemengya_pingmu")
	slot0.btnHelp = findTF(slot0._tf, "topRight/btnHelp")
	slot0.labelLeftCount = findTF(slot0.btnStart, "times")
	slot0.btnBack = findTF(slot0._tf, "leftTop/back")

	slot0:initMap()
	slot0:initChar()
	slot0:initFurn()
end

slot0.initFurn = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot10
	slot1 = findTF(slot0_1._tf, "bg/mask/event"):GetComponent("HScrollSnap")
	slot0_1.bannerCanvas = GetComponent(findTF(slot0_1._tf, "bg/mask"), typeof(CanvasGroup))

	slot1:Init()

	slot2 = findTF(slot1, "content")
	slot3 = findTF(slot1, "item")
	slot4 = findTF(slot0_1._tf, "bg/dots")
	slot5 = findTF(slot0_1._tf, "bg/dot")

	setActive(slot3, false)
	setActive(slot5, false)

	slot0_1.furnItems = {}

	for slot9 = 0, #slot23_0 - 1 do
		cloneTplTo(slot5, slot4)

		slot10 = Instantiate(slot3)
		slot24_0 = pg.furniture_data_template[slot23_0[slot9 + 1]]
		slot25_0 = slot24_0.icon

		GetImageSpriteFromAtlasAsync("ui/monopolyworldui_atlas", slot25_0, findTF(slot10, "img"), true)
		slot1:AddChild(slot10)
		setActive(slot10, true)
		table.insert(slot0_1.furnItems, slot10)
	end

	slot0_1.bannerSnap = slot1
	slot0_1.bannerContent = slot2
	slot0_1.bannerDots = slot4
	slot0_1.furnNames = {}

	for slot9 = 1, #slot23_0 do
		table.insert(slot0_1.furnNames, findTF(slot0_1._tf, "bg/furnName/img" .. slot9))
	end

	slot6 = function()
		for slot3 = 1, #slot23_0 do
			if slot3 == slot0_1.bannerSnap:CurrentScreen() + 1 then
				if not isActive(slot0_1.furnNames[slot3]) then
					setActive(slot0_1.furnNames[slot3], true)
				end
			elseif isActive(slot0_1.furnNames[slot3]) then
				setActive(slot0_1.furnNames[slot3], false)
			end
		end
	end

	slot0_1.funrTimer = Timer.New(slot6, 0.2, -1)

	slot0_1.funrTimer:Start()
	slot6()
end

slot0.initEvent = function(slot0_1)
	onButton(slot0_1._binder, slot0_1.btnStart, function ()
		local slot0
		if slot0_1.inAnimatedFlag then
			return
		end

		if slot0_1.leftCount and slot0_1.leftCount <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

			return
		end

		slot0 = slot0_1

		slot0:changeAnimeState(true)
		setActive(slot0_1.btnStart, true)

		slot0 = slot0_1._event

		slot0:emit(MonopolyWorldScene.ON_START, slot0_1.activity.id, function (slot0)
			if slot0 and slot0 > 0 then
				slot0_1:showRollAnimated(slot0)
			end
		end)
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_monopoly_world.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnBack, function ()
		if not slot0_1.inAnimatedFlag then
			slot0_1._event:emit(BaseUI.ON_BACK)
		end
	end, SFX_PANEL)
	onButton(slot0_1._binder, findTF(slot0_1.char, "click"), function ()
		local slot0
		if not slot0_1.model or slot0_1.inAnimatedFlag then
			return
		end

		slot0 = slot0_1

		slot0:changeCharAction(slot16_0, 1, function ()
			slot0_1:changeCharAction(slot13_0)
		end)
	end, SFX_PANEL)
end

slot0.showRollAnimated = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0_2)
			local slot1
			setActive(slot0_1.effectStart, true)

			slot1 = GetComponent(findTF(slot0_1.btnStart, "anim"), typeof(Animator))

			slot1:Play("start", -1, 0)
			LeanTween.delayedCall(1, System.Action(function ()
				local slot4
				for slot3 = 1, 6 do
					slot4 = findTF(slot0_1.btnStart, "num/" .. slot3)

					if slot3 ~= slot1_1 then
						setActive(slot4, false)
					else
						setActive(slot4, true)
					end
				end
			end))
			LeanTween.delayedCall(2, System.Action(function ()
				slot0_2()
			end))
		end
	}, function ()
		slot0_1.useCount = slot0_1.useCount + 1
		slot0_1.leftCount = slot0_1.leftCount - 1
		slot0_1.step = slot1_1

		slot0_1:updataUI()
		slot0_1:checkCharActive()
	end)
end

slot0.checkCountStory = function(slot0, slot1)
	local slot5, slot2_1
	slot2_1 = slot0.useCount
	slot5 = _.detect(slot0.activity:getDataConfig("story") or {}, function (slot0)
		return slot0[1] == slot2_1
	end)

	if slot5 then
		pg.NewStoryMgr.GetInstance():Play(slot5[2], slot1)
	else
		slot1()
	end
end

slot0.changeAnimeState = function(slot0, slot1)
	if slot1 then
		slot0.btnStart:GetComponent(typeof(Image)).raycastTarget = false
		slot0.inAnimatedFlag = true

		slot0._event:emit(ActivityMainScene.LOCK_ACT_MAIN, true)
	else
		slot0.inAnimatedFlag = false
		slot0.btnStart:GetComponent(typeof(Image)).raycastTarget = true

		slot0._event:emit(ActivityMainScene.LOCK_ACT_MAIN, false)
	end
end

slot0.initMap = function(slot0)
	local slot1, slot6, slot7, slot8, slot13, slot14, slot15, slot16, slot17, slot19
	slot1 = slot3_0
	slot0.mapCells = {}

	for slot5 = 1, #slot1 do
		slot6 = slot5 - 1
		slot7 = {
			x = -slot6 * slot1_0,
			y = -slot6 * slot2_0
		}
		slot8 = slot1[slot5]

		for slot12 = 1, #slot8 do
			slot13 = slot12 - 1
			slot14 = slot8[slot12]

			if slot14 > 0 then
				slot15 = cloneTplTo(slot0.tplMapCell, slot0.mapContainer, tostring(slot14))
				slot16 = Vector2(slot1_0 * slot13 + slot7.x, -slot2_0 * slot13 + slot7.y)
				slot15.localPosition = slot16
				slot17 = pg.activity_event_monopoly_map[slot14].icon
				findTF(slot15, "image"):GetComponent(typeof(Image)).sprite = LoadSprite("ui/monopolyworldui_atlas", slot17)
				slot19 = findTF(slot15, "image"):GetComponent(typeof(Image))

				slot19:SetNativeSize()
				table.insert(slot0.mapCells, {
					col = slot13,
					row = slot6,
					mapId = slot14,
					tf = slot15,
					icon = slot17,
					position = slot16
				})
			end
		end
	end

	table.sort(slot0.mapCells, function (slot0, slot1)
		return slot0.mapId < slot1.mapId
	end)
end

slot0.initChar = function(slot0_1)
	local slot1
	slot1 = slot0_1._loader
	slot0_1.requestChar = slot1:GetSpineChar(slot4_0, true, function (slot0)
		slot0_1.model = slot0
		slot0_1.model.transform.localScale = Vector3.one
		slot0_1.model.transform.localPosition = Vector3.zero

		slot0_1.model.transform:SetParent(slot0_1.char, false)

		slot0_1.anim = slot0_1.model:GetComponent(typeof(SpineAnimUI))

		slot0_1:changeCharAction(slot13_0, 0, nil)
		slot0_1:checkCharActive()

		if slot0_1.pos then
			slot0_1:updataCharDirect(slot0_1.pos, false)
		end
	end)
end

slot0.updataCharDirect = function(slot0, slot1, slot2)
	local slot4
	if slot0.model then
		slot3 = slot0.mapCells[slot1].position
		slot4 = slot1 + 1 > #slot0.mapCells and 1 or slot1 + 1
		slot5 = slot0.mapCells[slot4]
		slot0.char.localScale = Vector3(slot0:getMoveType(slot0.mapCells[slot1].mapId, slot0.mapCells[slot4].mapId, slot2) or slot0.char.localScale.x, slot0.char.localScale.y, slot0.char.localScale.z)
	end
end

slot0.getMoveType = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot11, slot16
	slot4 = slot3_0
	slot5 = {}
	slot6 = {}

	for slot10 = 1, #slot4 do
		slot11 = slot4[slot10]

		for slot15 = 1, #slot11 do
			slot16 = slot11[slot15]

			if slot16 == slot1 then
				slot5 = {
					x = slot15,
					y = slot10
				}
			end

			if slot16 == slot2 then
				slot6 = {
					x = slot15,
					y = slot10
				}
			end
		end
	end

	slot7 = nil

	if slot5.y < slot6.y then
		slot7 = -slot8_0
	elseif slot6.y < slot5.y then
		slot7 = slot8_0
	elseif slot5.x < slot6.x then
		slot7 = slot8_0
	elseif slot6.x < slot5.x then
		slot7 = -slot8_0
	end

	return slot7
end

slot0.checkCharActive = function(slot0_1)
	if slot0_1.anim then
		if slot0_1.effectId and slot0_1.effectId > 0 then
			slot0_1:changeAnimeState(true)
			slot0_1:checkEffect(function ()
				slot0_1:changeAnimeState(false)
				slot0_1:checkCharActive()
			end)
		elseif slot0_1.step and slot0_1.step > 0 then
			slot0_1:changeAnimeState(true)
			slot0_1:checkStep(function ()
				slot0_1:changeAnimeState(false)
				slot0_1:checkCharActive()
			end)
		elseif slot0_1.activity then
			slot0_1.activity = getProxy(ActivityProxy):getActivityById(slot0_1.activity.id)

			slot0_1:updataActivity(slot0_1.activity)
		end
	end
end

slot0.firstUpdata = function(slot0, slot1)
	slot0:activityDataUpdata(slot1)
	slot0:updataUI()
	slot0:updataChar()
	slot0:checkCharActive()
end

slot0.updataActivity = function(slot0, slot1)
	slot0:activityDataUpdata(slot1)
	slot0:updataUI()
end

slot0.activityDataUpdata = function(slot0, slot1)
	local slot8
	slot0.activity = slot1
	slot0.totalCnt = math.ceil((pg.TimeMgr.GetInstance():GetServerTime() - slot0.activity.data1) / 86400) * slot0.activity:getDataConfig("daily_time") + slot0.activity.data1_list[1]
	slot0.useCount = slot0.activity.data1_list[2]
	slot0.leftCount = slot0.totalCnt - slot0.useCount

	if slot0.turnCnt and slot0.turnCnt ~= slot0.activity.data1_list[3] - 1 then
		slot0.autoShowScreen = nil
	end

	slot0.turnCnt = slot0.activity.data1_list[3] - 1
	slot0.leftDropShipCnt = 8 - slot0.turnCnt
	slot8 = slot0.activity.data2_list[2]
	slot0.advanceTotalCnt = #slot1:getDataConfig("reward")
	slot0.isAdvanceRp = slot0.advanceTotalCnt - slot8 > 0
	slot9 = slot0.activity.data2_list[1]
	slot0.leftAwardCnt = slot9 - slot8
	slot0.advanceRpCount = math.max(0, math.min(slot9, slot0.advanceTotalCnt) - slot8)
	slot0.commonRpCount = math.max(0, slot9 - slot0.advanceTotalCnt) - math.max(0, slot8 - slot0.advanceTotalCnt)
	slot10 = slot1:getDataConfig("reward_time")
	slot0.nextredPacketStep = slot10 - slot0.useCount % slot10
	slot0.pos = slot0.activity.data2
	slot0.lastPos = slot0.pos
	slot0.step = slot0.activity.data3
	slot0.effectId = slot0.activity.data4
end

slot0.checkStep = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.step > 0 then
		slot2 = slot0_1._event

		slot2:emit(MonopolyWorldScene.ON_MOVE, slot0_1.activity.id, function (slot0, slot1_2, slot2)
			slot0_1.step = slot0
			slot0_1.lastPos = slot0_1.pos
			slot0_1.pos = slot1_2[#slot1_2]
			slot0_1.effectId = slot2

			seriesAsync({
				function (slot0)
					local slot1
					slot1 = #slot1_2 > 3 and slot15_0

					slot0_1:moveCharWithPaths(slot1_2, slot1 or slot14_0, slot0)
				end,
				function (slot0)
					if slot1_2 and #slot1_2 > 0 and slot0_1.pos == 1 then
						slot0_1.turnCnt = slot0_1.turnCnt + 1

						setText(findTF(slot0_1._tf, "topRight/times"), tostring(slot0_1.turnCnt))
						slot0_1:changeBg()
					end

					if isActive(slot0_1.effectStart) then
						setActive(slot0_1.effectStart, false)
						setActive(slot0_1.effectStart, true)
						LeanTween.delayedCall(1, System.Action(function ()
							for slot3 = 1, 6 do
								setActive(findTF(slot0_1.btnStart, "num/" .. slot3), false)
							end
						end))
						LeanTween.delayedCall(2, System.Action(function ()
							setActive(slot0_1.effectStart, false)
						end))
					end

					slot0_1:checkEffect(slot0)
				end
			}, function ()
				if slot1_1 then
					slot1_1()
				end
			end)
		end)
	else
		if slot0_1.pos == 1 then
			slot0_1.turnCnt = slot0_1.turnCnt + 1

			slot0_1:changeBg()
		end

		if slot1_1 then
			slot1_1()
		end
	end
end

slot0.updataUI = function(slot0)
	local slot1, slot2, slot5
	setText(slot0.labelLeftCount, slot0.leftCount)

	slot1 = slot0.activity:getDataConfig("daily_time")
	slot25_0 = slot24_0.icon

	if slot0.turnCnt and slot0.turnCnt < #slot23_0 then
		slot24_0 = pg.furniture_data_template[slot23_0[slot0.turnCnt + 1]]

		setText(slot0.gameTipUI2, i18n(slot6_0, slot1, 1))
	else
		setText(slot0.gameTipUI2, i18n(slot7_0, slot1))
	end

	if slot0.leftCount and slot0.leftCount > 0 then
		setActive(findTF(slot0.btnStart, "img3"), true)
		setActive(findTF(slot0.btnStart, "img4"), false)
	else
		setActive(findTF(slot0.btnStart, "img3"), false)
		setActive(findTF(slot0.btnStart, "img4"), true)
	end

	slot5 = slot0.turnCnt

	setText(findTF(slot0._tf, "topRight/times"), tostring(slot5))

	for slot5 = 1, #slot0.furnItems do
		if slot5 <= slot0.turnCnt then
			setActive(findTF(slot0.furnItems[slot5], "got"), true)
		else
			setActive(findTF(slot0.furnItems[slot5], "got"), false)
		end
	end

	if slot0.bannerSnap.StartingScreen == 0 and not slot0.bannerInit then
		if slot0.turnCnt < #slot23_0 then
			slot0.bannerSnap.StartingScreen = slot0.turnCnt % 5 + 1
			slot0.bannerInit = true
		else
			slot0.bannerSnap.autoSnap = 5
		end
	elseif slot0.bannerSnap:CurrentScreen() ~= slot0.turnCnt and slot0.turnCnt < #slot23_0 then
		slot2 = slot0.turnCnt % 5 - slot0.bannerSnap:CurrentScreen()

		for slot6 = 1, math.abs(slot2) do
			if math.sign(slot2) > 0 then
				slot0.bannerSnap:NextScreen(true)
			else
				slot0.bannerSnap:PreviousScreen(true)
			end
		end
	end

	if slot0.turnCnt >= #slot23_0 then
		if slot0.bannerCanvas.blocksRaycasts ~= true then
			slot0.bannerCanvas.blocksRaycasts = true
		end

		if not isActive(findTF(slot0._tf, "bg/dots")) then
			slot0.bannerSnap:NextScreen(true)
			setActive(findTF(slot0._tf, "bg/dots"), true)
		end
	else
		if slot0.bannerCanvas.blocksRaycasts == true then
			slot0.bannerCanvas.blocksRaycasts = false
		end

		if isActive(findTF(slot0._tf, "bg/dots")) then
			setActive(findTF(slot0._tf, "bg/dots"), false)
		end
	end

	slot0:changeBg()
end

slot0.updataChar = function(slot0)
	slot0.char.localPosition = slot0.mapCells[slot0.pos].position

	if not isActive(slot0.char) then
		SetActive(slot0.char, true)
		slot0.char:SetAsLastSibling()
	end

	if slot0.model then
		slot0:updataCharDirect(slot0.pos, false)
	end
end

slot0.getEffectTf = function(slot0, slot1, slot2)
	local slot7, slot8
	for slot6 = 1, #slot22_0 do
		slot7 = slot22_0[slot6]

		if slot7.cell_type == slot1 then
			slot8 = slot7.name

			if not slot2 then
				return findTF(slot0._tf, "mapContainer/effect/" .. slot8)
			elseif slot2 == slot7.path_length then
				return findTF(slot0._tf, "mapContainer/effect/" .. slot8)
			end
		end
	end

	return nil
end

slot0.checkEffect = function(slot0_1, slot1)
	if slot0_1.effectId > 0 then
		local slot2_1, slot3_1, slot4_1, slot5_1
		slot2_1 = slot0_1.mapCells[slot0_1.pos]
		slot3_1, slot4_1 = slot0_1:getActionName(slot2_1.icon)
		slot5_1 = pg.activity_event_monopoly_event[slot0_1.effectId].story

		seriesAsync({
			function (slot0_2)
				local slot1
				if slot3_1 then
					slot1 = slot0_1

					slot1:changeCharAction(slot3_1, 1, function ()
						slot0_1:changeCharAction(slot13_0, 0, nil)
						slot0_2()
					end)
				end

				if slot4_1 then
					slot1 = slot0_1:getEffectTf(slot4_1)

					if slot1 then
						slot1.anchoredPosition = Vector2(slot2_1.position.x, slot2_1.position.y)

						setActive(slot1, false)
						setActive(slot1, true)
					end
				end

				if not slot3_1 and not slot4_1 then
					slot0_2()
				elseif not slot3_1 and slot4_1 then
					LeanTween.delayedCall(1, System.Action(function ()
						slot0_2()
					end))
				end
			end,
			function (slot0)
				if slot5_1 and tonumber(slot5_1) ~= 0 then
					pg.NewStoryMgr.GetInstance():Play(slot5_1, slot0, true, true)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1:triggerEfeect(slot0)
			end,
			function (slot0)
				slot0_1:checkCountStory(slot0)
			end,
			function (slot0)
				if slot0_1.pos == 1 then
					slot0_1:changeBg()
				end

				slot0()
			end
		}, slot1)

		return
	end

	if slot1 then
		slot1()
	end
end

slot0.triggerEfeect = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1._event

	slot2:emit(MonopolyWorldScene.ON_TRIGGER, slot0_1.activity.id, function (slot0_2, slot1)
		if slot0_2 and #slot0_2 >= 0 then
			local slot2_2
			slot0_1.effectId = slot1
			slot0_1.lastPos = slot0_1.pos
			slot0_1.pos = slot0_2[#slot0_2]

			if #slot0_2 > 0 then
				print()
			end

			slot2_2 = slot0_1
			slot2_2 = slot2_2:getEffectTf(slot18_0, #slot0_2)

			seriesAsync({
				function (slot0_3)
					if slot2_2 then
						setActive(slot2_2, false)
						setActive(slot2_2, true)

						slot2_2.anchoredPosition = slot0_1.mapCells[slot0_1.lastPos].position

						LeanTween.delayedCall(1, System.Action(function ()
							slot0_3()
						end))
					else
						slot0_3()
					end
				end,
				function (slot0)
					slot0_1:moveCharWithPaths(slot0_2, slot12_0, slot0)
				end
			}, function ()
				if slot2_2 then
					-- Nothing
				end

				slot1_1()
			end)
		end
	end)
end

slot0.changeBg = function(slot0)
	local slot1, slot6, slot8
	slot1 = slot0.turnCnt and slot0.turnCnt % 5 + 1
	slot1 = slot1 or 1

	for slot5 = 1, 5 do
		slot6 = findTF(slot0._tf, "bg/img" .. slot5)
		slot8 = GetComponent(slot6, typeof(Image)).color.a

		if slot5 == slot1 then
			if slot8 ~= 1 then
				LeanTween.alpha(slot6, 1, 0.5)
			end
		elseif slot8 ~= 0 then
			LeanTween.alpha(slot6, 0, 0.5)
		end
	end
end

slot0.toMoveCar = function(slot0)
	if not slot0.targetPosition then
		return
	end

	slot2 = math.abs(slot0.targetPosition.y - slot0.char.localPosition.y)

	if math.abs(slot0.targetPosition.x - slot0.char.localPosition.x) <= 6.5 and slot2 <= 6.5 then
		slot0.targetPosition = nil

		if slot0.moveComplete then
			slot0:updataCharDirect(slot0.targetPosIndex, true)
			slot0.moveComplete()
		end
	end

	slot0.speedX = math.abs(slot0.baseSpeedX) < math.abs(slot0.speedX + slot0.baseASpeedX) and slot0.baseSpeedX or slot0.speedX + slot0.baseASpeedX
	slot0.speedY = math.abs(slot0.baseSpeedY) < math.abs(slot0.speedY + slot0.baseASpeedY) and slot0.baseSpeedY or slot0.speedY + slot0.baseASpeedY
	slot3 = slot0.char.localPosition
	slot0.char.localPosition = Vector3(slot3.x + slot0.speedX, slot3.y + slot0.speedY, 0)
end

slot0.checkPathTurn = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1 + 1 > #slot0.mapCells and 1 or slot1 + 1
	slot3 = slot1 - 1 < 1 and #slot0.mapCells
	slot3 = slot3 or slot1 - 1

	if slot0.mapCells[slot2].col == slot0.mapCells[slot3].col or slot0.mapCells[slot2].row == slot0.mapCells[slot3].row then
		return false
	end

	return true
end

slot0.moveCharWithPaths = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4, slot5_1
	if not slot1_1 or #slot1_1 <= 0 then
		if slot3 then
			slot3()
		end

		return
	end

	slot4 = {}

	if slot1_1[1] - 1 < 1 then
		slot5_1 = #slot0_1.mapCells

		if not slot5_1 then
			slot5_1 = slot1_1[1] - 1
		end
	end

	for slot9_1 = 1, #slot1_1 do
		local slot10_1
		slot10_1 = slot0_1.mapCells[slot1_1[slot9_1]]

		table.insert(slot4, function (slot0_2)
			local slot1
			slot0_1:changeCharAction(slot2_1, 0, nil)
			slot0_1:updataCharDirect(slot5_1, true)

			slot5_1 = slot1_1[slot9_1]
			slot1 = nil

			LeanTween.moveLocal(go(slot0_1.char), slot10_1.tf.localPosition, slot2_1 == slot12_0 and 0.9 or slot2_1 == slot14_0 and 0.9 or 0.5):setEase(LeanTweenType.linear):setOnComplete(System.Action(function ()
				if slot2_1 == slot14_0 then
					LeanTween.delayedCall(0.05, System.Action(function ()
						slot0_2()
					end))
				else
					slot0_2()
				end
			end))
		end)

		if slot9_1 == #slot1_1 then
			table.insert(slot4, function (slot0)
				slot0_1:changeCharAction(slot13_0, 0, nil)
				slot0_1:updataCharDirect(slot1_1[slot9_1], false)
				slot0()
			end)
		end
	end

	seriesAsync(slot4, slot3)
end

slot0.changeCharAction = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4
	if slot0_1.actionName == slot1 and slot0_1.actionName ~= slot14_0 then
		return
	end

	slot0_1.actionName = slot1
	slot4 = slot0_1.anim

	slot4:SetActionCallBack(nil)

	slot4 = slot0_1.anim

	slot4:SetAction(slot1, 0)

	slot4 = slot0_1.anim

	slot4:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			if slot2_1 == 1 then
				slot0_1.anim:SetActionCallBack(nil)
				slot0_1.anim:SetAction(slot13_0, 0)
			end

			if slot3_1 then
				slot3_1()
			end
		end
	end)

	if slot2_1 ~= 1 and slot3_1 then
		slot3_1()
	end
end

slot0.getActionName = function(slot0, slot1)
	if slot1 == "icon_1" then
		return slot11_0, slot21_0
	elseif slot1 == "icon_2" then
		return slot9_0, slot17_0
	elseif slot1 == "icon_3" then
		return slot11_0, slot20_0
	elseif slot1 == "icon_4" then
		return slot11_0, slot21_0
	elseif slot1 == "icon_5" then
		return slot10_0, slot19_0
	elseif slot1 == "icon_6" then
		return nil, nil
	end
end

slot0.dispose = function(slot0)
	local slot5
	if slot0.requestChar then
		slot0._loader:CancelRequest(slot0.requestChar)

		slot0.requestChar = nil
	end

	if slot0.funrTimer then
		slot0.funrTimer:Stop()

		slot0.funrTimer = nil
	end

	for slot4 = 1, 5 do
		slot5 = findTF(slot0._tf, "bg/img" .. slot4)

		if LeanTween.isTweening(slot5) then
			LeanTween.cancel(slot5)
		end
	end
end

return slot0
