local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
slot0 = class("MonopolyCar2024Game")
slot1_0 = 88
slot2_0 = 43
slot3_0 = "redcar"
slot4_0 = MonopolyCar2024Const.map_dic
slot5_0 = 0.6
slot6_0 = {
	"sitelasibao_2",
	"u96_4",
	"xiafei_4"
}
slot7_0 = {
	Vector3(56, 121, 0),
	Vector3(-557, -447, 0),
	Vector3(590, -344, 0)
}
slot8_0 = "B-stand"
slot9_0 = "F-stand"
slot10_0 = "B-walk"
slot11_0 = "F-walk"

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._tf = slot2
	slot0._event = slot3

	pg.DelegateInfo.New(slot0)

	slot0._loader = pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
	slot0.cg = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.maskTr = findTF(slot0._tf.parent, "mask")
	slot0.pickPage = slot0:NewPickPage(slot2, slot3)
	slot0.bubblePage = slot0:NewBubblePage(slot2, slot3)
	slot0.awardWindow = AwardWindow.New(slot2, slot3)
	slot0.resultPage = MonopolyCar2024TotalRewardPanel.New(slot2, slot3)
	slot0.awardCollector = MonopolyCar2024GameAwardCollector.New()

	slot0:UpdateActData(slot1)
end

slot0.UpdateStory = function(slot0)
end

slot0.NewBubblePage = function(slot0, slot1, slot2)
	return MonopolyCar2024BubblePage.New(slot1:Find("bubble"), slot2)
end

slot0.NewPickPage = function(slot0, slot1, slot2)
	return MonopolyCar2024PickPage.New(slot1, slot2)
end

slot0.emit = function(slot0, ...)
	slot0._event:emit(...)
end

slot0.UpdateActData = function(slot0, slot1)
	slot0.actId = slot1.id
	slot0.totalCnt = math.ceil((pg.TimeMgr.GetInstance():GetServerTime() - slot1.data1) / 86400) * slot1:getDataConfig("daily_time") + (slot1.data1_list[1] or 0)
	slot0.useCount = slot1.data1_list[2] or 0
	slot0.leftCount = slot0.totalCnt - slot0.useCount
	slot0.dialogRecorder = slot1.data4_list
	slot0.pickCharList = slot1.data3_list
	slot0.pos = math.max(slot1.data2, 1)
	slot0.step = slot1.data3 or 0
	slot0.effectId = slot1.data4 or 0
	slot0.turnCnt = slot1.data1_list[3] or 0
	slot0.selectedShipId = slot1.data1_list[4] or 0
	slot0.storys = slot1:getDataConfig("story") or {}
	slot0.lapReward = slot1:getDataConfig("sum_lap_reward_show") or {}
	slot0.titles = {
		i18n("MonopolyCar2024Game_title1"),
		i18n("MonopolyCar2024Game_title2")
	}
	slot0.pickableShipId = _.map(slot1:getDataConfig("ship_reward"), function (slot0)
		return slot0[1]
	end)
	slot0.spEvents = {}
	slot7 = ipairs
	slot8 = slot1:getDataConfig("ship_dialog") or {}

	for slot10, slot11 in slot7(slot8) do
		slot0.spEvents[slot11[1]] = slot11[2]
	end

	slot0.cacheTurnCnt = slot0.turnCnt
end

slot0.Setup = function(slot0_1)
	slot0_1:BlocksRaycasts(false)
	seriesAsync({
		function (slot0)
			slot0_1:InitUI()
			slot0_1:InitMap()
			slot0_1:InitCar(slot0)
		end,
		function (slot0)
			slot0_1:InitCheerLeaders(slot0)
		end,
		function (slot0)
			slot0_1:OnEnterDone(slot0)
		end,
		function (slot0)
			slot0_1:RegisterUI()
			slot0_1:UpdateUI()
			slot0_1:SetUpMainLoop()
			slot0_1:CheckEventAndMove(slot0)
		end,
		function (slot0)
			slot0_1:CheckSpEvent({
				finished = true,
				shipId = slot0_1.selectedShipId
			}, slot0)
		end,
		function (slot0)
			slot0_1:CheckPickCharacter(slot0)
		end,
		function (slot0)
			slot0_1:InitDone(slot0)
		end,
		function (slot0)
			slot0_1:CheckMainStorys(slot0)
		end
	}, function ()
		slot0_1:BlocksRaycasts(true)
	end)
