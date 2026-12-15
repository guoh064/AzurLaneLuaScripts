local slot0, slot14, slot15, slot16, slot17, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot18_0
slot0 = class("MonopolyCar2Game")
slot1_0 = 100
slot2_0 = 50
slot3_0 = "xinnongpaoche"
slot4_0 = {
	"yuekegongjue_2",
	"dafeng_5",
	"baerdimo_6"
}
slot5_0 = {
	"gaoxiong_5",
	"aidang_5",
	"xinnong_3",
	"qiye_7"
}
slot6_0 = {
	"ruihe_3",
	"xianghe_3",
	"ougen_5",
	"weiershiqinwang_3"
}
slot7_0 = {
	xianghe_3 = "dance",
	baerdimo_6 = "stand2",
	xinnong_3 = "stand2",
	dafeng_5 = "stand2",
	weiershiqinwang_3 = "stand2",
	ruihe_3 = "stand2",
	qiye_7 = "dance",
	ougen_5 = "stand2",
	aidang_5 = "dance",
	yuekegongjue_2 = "stand2",
	gaoxiong_5 = "dance"
}
slot8_0 = 0.6
slot9_0 = "ui/activityuipage/monopolycar2_atlas"
slot10_0 = "B-stand"
slot11_0 = "F-stand"
slot12_0 = "B-walk"
slot13_0 = "F-walk"
slot14 = "typeMoveUp"
slot15 = "typeMoveDown"
slot16 = "typeMoveLeft"
slot17 = "typeMoveRight"
slot18_0 = {
	{
		5006,
		5007,
		5008,
		5009,
		5010
	},
	{
		5005,
		0,
		0,
		0,
		5011
	},
	{
		5004,
		0,
		0,
		0,
		5012
	},
	{
		5003,
		0,
		0,
		0,
		5013
	},
	{
		5002,
		0,
		0,
		0,
		5014
	},
	{
		2001,
		5018,
		5017,
		5016,
		5015
	}
}

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._binder = slot1
	slot0._tf = slot2
	slot0._event = slot3

	slot0:initData()
	slot0:initUI()
	slot0:initEvent()
end

slot0.initData = function(slot0)
	slot0.leftCount = 0
	slot0.inAnimatedFlag = false
	slot0.mapCells = {}
	slot0.showCharNames = {}

	if slot4_0 and #slot4_0 > 0 then
		table.insert(slot0.showCharNames, Clone(slot4_0[math.random(1, #slot4_0)]))
	end

	if slot5_0 and #slot5_0 > 0 then
		table.insert(slot0.showCharNames, Clone(slot5_0[math.random(1, #slot5_0)]))
	end

	if slot6_0 and #slot6_0 > 0 then
		table.insert(slot0.showCharNames, Clone(slot6_0[math.random(1, #slot6_0)]))
	end
end

slot0.initUI = function(slot0)
	slot0.tplMapCell = findTF(slot0._tf, "tplMapCell")
	slot0.mapContainer = findTF(slot0._tf, "mapContainer")
	slot0.char = findTF(slot0._tf, "mapContainer/char")
	slot0.showChars = {}

	for slot4 = 1, 3 do
		table.insert(slot0.showChars, findTF(slot0._tf, "showChar" .. slot4))
	end

	setActive(slot0.char, false)

	slot0.btnStart = findTF(slot0._tf, "btnStart")
	slot0.btnHelp = findTF(slot0._tf, "btnHelp")
	slot0.btnRp = findTF(slot0._tf, "btnRp")
	slot0.commonAnim = findTF(slot0.btnRp, "rpAni"):GetComponent(typeof(Animator))
	slot0.labelLeftCountTip = findTF(slot0.btnStart, "labelLeftCountTip")

	setActive(slot0.labelLeftCountTip, false)

	slot0.labelLeftCount = findTF(slot0.btnStart, "labelLeftCount")
	slot0.labelDropShip = findTF(slot0._tf, "labelDropShip")
	slot0.labelLeftRpCount = findTF(slot0._tf, "labelLeftRpCount")
	slot0.rollStep = findTF(slot0._tf, "step")

	setActive(slot0.rollStep, false)
	slot0:initMap()
	slot0:initChar()
end

slot0.initEvent = function(slot0_1)
	local slot4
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

		slot0:emit(MonopolyCar2Page.ON_START, slot0_1.activity.id, function (slot0)
			if slot0 and slot0 > 0 then
				slot0_1:showRollAnimated(slot0)
			end
		end)
	end, SFX_PANEL)

	slot4 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_monopoly_car_2.tip
		})
	end

	onButton(slot0_1._binder, slot0_1.btnHelp, slot4, SFX_PANEL)

	for slot4 = 1, #slot0_1.showChars do
		onButton(slot0_1._binder, slot0_1.showChars[slot4], function ()
			slot0_1._event:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
		end, SFX_PANEL)
	end

	onButton(slot0_1._binder, slot0_1.btnRp, function ()
		if slot0_1.leftAwardCnt > 0 then
			slot0_1._event:emit(MonopolyCar2Page.ON_AWARD)
		end
	end, SFX_PANEL)
end

slot0.showRollAnimated = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = findTF(slot0_1.rollStep, "stepArrow")
	slot2_1.localEulerAngles = Vector3(0, 0, 0)
	slot3 = findTF(slot0_1.rollStep, "progress/bg")
	slot3:GetComponent(typeof(Image)).fillAmount = 0.1
	slot3 = findTF(slot0_1.rollStep, "select/bg")
	slot3:GetComponent(typeof(Image)).fillAmount = 0.1

	setText(findTF(slot0_1.rollStep, "labelRoll"), "0")
	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = LeanTween.value(go(slot0_1._tf), 1, 0, 0.2)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.btnStart:GetComponent(typeof(CanvasGroup)).alpha = slot0
			end))

			slot1:setOnComplete(System.Action(function ()
				setActive(slot0_1.btnStart, false)

				slot0_1.btnStart:GetComponent(typeof(CanvasGroup)).alpha = 1

				slot0_2()
			end))
		end,
		function (slot0_2)
			local slot1
			slot1 = LeanTween.value(go(slot0_1._tf), 0, 1, 0.2)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.rollStep:GetComponent(typeof(CanvasGroup)).alpha = slot0

				setActive(slot0_1.rollStep, true)
			end))

			slot1:setOnComplete(System.Action(function ()
				slot0_2()
			end))
		end,
		function (slot0_2)
			local slot4, slot1_2, slot2_2, slot3_2
			slot1_2 = slot1_1 / 6 * 0.62
			slot2_2 = slot1_2 / slot1_1
			slot3_2 = -slot1_1 * 31
			slot4 = LeanTween.value(go(slot0_1._tf), 0, 1, 0.7 + slot1_1 / 5)
			slot4 = slot4:setEase(LeanTweenType.easeOutCirc)
			slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
				findTF(slot0_1.rollStep, "progress/bg"):GetComponent(typeof(Image)).fillAmount = slot1_2 * slot0 + 0.13
				findTF(slot0_1.rollStep, "select/bg"):GetComponent(typeof(Image)).fillAmount = slot2_2 * math.floor(slot0 / (1 / slot1_1)) + 0.17

				setText(findTF(slot0_1.rollStep, "labelRoll"), math.floor(slot0 / (1 / slot1_1)))

				slot2_1.localEulerAngles = Vector3(0, 0, slot3_2 * slot0 - 13)
			end))

			slot4:setOnComplete(System.Action(function ()
				slot0_2()
			end))
		end,
		function (slot0_2)
			local slot1
			slot1 = LeanTween.value(go(slot0_1._tf), 1, 0, 0.3)

			slot1:setOnComplete(System.Action(function ()
				slot0_2()
			end))
		end,
		function (slot0_2)
			local slot1
			slot1 = LeanTween.value(go(slot0_1._tf), 1, 0, 0.3)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot0_1.rollStep:GetComponent(typeof(CanvasGroup)).alpha = slot0
			end))

			slot1:setOnComplete(System.Action(function ()
				setActive(slot0_1.rollStep, false)

				slot0_1.rollStep:GetComponent(typeof(CanvasGroup)).alpha = 1

				slot0_2()
			end))
		end
	}, function ()
		local slot0
		slot0_1.useCount = slot0_1.useCount + 1
		slot0_1.step = slot1_1

		if slot0_1.step > 0 then
			slot0 = GetSpriteFromAtlas(slot9_0, slot0_1.step)
		end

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

	setActive(slot0.btnStart, not slot1)
end