end

slot0.CheckMainStorys = function(slot0, slot1)
	slot1()
end

slot0.OnEnterDone = function(slot0, slot1)
	slot1()
end

slot0.InitDone = function(slot0, slot1)
	slot1()
end

slot0.InitCheerLeaders = function(slot0_1, slot1)
	local slot2
	slot2 = {}
	slot0_1.cheerLeaders = {}
	slot0_1.requestDic = {}

	for slot6_1, slot7_1 in ipairs(slot6_0) do
		table.insert(slot2, function (slot0_2)
			local slot3
			slot3 = slot0_1._loader
			slot0_1.requestDic[slot7_1] = slot3:GetSpineChar(slot7_1, true, function (slot0)
				local slot1
				slot1 = slot0
				slot1.transform.localScale = Vector3(0.6, 0.6, 1)
				slot1.transform.localPosition = slot7_0[slot6_1]

				slot1.transform:SetParent(slot0_1._tf, false)
				slot1:GetComponent(typeof(SpineAnimUI)):SetAction("stand", 0)

				slot0_1.cheerLeaders[slot7_1] = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0.SetUpMainLoop = function(slot0)
	if not slot0.handle then
		slot0.handle = UpdateBeat:CreateListener(slot0.Update, slot0)
	end

	UpdateBeat:AddListener(slot0.handle)
end

slot0.Update = function(slot0)
	slot0:MoveCar()
end

slot0.InitUI = function(slot0)
	slot0.tplMapCell = findTF(slot0._tf, "mapContainer/tplMapCell")
	slot0.mapContainer = findTF(slot0._tf, "mapContainer")
	slot0.car = findTF(slot0._tf, "mapContainer/char")
	slot0.btnStart = findTF(slot0._tf, "btnStart")
	slot0.btnHelp = findTF(slot0._tf, "btnHelp")
	slot0.topTr = slot0._tf.parent:Find("top")
	slot0.btnAuto = findTF(slot0.topTr, "btnAuto")
	slot1 = findTF(slot0.topTr, "btnAuto")
	slot0.btnAutoImg = slot1:GetComponent(typeof(Image))
	slot0.btnAutoSel = findTF(slot0.topTr, "btnAuto/Text")
	slot0.btnAutoAct = findTF(slot0.topTr, "btnAuto/actvie")
	slot0.btnBack = findTF(slot0._tf.parent, "adapt_1/btnBack")
	slot0.labelLeftCount = findTF(slot0.btnStart, "Text")
	slot0.register = findTF(slot0._tf, "register")
	slot0.registerTxt = findTF(slot0._tf, "register/Text")
	slot0.rollStep = findTF(slot0._tf, "step")
	slot0.hideList = {
		slot0.btnStart,
		slot0.btnHelp,
		slot0.btnBack,
		slot0.btnAuto,
		slot0.register
	}

	slot0:SetRollStepAct(false)
end

slot0.RegisterUI = function(slot0_1)
	onButton(slot0_1, slot0_1.btnStart, function ()
		if slot0_1.leftCount and slot0_1.leftCount <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

			return
		end

		slot0_1:Roll()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_monopoly_car2024.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnAuto, function ()
		if slot0_1.autoFlag then
			slot0_1:DisableAuto()
		else
			slot0_1:EnableAuto()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(BaseUI.ON_CLOSE)
	end, SFX_BACK)
	onButton(slot0_1, slot0_1.register, function ()
		slot0_1.awardWindow:ExecuteAction("Flush", slot0_1.lapReward, slot0_1.turnCnt - 1, slot0_1.titles)
	end, SFX_PANEL)
	slot0_1:UpdateAutoBtn()
end

slot0.DisableAuto = function(slot0)
	slot0.autoFlag = false

	slot0:DisplayResult()
	slot0:UpdateAutoBtn()
end

slot0.EnableAuto = function(slot0)
	if slot0.rolling then
		return
	end

	if slot0.leftCount <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

		return
	end

	if slot0.useCount < 10 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("MonopolyCar2024Game_lock_auto_tip", slot0.useCount))

		return
	end

	slot0.awardCollector:SetUp()

	slot0.autoFlag = true

	slot0:RollAuto()
	slot0:UpdateAutoBtn()
	pg.TipsMgr.GetInstance():ShowTips(i18n("MonopolyCar2024Game_open_auto_tip"))
end

slot0.UpdateAutoBtn = function(slot0)
	slot1 = slot0.useCount >= 10

	setActive(slot0.btnAutoSel, slot1)

	slot0.btnAutoImg.enabled = not slot1

	setActive(slot0.btnAutoAct, slot0.autoFlag)
end

slot0.DisplayResult = function(slot0)
	local slot1
	slot1 = slot0.awardCollector:Fetch()

	if #slot1 <= 0 then
		return
	end

	slot0.resultPage:ExecuteAction("Show", slot1)
end

slot0.RollAuto = function(slot0_1)
	if not slot0_1.autoFlag then
		return
	end

	if slot0_1.leftCount <= 0 then
		slot0_1.autoFlag = false

		slot0_1:DisplayResult()
		slot0_1:UpdateAutoBtn()

		return
	end

	slot0_1:Roll(function ()
		slot0_1:RollAuto()
	end)
end

slot0.BlocksRaycasts = function(slot0, slot1)
	slot0.cg.blocksRaycasts = slot1

	setActive(slot0.maskTr, not slot1)

	slot0.isBlocksRaycasts = not slot1
end

slot0.Roll = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = 0

	slot0_1:BlocksRaycasts(false)

	slot0_1.rolling = true

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:emit(MonopolyCar2024Mediator.ON_START, slot0_1.actId, function (slot0)
				if slot0 and slot0 > 0 then
					slot2_1 = slot0

					slot0_2()
				end
			end)
		end,
		function (slot0)
			slot0_1:PlayRollAnimation(slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:CheckSpEvent({
				result = slot2_1,
				shipId = slot0_1.selectedShipId
			}, slot0)
		end,
		function (slot0)
			slot0_1:CheckEventAndMove(slot0)
		end,
		function (slot0)
			slot0_1:CheckSpStory(slot0_1.selectedShipId, slot0)
		end,
		function (slot0)
			slot0_1:CheckSpEvent({
				finished = true,
				shipId = slot0_1.selectedShipId
			}, slot0)
		end,
		function (slot0)
			slot0_1:CheckMainStorys(slot0)
		end
	}, function ()
		slot0_1:UpdateAutoBtn()
		slot0_1:BlocksRaycasts(true)

		slot0_1.rolling = false

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.CheckSpStory = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot7, slot8, slot10, slot11
	slot3 = slot0_1.mapCells[slot0_1.pos]

	if not slot3 then
		slot2_1()

		return
	end

	slot7 = _.detect(pg.activity_event_monopoly_map[slot3.mapId].ship_event, function (slot0)
		return slot0[1] == slot1_1
	end)

	if not slot7 then
		slot2_1()

		return
	end

	slot8 = slot7[2] or {}

	if #slot8 <= 0 then
		slot2_1()

		return
	end

	slot10 = slot8[math.random(1, #slot8)]

	slot0_1:HideOrShowUI(false)

	slot11 = function()
		slot0_1:HideOrShowUI(true)
		slot2_1()
	end

	if slot0_1.autoFlag then
		pg.NewStoryMgr.GetInstance():ForceAutoPlay(slot10, slot11, true, true)
	else
		pg.NewStoryMgr.GetInstance():Play(slot10, slot11, true)
	end
end

slot0.PlayRollAnimation = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot6_1
	setText(findTF(slot0_1.rollStep, "animroot/Image/Text"), "00")

	slot3_1 = slot0_1.btnStart
	slot3_1 = slot3_1:GetComponent(typeof(Animation))
	slot4_1 = slot3_1:GetComponent(typeof(DftAniEvent))
	slot5_1 = findTF(slot0_1.rollStep, "animroot")
	slot5_1 = slot5_1:GetComponent(typeof(Animation))
	slot6_1 = slot5_1:GetComponent(typeof(DftAniEvent))

	slot6_1:SetTriggerEvent(function ()
		setText(findTF(slot0_1.rollStep, "animroot/Image/Text"), "0" .. slot1_1)
	end)
	seriesAsync({
		function (slot0_2)
			slot4_1:SetEndEvent(function ()
				setActive(slot0_1.btnStart, false)
				slot0_2()
			end)
			slot3_1:Play("anim_monopolycar_mainui_btn_hide")
		end,
		function (slot0)
			slot0_1:SetRollStepAct(true)
			slot0()
		end,
		function (slot0_2)
			slot6_1:SetEndEvent(function ()
				slot0_2()
			end)
			slot5_1:Play("anim_monopolycar_mainui_step_0" .. slot1_1)
		end,
		function (slot0_2)
			slot6_1:SetEndEvent(function ()
				slot0_1:SetRollStepAct(false)
				slot0_2()
			end)
			slot5_1:Play("anim_monopolycar_mainui_step_hide")
		end
	}, function ()
		setActive(slot0_1.btnStart, true)
		slot3_1:Play("anim_monopolycar_mainui_btn_show")
		slot2_1()
	end)
end

slot0.SetRollStepAct = function(slot0, slot1)
	setActive(slot0.rollStep, slot1)
end

slot0.CheckEventAndMove = function(slot0_1, slot1_1)
	local slot2
	slot2 = function()
		slot0_1:CheckEventAndMove(slot1_1)
	end

	if slot0_1.selectedShipId == 0 then
		slot0_1:CheckPickCharacter(slot2)
	elseif slot0_1.effectId and slot0_1.effectId > 0 then
		slot0_1:CheckEvent(slot2)
	elseif slot0_1.step and slot0_1.step > 0 then
		slot0_1:CheckMove(slot2)
	else
		slot1_1()
	end
end

slot0.CheckEvent = function(slot0_1, slot1)
	local slot2, slot3_1
	if not slot0_1.effectId or slot0_1.effectId <= 0 then
		if slot1 then
			slot1()
		end

		return
	end

	slot2 = slot0_1.mapCells[slot0_1.pos]
	slot3_1 = {}

	seriesAsync({
		function (slot0)
			local slot1
			slot1 = pg.activity_event_monopoly_event[slot0_1.effectId].story

			if not slot1 or tonumber(slot1) == 0 then
				slot0()

				return
			end

			slot0_1:HideOrShowUI(false)

			if slot0_1.autoFlag then
				pg.NewStoryMgr.GetInstance():ForceAutoPlay(slot1, slot0, true, true)
			else
				pg.NewStoryMgr.GetInstance():Play(slot1, slot0, true, true)
			end
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:HideOrShowUI(true)

			slot1 = slot0_1

			slot1:TriggerEvent(function (slot0)
				slot3_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:ReadyMoveCar(slot3_1, slot0)
		end,
		function (slot0)
			slot0_1:CheckCountStory(slot0)
		end
	}, slot1)
end

slot0.HideOrShowUI = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.hideList) do
		setActive(slot6, slot1)
	end
end

slot0.TriggerEvent = function(slot0, slot1_1)
	slot0:emit(MonopolyCar2024Mediator.ON_TRIGGER, slot0.actId, function (slot0, slot1)
		if slot0 and #slot0 >= 0 then
			slot1_1(slot0)
		end
	end)
end

slot0.CheckCountStory = function(slot0, slot1)
	local slot4, slot2_1
	slot2_1 = slot0.useCount
	slot4 = _.detect(slot0.storys, function (slot0)
		return slot0[1] == slot2_1
	end)

	if slot4 then
		pg.NewStoryMgr.GetInstance():Play(slot4[2], slot1)
	else
		slot1()
	end
end

slot0.CheckSpEvent = function(slot0, slot1, slot2)
	if slot1.result and slot1.result > 0 then
		slot0:CheckRollResultForSpEvent(slot1.result, slot1.shipId)

		if slot2 then
			slot2()
		end
	elseif slot1.repeatChat then
		slot0:CheckRepeatCharForSpEvent(slot1.shipId)

		if slot2 then
			slot2()
		end
	elseif slot1.finished then
		slot0:CheckFinishedForSpEvent(slot1.shipId)

		if slot2 then
			slot2()
		end
	elseif slot2 then
		slot2()
	end
end

slot0.CheckFinishedForSpEvent = function(slot0, slot1)
	local slot2
	if slot0.turnCnt <= slot0.cacheTurnCnt then
		return
	end

	slot0.cacheTurnCnt = slot0.turnCnt
	slot2 = _.select(slot0.spEvents[slot1], function (slot0)
		return slot0[1] == 4
	end)

	if #slot2 <= 0 then
		return
	end

	slot0.bubblePage:Show(slot0.actId, slot1, slot0:GetUnReadDialogue(slot2[1][2] or {}))
end

slot0.CheckRepeatCharForSpEvent = function(slot0, slot1)
	local slot2
	if not table.contains(slot0.pickCharList, slot1) then
		return
	end

	slot2 = _.select(slot0.spEvents[slot1] or {}, function (slot0)
		return slot0[1] == 5
	end)

	if #slot2 <= 0 then
		return
	end

	slot0.bubblePage:Show(slot0.actId, slot1, slot0:GetUnReadDialogue(slot2[1][2] or {}))
end

slot0.GetUnReadDialogue = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		if not table.contains(slot0.dialogRecorder, slot7) then
			table.insert(slot2, slot7)
		end
	end

	if #slot2 <= 0 then
		return slot1[math.random(1, #slot1)]
	end

	return slot2[math.random(1, #slot2)]
end

slot0.CheckRollResultForSpEvent = function(slot0, slot1_1, slot2)
	local slot4, slot3_1
	slot3_1 = {
		{
			1,
			2
		},
		{
			3,
			4
		},
		{
			5,
			6
		}
	}

	assert(slot0.spEvents[slot2], slot2)

	slot4 = _.select(slot0.spEvents[slot2] or {}, function (slot0)
		local slot1
		slot1 = slot3_1[slot0[1]]
		slot1 = slot1 or {
			99,
			99
		}

		return slot1_1 == slot1[1] or slot1_1 == slot1[2]
	end)

	if #slot4 <= 0 then
		return
	end

	slot0.bubblePage:Show(slot0.actId, slot2, slot0:GetUnReadDialogue(slot4[1][2] or {}))
end

slot0.CheckMove = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = {}

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:emit(MonopolyCar2024Mediator.ON_MOVE, slot0_1.actId, function (slot0, slot1, slot2)
				if not slot0 or not slot1 or not slot2 then
					warning(slot0, slot1, slot2)

					return
				end

				slot2_1 = slot1

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:ReadyMoveCar(slot2_1, slot0)
		end
	}, slot1)
end

slot0.ReadyMoveCar = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5_1, slot6_1
	if not slot1_1 or #slot1_1 <= 0 then
		if slot2 then
			slot2()
		end

		return
	end

	slot3 = {}
	slot4 = slot0_1.car.localPosition
	slot5_1 = {}
	slot6_1 = {}

	for slot10_1 = 1, #slot1_1 do
		if slot0_1:CheckPathTurn(slot1_1[slot10_1]) then
			table.insert(slot5_1, slot0_1.mapCells[slot1_1[slot10_1]].position)
			table.insert(slot6_1, slot1_1[slot10_1])
		elseif slot10_1 == #slot1_1 then
			table.insert(slot5_1, slot0_1.mapCells[slot1_1[slot10_1]].position)
			table.insert(slot6_1, slot1_1[slot10_1])
		end
	end

	slot0_1.speedX = 0
	slot0_1.speedY = 0
	slot0_1.baseSpeed = 6
	slot0_1.baseASpeed = 0.1

	for slot10_1 = 1, #slot5_1 do
		table.insert(slot3, function (slot0)
			slot0_1.moveComplete = slot0
			slot0_1.stopOnEnd = false
			slot0_1.targetPosition = slot5_1[slot10_1]
			slot0_1.targetPosIndex = slot6_1[slot10_1]
			slot0_1.moveX = slot0_1.targetPosition.x - slot0_1.car.localPosition.x
			slot0_1.moveY = slot0_1.targetPosition.y - slot0_1.car.localPosition.y
			slot0_1.baseSpeedX = slot0_1.baseSpeed * slot0_1.moveX / math.abs(slot0_1.moveX)
			slot0_1.baseASpeedX = slot0_1.baseASpeed * slot0_1.moveX / math.abs(slot0_1.moveX)
			slot0_1.baseSpeedY = math.abs(slot0_1.baseSpeedX) / (math.abs(slot0_1.moveX) / slot0_1.moveY)
			slot0_1.baseASpeedY = math.abs(slot0_1.baseASpeedX) / (math.abs(slot0_1.moveX) / slot0_1.moveY)

			if slot10_1 == 1 then
				slot0_1.speedX = 0
				slot0_1.speedY = 0
			else
				slot0_1.speedX = slot0_1.baseSpeedX
				slot0_1.speedY = slot0_1.baseSpeedY
			end
		end)
	end

	table.insert(slot3, function (slot0)
		slot0_1.moveComplete = nil

		slot0_1:UpdateCarPos(slot1_1[#slot1_1], false)
		slot0()
	end)
	table.insert(slot3, function (slot0)
		LeanTween.value(go(slot0_1._tf), 1, 0, 0.1):setOnComplete(System.Action(slot0))
	end)
	seriesAsync(slot3, slot2)
end

slot0.MoveCar = function(slot0)
	if not slot0.targetPosition then
		return
	end

	slot2 = math.abs(slot0.targetPosition.y - slot0.car.localPosition.y)

	if math.abs(slot0.targetPosition.x - slot0.car.localPosition.x) <= 6.5 and slot2 <= 6.5 then
		slot0.targetPosition = nil

		if slot0.moveComplete then
			slot0:UpdateCarPos(slot0.targetPosIndex, true)
			slot0.moveComplete()
		end
	end

	slot0.speedX = math.abs(slot0.baseSpeedX) < math.abs(slot0.speedX + slot0.baseASpeedX) and slot0.baseSpeedX or slot0.speedX + slot0.baseASpeedX
	slot0.speedY = math.abs(slot0.baseSpeedY) < math.abs(slot0.speedY + slot0.baseASpeedY) and slot0.baseSpeedY or slot0.speedY + slot0.baseASpeedY
	slot3 = slot0.car.localPosition
	slot0.car.localPosition = Vector3(slot3.x + slot0.speedX, slot3.y + slot0.speedY, 0)
end

slot0.CheckPathTurn = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1 + 1 > #slot0.mapCells and 1 or slot1 + 1
	slot3 = slot1 - 1 < 1 and #slot0.mapCells
	slot3 = slot3 or slot1 - 1

	if slot0.mapCells[slot2].col == slot0.mapCells[slot3].col or slot0.mapCells[slot2].row == slot0.mapCells[slot3].row then
		return false
	end

	return true
end

slot0.CheckPickCharacter = function(slot0_1, slot1_1)
	local slot5
	if slot0_1.selectedShipId == 0 or #slot0_1.pickCharList == 0 then
		slot5 = slot0_1.pickPage

		slot5:ExecuteAction("Show", slot0_1.actId, _.map(slot0_1.pickCharList, function (slot0)
			return table.indexof(slot0_1.pickableShipId, slot0)
		end), slot0_1.autoFlag, slot0_1.turnCnt, function (slot0)
			local slot1, slot2
			slot1 = slot0_1.pickableShipId[slot0]
			slot2 = slot0_1

			slot2:CheckSpEvent({
				repeatChat = true,
				shipId = slot1
			})

			slot2 = slot0_1

			slot2:emit(MonopolyCar2024Mediator.ON_PICK, slot0_1.actId, slot1, function (slot0_3)
				local slot1
				slot1 = slot0_1.pickPage

				slot1:Hide()
				seriesAsync({
					function (slot0)
						slot0_1:ReadyMoveCar(slot0_3, slot0)
					end,
					function (slot0)
						slot0_1:CheckEventAndMove(slot0)
					end
				}, slot1_1)
			end)
		end)
	else
		slot1_1()
	end
end

slot0.InitMap = function(slot0)
	local slot5, slot6, slot7, slot12, slot13, slot14, slot15, slot16, slot18
	slot0.mapCells = {}

	for slot4 = 1, #slot4_0 do
		slot5 = slot4 - 1
		slot6 = {
			x = -slot5 * slot1_0,
			y = -slot5 * slot2_0
		}
		slot7 = slot4_0[slot4]

		for slot11 = 1, #slot7 do
			slot12 = slot11 - 1
			slot13 = slot7[slot11]

			if slot13 > 0 then
				slot14 = cloneTplTo(slot0.tplMapCell, slot0.mapContainer, tostring(slot13))
				slot15 = Vector2(slot1_0 * slot12 + slot6.x, -slot2_0 * slot12 + slot6.y)
				slot14.localPosition = slot15
				slot16 = pg.activity_event_monopoly_map[slot13].icon
				slot14:GetComponent(typeof(Image)).sprite = LoadSprite("ui/MonopolyCar2024_atlas", slot16)
				slot18 = slot14:GetComponent(typeof(Image))

				slot18:SetNativeSize()
				table.insert(slot0.mapCells, {
					col = slot12,
					row = slot5,
					mapId = slot13,
					tf = slot14,
					icon = slot16,
					position = slot15
				})
			end
		end
	end

	table.sort(slot0.mapCells, function (slot0, slot1)
		return slot0.mapId < slot1.mapId
	end)
end

slot0.InitCar = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1._loader
	slot0_1.reqeustCard = slot2:GetSpineChar(slot3_0, true, function (slot0)
		slot0_1.model = slot0
		slot0_1.model.transform.localScale = Vector3.one
		slot0_1.model.transform.localPosition = Vector3.zero

		slot0_1.model.transform:SetParent(slot0_1.car, false)

		slot0_1.anim = slot0_1.model:GetComponent(typeof(SpineAnimUI))

		if slot0_1.pos then
			slot0_1:UpdateCarPos(slot0_1.pos, false)
		end

		slot1_1()
	end)
end

slot0.UpdateCarPos = function(slot0, slot1, slot2)
	local slot4
	if slot0.model then
		assert(slot0.mapCells[slot1], slot1)

		slot4 = slot1 + 1 > #slot0.mapCells and 1 or slot1 + 1
		slot5 = slot0.mapCells[slot4]
		slot6, slot0.car.localScale = slot0:GetCarMoveType(slot0.mapCells[slot1].mapId, slot0.mapCells[slot4].mapId, slot2)

		slot0.anim:SetActionCallBack(nil)
		slot0.anim:SetAction(slot6, 0)

		slot0.car.localPosition = slot0.mapCells[slot1].position

		slot0.car:SetAsLastSibling()
	end
end

slot0.GetCarMoveType = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot10, slot15
	slot4 = {}
	slot5 = {}

	for slot9 = 1, #slot4_0 do
		slot10 = slot4_0[slot9]

		for slot14 = 1, #slot10 do
			slot15 = slot10[slot14]

			if slot15 == slot1 then
				slot4 = {
					x = slot14,
					y = slot9
				}
			end

			if slot15 == slot2 then
				slot5 = {
					x = slot14,
					y = slot9
				}
			end
		end
	end

	slot6, slot7 = nil

	if slot4.y < slot5.y then
		slot6 = slot3 and slot11_0 or slot9_0
		slot7 = Vector3(slot5_0, slot5_0, slot5_0)
	elseif slot5.y < slot4.y then
		slot6 = slot3 and slot10_0 or slot8_0
		slot7 = Vector3(slot5_0, slot5_0, slot5_0)
	elseif slot4.x < slot5.x then
		slot6 = slot3 and slot11_0 or slot9_0
		slot7 = Vector3(-slot5_0, slot5_0, slot5_0)
	elseif slot5.x < slot4.x then
		slot6 = slot3 and slot10_0 or slot8_0
		slot7 = Vector3(-slot5_0, slot5_0, slot5_0)
	end

	return slot6, slot7
end

slot0.UpdateUI = function(slot0)
	setText(slot0.labelLeftCount, slot0.leftCount)
	setText(slot0.registerTxt, slot0.turnCnt - 1)
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0:UpdateActData(slot1)
	slot0:UpdateUI()
end

slot0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0.requestDic) do
		slot0._loader:CancelRequest(slot5)
	end

	slot0.requestDic = nil

	if slot0.reqeustCard then
		slot0._loader:CancelRequest(slot0.reqeustCard)

		slot0.reqeustCard = nil
	end

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)

		slot0.handle = nil
	end

	if slot0.awardWindow then
		slot0.awardWindow:Destroy()

		slot0.awardWindow = nil
	end

	if slot0.pickPage then
		if slot0.pickPage:isShowing() then
			slot0.pickPage:Hide()
		end

		slot0.pickPage:Destroy()

		slot0.pickPage = nil
	end

	if slot0.resultPage then
		slot0.resultPage:Destroy()

		slot0.resultPage = nil
	end

	if slot0.awardCollector then
		slot0.awardCollector:Dispose()

		slot0.awardCollector = nil
	end

	slot0.bubblePage:Dispose()
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