slot0.initMap = function(slot0)
	local slot1, slot6, slot7, slot8, slot13, slot14, slot15, slot16, slot17, slot19
	slot1 = slot18_0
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
				findTF(slot15, "image"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas(slot9_0, slot17)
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
	local slot1, slot6, slot4_1
	slot1 = PoolMgr.GetInstance()
	slot4_1 = true

	slot1:GetSpineChar(slot3_0, slot4_1, function (slot0)
		slot0_1.model = slot0
		slot0_1.model.transform.localScale = Vector3.one
		slot0_1.model.transform.localPosition = Vector3.zero

		slot0_1.model.transform:SetParent(slot0_1.char, false)

		slot0_1.anim = slot0_1.model:GetComponent(typeof(SpineAnimUI))

		slot0_1:checkCharActive()

		if slot0_1.pos then
			slot0_1:updataCharDirect(slot0_1.pos, false)
		end
	end)

	slot0_1.showCharMods = {}

	for slot4_1 = 1, #slot0_1.showCharNames do
		local slot5_1
		slot5_1 = slot0_1.showCharNames[slot4_1]
		slot6 = PoolMgr.GetInstance()

		slot6:GetSpineChar(slot5_1, true, function (slot0)
			local slot1
			slot0.transform.localScale = Vector3.one
			slot0.transform.localPosition = Vector3.zero

			slot0.transform:SetParent(slot0_1.showChars[slot4_1], false)

			slot1 = slot0:GetComponent(typeof(SpineAnimUI))

			if slot7_0[slot5_1] then
				slot1:SetAction(slot7_0[slot5_1], 0)
			else
				slot1:SetAction("stand", 0)
			end

			table.insert(slot0_1.showCharMods, slot0)
		end)
	end
end

slot0.updataCharDirect = function(slot0, slot1, slot2)
	local slot4
	if slot0.model then
		slot3 = slot0.mapCells[slot1].position
		slot4 = slot1 + 1 > #slot0.mapCells and 1 or slot1 + 1
		slot5 = slot0.mapCells[slot4]
		slot6, slot7 = slot0:getMoveType(slot0.mapCells[slot1].mapId, slot0.mapCells[slot4].mapId, slot2)
		slot0.char.localScale = Vector3(slot7, slot0.char.localScale.y, slot0.char.localScale.z)

		slot0.anim:SetActionCallBack(nil)
		slot0.anim:SetAction(slot6, 0)
	end
end

slot0.getMoveType = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot11, slot16
	slot4 = slot18_0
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

	slot7, slot8 = nil

	if slot5.y < slot6.y then
		slot7 = slot3 and slot13_0 or slot11_0
		slot8 = slot8_0
	elseif slot6.y < slot5.y then
		slot7 = slot3 and slot12_0 or slot10_0
		slot8 = slot8_0
	elseif slot5.x < slot6.x then
		slot7 = slot3 and slot13_0 or slot11_0
		slot8 = -slot8_0
	elseif slot6.x < slot5.x then
		slot7 = slot3 and slot12_0 or slot10_0
		slot8 = -slot8_0
	end

	return slot7, slot8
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
	slot0.step = slot0.activity.data3
	slot0.effectId = slot0.activity.data4
end

slot0.checkStep = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.step > 0 then
		slot2 = slot0_1._event

		slot2:emit(MonopolyCar2Page.ON_MOVE, slot0_1.activity.id, function (slot0, slot1_2, slot2)
			slot0_1.step = slot0
			slot0_1.pos = slot1_2[#slot1_2]
			slot0_1.effectId = slot2

			seriesAsync({
				function (slot0)
					slot0_1:moveCharWithPaths(slot1_2, nil, slot0)
				end,
				function (slot0)
					slot0_1:checkEffect(slot0)
				end
			}, function ()
				if slot1_1 then
					slot1_1()
				end
			end)
		end)
	elseif slot1_1 then
		slot1_1()
	end
end

slot0.updataUI = function(slot0)
	setText(slot0.labelLeftRpCount, "" .. slot0.leftAwardCnt)
	slot0.commonAnim:SetInteger("count", slot0.leftAwardCnt)
	setText(slot0.labelDropShip, "" .. slot0.turnCnt + 1)
	setText(slot0.labelLeftCountTip, i18n("monopoly_left_count"))
	setText(slot0.labelLeftCount, slot0.leftCount)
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

slot0.checkEffect = function(slot0_1, slot1)
	local slot2
	if slot0_1.effectId > 0 then
		local slot3_1
		slot2 = slot0_1.mapCells[slot0_1.pos]
		slot3_1 = pg.activity_event_monopoly_event[slot0_1.effectId].story

		seriesAsync({
			function (slot0)
				if slot3_1 and tonumber(slot3_1) ~= 0 then
					pg.NewStoryMgr.GetInstance():Play(slot3_1, slot0, true, true)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1:triggerEfeect(slot0)
			end,
			function (slot0)
				slot0_1:checkCountStory(slot0)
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

	slot2:emit(MonopolyCar2Page.ON_TRIGGER, slot0_1.activity.id, function (slot0_2, slot1)
		if slot0_2 and #slot0_2 >= 0 then
			slot0_1.effectId = slot1
			slot0_1.pos = slot0_2[#slot0_2]

			seriesAsync({
				function (slot0)
					slot0_1:moveCharWithPaths(slot0_2, nil, slot0)
				end
			}, function ()
				slot1_1()
			end)
		end
	end)
end

slot0.moveCarWithPaths = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot5, slot6_1, slot7_1
	if not slot1_1 or #slot1_1 <= 0 then
		if slot3 then
			slot3()
		end

		return
	end

	slot4 = {}
	slot5 = slot0_1.char.localPosition
	slot6_1 = {}
	slot7_1 = {}

	for slot11_1 = 1, #slot1_1 do
		if slot0_1:checkPathTurn(slot1_1[slot11_1]) then
			table.insert(slot6_1, slot0_1.mapCells[slot1_1[slot11_1]].position)
			table.insert(slot7_1, slot1_1[slot11_1])
		elseif slot11_1 == #slot1_1 then
			table.insert(slot6_1, slot0_1.mapCells[slot1_1[slot11_1]].position)
			table.insert(slot7_1, slot1_1[slot11_1])
		end
	end

	slot0_1.speedX = 0
	slot0_1.speedY = 0
	slot0_1.baseSpeed = 6
	slot0_1.baseASpeed = 0.1

	if not slot0_1.timer then
		local slot11_1
		slot11_1 = -1
		slot0_1.timer = Timer.New(function ()
			slot0_1:toMoveCar()
		end, 0.016666666666666666, slot11_1)

		slot0_1.timer:Start()
	end

	for slot11_1 = 1, #slot6_1 do
		table.insert(slot4, function (slot0)
			slot0_1.moveComplete = slot0
			slot0_1.stopOnEnd = false
			slot0_1.targetPosition = slot6_1[slot11_1]
			slot0_1.targetPosIndex = slot7_1[slot11_1]
			slot0_1.moveX = slot0_1.targetPosition.x - slot0_1.char.localPosition.x
			slot0_1.moveY = slot0_1.targetPosition.y - slot0_1.char.localPosition.y
			slot0_1.baseSpeedX = slot0_1.baseSpeed * slot0_1.moveX / math.abs(slot0_1.moveX)
			slot0_1.baseASpeedX = slot0_1.baseASpeed * slot0_1.moveX / math.abs(slot0_1.moveX)
			slot0_1.baseSpeedY = math.abs(slot0_1.baseSpeedX) / (math.abs(slot0_1.moveX) / slot0_1.moveY)
			slot0_1.baseASpeedY = math.abs(slot0_1.baseASpeedX) / (math.abs(slot0_1.moveX) / slot0_1.moveY)

			if slot11_1 == 1 then
				slot0_1.speedX = 0
				slot0_1.speedY = 0
			else
				slot0_1.speedX = slot0_1.baseSpeedX
				slot0_1.speedY = slot0_1.baseSpeedY
			end
		end)
	end

	table.insert(slot4, function (slot0)
		slot0_1.moveComplete = nil

		slot0_1:updataCharDirect(slot1_1[#slot1_1], false)
		slot0()
	end)
	table.insert(slot4, function (slot0_2)
		local slot1
		slot1 = LeanTween.value(go(slot0_1._tf), 1, 0, 0.1)

		slot1:setOnComplete(System.Action(function ()
			slot0_2()
		end))
	end)
	seriesAsync(slot4, slot3)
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

slot0.moveCharWithPaths = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot5_1
	slot0_1:moveCarWithPaths(slot1_1, slot2, slot3)

	do return end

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
			local slot1, slot2
			slot1 = slot0_1

			slot1:updataCharDirect(slot5_1, true)

			slot5_1 = slot1_1[slot9_1]
			slot2 = LeanTween.moveLocal(go(slot0_1.char), slot10_1.tf.localPosition, 0.35)
			slot2 = slot2:setEase(LeanTweenType.linear)

			slot2:setOnComplete(System.Action(function ()
				slot0_2()
			end))
		end)

		if slot9_1 == #slot1_1 then
			table.insert(slot4, function (slot0)
				slot0_1:updataCharDirect(slot1_1[slot9_1], false)
				slot0()
			end)
		end
	end

	seriesAsync(slot4, slot3)
end

slot0.dispose = function(slot0)
	local slot4
	slot4 = slot0.showModel

	PoolMgr.GetInstance():ReturnSpineChar(slot3_0, slot4)

	for slot4 = 1, 3 do
		if slot0.showCharNames[slot4] then
			PoolMgr.GetInstance():ReturnSpineChar(slot0.showCharNames[slot4], slot0.showCharMods[slot4])
		end
	end
end

return slot0
