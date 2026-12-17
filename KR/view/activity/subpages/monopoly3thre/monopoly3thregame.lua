local slot0, slot3, slot4, slot5, slot6, slot1_0, slot2_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0
slot0 = class("Monopoly3thReGame")
slot1_0 = 502041
slot2_0 = 502041
slot3, slot4 = nil
slot5 = 0.6
slot6 = 100
slot7_0 = "dafuweng_gold"
slot8_0 = "dafuweng_oil"
slot9_0 = "dafuweng_event"
slot10_0 = "dafuweng_walk"
slot11_0 = "stand"
slot12_0 = "dafuweng_stand"
slot13_0 = "dafuweng_jump"
slot14_0 = "dafuweng_run"
slot15_0 = "dafuweng_touch"
slot16_0 = 35

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0._binder = slot1
	slot0._tf = slot2
	slot0._event = slot3
	slot0._configId = slot4
	slot0._loader = pg.AutoLoaderMgr.GetInstance():GetBaseLoader()

	slot0:initData()
	slot0:initUI()
	slot0:initEvent()
end

slot0.initData = function(slot0_1)
	slot0_1.leftCount = 0
	slot0_1.mapIds = pg.activity_event_monopoly[slot0_1._configId].map
	slot0_1.inAnimatedFlag = false
	slot0_1.lastBonusTimes = pg.activity_event_monopoly[slot0_1._configId].drop_times[1]
	slot0_1.randomMoveTiemr = Timer.New(function ()
		slot0_1:checkPlayerRandomMove()
	end, 15, -1)
	slot0_1.awardsTimer = Timer.New(function ()
		local slot4, slot5
		if slot0_1.awardTfs and #slot0_1.awardTfs > 0 then
			for slot3 = #slot0_1.awardTfs, 1, -1 do
				slot4 = slot0_1.awardTfs[slot3]
				slot5 = slot4.anchoredPosition
				slot5.y = slot5.y + 3

				if slot5.y >= 150 then
					Destroy(table.remove(slot0_1.awardTfs, slot3))
				else
					slot4.anchoredPosition = slot5
				end
			end
		end
	end, 0.03333333333333333, -1)

	slot0_1.awardsTimer:Start()
end

slot0.initUI = function(slot0_1)
	local slot4, slot5, slot6
	slot0_1.char = findTF(slot0_1._tf, "map/char")

	setActive(slot0_1.char, false)
	setText(findTF(slot0_1._tf, "desc"), i18n("monopoly3thre_tip"))

	slot0_1.btnStart = findTF(slot0_1._tf, "btnStart")
	slot0_1.btnAutoStart = findTF(slot0_1._tf, "btnAutoStart")

	setActive(slot0_1.btnStart, true)
	setActive(slot0_1.btnAutoStart, true)

	slot0_1.btnCancelAuto = findTF(slot0_1._tf, "btnCancelAuto")

	setActive(slot0_1.btnCancelAuto, false)

	slot0_1.btnHelp = findTF(slot0_1._tf, "btnHelp")
	slot0_1.btnRp = findTF(slot0_1._tf, "btnRp")
	slot4 = Animator
	slot0_1.commonAnim = findTF(slot0_1.btnRp, "rpAni"):GetComponent(typeof(slot4))
	slot0_1.labelLeftCountTip = findTF(slot0_1._tf, "countTip/labelLeftCountTip")
	slot0_1.labelLeftCount = findTF(slot0_1._tf, "countTip/labelLeftCount")
	slot0_1.labelDropShip = findTF(slot0_1._tf, "labelDropShip")
	slot0_1.labelLeftRpCount = findTF(slot0_1._tf, "labelLeftRpCount")
	slot0_1.cellPos = findTF(slot0_1._tf, "map/mask/posCell")
	slot0_1.tplCell = findTF(slot0_1._tf, "map/mask/posCell/tplCell")
	slot0_1.mapCells = {}
	slot0_1.curCellIndex = nil
	slot0_1.groundChildsList = {}
	slot0_1.groundMoveRate = {
		0.1,
		0.3,
		1
	}
	slot0_1.awardTf = findTF(slot0_1._tf, "awardTpl")
	slot0_1.awardParent = findTF(slot0_1.char, "award")

	for slot4 = 1, 3 do
		slot5 = findTF(slot0_1._tf, "map/mask/ground" .. slot4)
		slot6 = {}

		for slot10 = 1, slot5.childCount do
			table.insert(slot6, slot5:GetChild(slot10 - 1))
		end

		table.insert(slot0_1.groundChildsList, slot6)
	end

	slot0_1.reqeustChar = slot0_1._loader:GetSpineChar(Ship.New({
		configId = slot1_0,
		skin_id = slot2_0
	}):getPrefab(), true, function (slot0)
		slot0_1.model = slot0
		slot0_1.model.transform.localScale = Vector3.one
		slot0_1.model.transform.localPosition = Vector3.zero

		slot0_1.model.transform:SetParent(slot0_1.char, false)

		slot0_1.anim = slot0_1.model:GetComponent(typeof(SpineAnimUI))

		slot0_1:changeCharAction(slot11_0, 0, nil)
		slot0_1:checkCharActive()
	end)

	slot0_1.randomMoveTiemr:Start()
end

slot0.initEvent = function(slot0_1)
	onButton(slot0_1._binder, slot0_1.btnAutoStart, function ()
		setActive(slot0_1.btnCancelAuto, true)

		slot0_1.autoFlag = true

		slot0_1:start()
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnCancelAuto, function ()
		setActive(slot0_1.btnCancelAuto, false)

		slot0_1.autoFlag = false
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnStart, function ()
		slot0_1:start()
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_monopoly_3th.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.char, function ()
		local slot0
		if not slot0_1.model or slot0_1.inAnimatedFlag then
			return
		end

		if LeanTween.isTweening(go(slot0_1.cellPos)) then
			LeanTween.cancel(go(slot0_1.cellPos))
		end

		slot0 = slot0_1

		slot0:changeCharAction(slot15_0, 1, function ()
			slot0_1:changeCharAction(slot11_0)
		end)
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnRp, function ()
		if slot0_1.leftAwardCnt > 0 then
			slot0_1._event:emit(Monopoly3thRePage.ON_AWARD)
		end
	end, SFX_PANEL)
end

slot0.addAwards = function(slot0, slot1)
	if not slot0.awardTfs then
		slot0.awardTfs = {}
	end

	for slot5 = 1, #slot1 do
		slot7 = tf(instantiate(go(slot0.awardTf)))

		setParent(slot7, slot0.awardParent)
		updateDrop(slot7, slot1[slot5])

		slot7.anchoredPosition = Vector2(0, 0)

		setActive(slot7, true)
		table.insert(slot0.awardTfs, slot7)
	end
end

slot0.start = function(slot0_1)
	local slot1
	if slot0_1.inAnimatedFlag then
		return
	end

	if slot0_1.leftCount and slot0_1.leftCount <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

		if slot0_1.autoFlag and not slot0_1:checkLastBonus() then
			slot0_1.autoFlag = false

			setActive(slot0_1.btnCancelAuto, false)
			slot0_1:changeAnimeState(false, true)
		end

		return
	end

	slot0_1:changeAnimeState(true)

	slot1 = slot0_1._event

	slot1:emit(Monopoly3thRePage.ON_START, slot0_1.activity.id, function (slot0)
		if slot0 and slot0 > 0 then
			slot0_1.step = slot0

			slot0_1:updataUI()
			slot0_1:checkCharActive()
		end
	end)
end

slot0.checkPlayerRandomMove = function(slot0_1)
	local slot1, slot5
	if not slot0_1.model or slot0_1.inAnimatedFlag then
		return
	end

	if math.random() > 0.5 then
		local slot4_1
		slot1 = math.random(2, 4)
		slot4_1 = 0

		slot0_1:changeCharAction(slot10_0, 0, nil)

		slot5 = LeanTween.value(go(slot0_1.cellPos), 0, 300 * slot1, slot1 * 2)
		slot5 = slot5:setEase(LeanTweenType.linear)
		slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
			slot0_1:updateMap(slot0 - slot4_1)

			slot4_1 = slot0
		end))

		slot5:setOnComplete(System.Action(function ()
			slot0_1:changeCharAction(slot11_0, 0, nil)
		end))

		return
	end

	slot0_1:changeCharAction(slot12_0, 1, function ()
		slot0_1:changeCharAction(slot11_0)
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

slot0.changeAnimeState = function(slot0, slot1, slot2)
	if slot1 then
		slot0.btnStart:GetComponent(typeof(Image)).raycastTarget = false
		slot0.btnAutoStart:GetComponent(typeof(Image)).raycastTarget = false
		slot0.inAnimatedFlag = true
	else
		slot0.inAnimatedFlag = false
		slot0.btnStart:GetComponent(typeof(Image)).raycastTarget = true
		slot0.btnAutoStart:GetComponent(typeof(Image)).raycastTarget = true
	end

	if not slot1 and slot0.autoFlag then
		slot0:start()
		setActive(slot0.btnStart, false)
		setActive(slot0.btnAutoStart, false)
	else
		setActive(slot0.btnStart, not slot1)
		setActive(slot0.btnAutoStart, not slot1)
	end

	if not slot1 and not slot0.autoFlag and slot2 then
		slot3 = slot0._event

		slot3:emit(Monopoly3thRePage.ON_STOP, nil, function ()
		end)
	end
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
		else
			slot0_1:checkLastBonus()
		end
	end
end

slot0.firstUpdata = function(slot0, slot1)
	slot0:activityDataUpdata(slot1)
	slot0:updataUI()
	slot0:updataChar()
	slot0:checkCharActive()
	slot0:checkLastBonus()

	if slot0.pos and slot0.pos > 0 then
		slot0:updateMap(slot0.pos * 1100 % 2500)
	end
end

slot0.updataActivity = function(slot0, slot1)
	slot0:activityDataUpdata(slot1)
	slot0:updataUI()
end

slot0.checkLastBonus = function(slot0_1)
	local slot1
	if (not slot0_1.lastBonusFlag or slot0_1.lastBonusFlag == 0) and slot0_1.useCount and slot0_1.lastBonusTimes <= slot0_1.useCount then
		slot1 = slot0_1._event

		slot1:emit(Monopoly3thRePage.MONOPOLY_OP_LAST, slot0_1.activity.id, function (slot0)
			slot0_1.lastBonusFlag = 1

			setActive(findTF(slot0_1.labelDropShip, "get"), false)
			setActive(findTF(slot0_1.labelDropShip, "got"), true)
			setActive(findTF(slot0_1.labelDropShip, "text"), false)

			if slot0_1.autoFlag then
				slot0_1:start()
			end
		end)

		return true
	end

	if slot0_1.lastBonusFlag == 1 then
		setActive(findTF(slot0_1.labelDropShip, "get"), false)
		setActive(findTF(slot0_1.labelDropShip, "got"), true)
		setActive(findTF(slot0_1.labelDropShip, "text"), false)
	end

	return false
end

slot0.activityDataUpdata = function(slot0, slot1)
	local slot8, slot9, slot10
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

	if slot16_0 <= slot0.useCount then
		slot0.nextredPacketStep = nil
	end

	slot0.pos = slot0.activity.data2
	slot0.step = slot0.activity.data3 or 0
	slot0.effectId = slot0.activity.data4 or 0
	slot0.lastBonusFlag = slot0.activity.data2_list[3]
end

slot0.checkStep = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.step > 0 then
		slot2 = slot0_1._event

		slot2:emit(Monopoly3thRePage.ON_MOVE, slot0_1.activity.id, function (slot0, slot1_2, slot2)
			slot0_1.step = slot0
			slot0_1.pos = slot1_2[#slot1_2]
			slot0_1.effectId = slot2

			seriesAsync({
				function (slot0)
					slot0_1:moveCharWithPaths(slot1_2, slot14_0, slot0)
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

slot0.updataUI = function(slot0_1)
	local slot1
	setText(slot0_1.labelLeftRpCount, "" .. slot0_1.leftAwardCnt)

	if LeanTween.isTweening(go(slot0_1.btnRp)) then
		LeanTween.cancel(go(slot0_1.btnRp))
	end

	LeanTween.delayedCall(go(slot0_1.btnRp), 1, System.Action(function ()
		if slot0_1.commonAnim.isActiveAndEnabled then
			slot0_1.commonAnim:SetInteger("count", slot0_1.leftAwardCnt)
		end
	end))

	slot1 = slot0_1.lastBonusTimes - slot0_1.useCount

	if slot1 > 0 then
		setText(findTF(slot0_1.labelDropShip, "text"), "" .. slot1)
	end

	if slot0_1.nextredPacketStep and slot0_1.nextredPacketStep ~= 0 then
		setText(slot0_1.labelLeftCountTip, slot0_1.nextredPacketStep)
		setActive(slot0_1.labelLeftCountTip, true)
		setActive(findTF(slot0_1._tf, "countTip/ad"), true)
		setActive(findTF(slot0_1._tf, "countTip/adB"), false)
	else
		setText(slot0_1.labelLeftCountTip, "")
		setActive(slot0_1.labelLeftCountTip, false)
		setActive(findTF(slot0_1._tf, "countTip/ad"), false)
		setActive(findTF(slot0_1._tf, "countTip/adB"), true)
	end

	setText(slot0_1.labelLeftCount, slot0_1.leftCount)
end

slot0.updataChar = function(slot0)
	if not isActive(slot0.char) then
		SetActive(slot0.char, true)
		slot0.char:SetAsLastSibling()
	end
end

slot0.checkEffect = function(slot0_1, slot1)
	if slot0_1.effectId > 0 then
		local slot2_1, slot3_1
		slot2_1 = pg.activity_event_monopoly_event[slot0_1.effectId].story
		slot3_1 = slot0_1:getActionName(slot0_1.pos)

		seriesAsync({
			function (slot0_2)
				local slot1
				if slot3_1 then
					slot1 = slot0_1

					slot1:changeCharAction(slot3_1, 1, function ()
						slot0_1:changeCharAction(slot11_0, 0, nil)
						slot0_2()
					end)
				else
					slot0_2()
				end
			end,
			function (slot0)
				if slot2_1 and tonumber(slot2_1) ~= 0 then
					pg.NewStoryMgr.GetInstance():Play(slot2_1, slot0, true, true)
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1:triggerEfect(slot0)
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

slot0.triggerEfect = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1._event

	slot2:emit(Monopoly3thRePage.ON_TRIGGER, slot0_1.activity.id, function (slot0_2, slot1)
		if slot0_2 and #slot0_2 >= 0 then
			slot0_1.effectId = slot1
			slot0_1.pos = slot0_2[#slot0_2]

			seriesAsync({
				function (slot0)
					slot0_1:moveCharWithPaths(slot0_2, slot10_0, slot0)
				end
			}, function ()
				slot1_1()
			end)
		end
	end)
end

slot0.moveCharWithPaths = function(slot0_1, slot1, slot2_1, slot3)
	local slot4
	if not slot1 or #slot1 <= 0 then
		if slot3 then
			slot3()
		end

		return
	end

	slot4 = {}

	table.insert(slot4, function (slot0_2)
		local slot1, slot2, slot4, slot5, slot6, slot3_2
		slot1 = slot2_1 ~= slot14_0 and 4 or 2
		slot2 = 1100
		slot3_2 = 0

		slot0_1:createCell(slot2)
		slot0_1:changeCharAction(slot2_1, 0, nil)

		slot4 = slot2 / (slot1 / 0.6)
		slot5 = 0

		if LeanTween.isTweening(go(slot0_1.cellPos)) then
			LeanTween.cancel(go(slot0_1.cellPos))
		end

		slot6 = LeanTween.value(go(slot0_1.cellPos), 0, slot2, slot1)
		slot6 = slot6:setEase(LeanTweenType.linear)
		slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
			slot0_1:updateMap(slot0 - slot3_2)

			slot3_2 = slot0
		end))

		slot6:setOnComplete(System.Action(function ()
			slot0_2()
		end))
	end)
	table.insert(slot4, function (slot0)
		slot0_1:changeCharAction(slot11_0, 0, nil)
		slot0()
	end)
	seriesAsync(slot4, slot3)
end

slot0.createCell = function(slot0, slot1)
	slot4 = tf(instantiate(go(slot0.tplCell)))
	slot4.localPosition = Vector3(slot1, 0, 0)
	findTF(slot4, "icon"):GetComponent(typeof(Image)).sprite = LoadSprite("ui/activityuipage/monopoly3thre_atlas", pg.activity_event_monopoly_map[slot0.mapIds[slot0.pos]].icon)

	findTF(slot4, "icon"):GetComponent(typeof(Image)):SetNativeSize()
	setActive(slot4, true)
	setParent(slot4, slot0.cellPos)
	table.insert(slot0.mapCells, slot4)
end

slot0.updateMap = function(slot0, slot1)
	local slot6, slot7, slot11
	for slot5 = 1, #slot0.mapCells do
		slot6 = slot0.mapCells[slot5].anchoredPosition
		slot6.x = slot6.x - slot1
		slot0.mapCells[slot5].anchoredPosition = slot6
	end

	if #slot0.mapCells > 0 and slot0.mapCells[1].anchoredPosition.x < -1000 then
		Destroy(table.remove(slot0.mapCells, 1))
	end

	for slot5 = 1, #slot0.groundChildsList do
		slot6 = slot0.groundMoveRate[slot5]
		slot7 = slot0.groundChildsList[slot5]

		for slot11 = #slot7, 1, -1 do
			slot12 = slot7[slot11]
			slot12.anchoredPosition = Vector3(slot12.anchoredPosition.x - slot1 * slot6, slot12.anchoredPosition.y, slot12.anchoredPosition.z)
		end
	end

	for slot5 = 1, #slot0.groundChildsList do
		slot6 = slot0.groundChildsList[slot5]

		for slot10 = #slot6, 1, -1 do
			slot11 = slot6[slot10]

			if slot11.anchoredPosition.x <= -slot11.sizeDelta.x and #slot6 > 1 then
				slot12 = table.remove(slot6, slot10)
				slot12.anchoredPosition = Vector3(slot6[#slot6].anchoredPosition.x + slot6[#slot6].sizeDelta.x, slot11.anchoredPosition.y, slot11.anchoredPosition.z)

				table.insert(slot6, slot12)
			end
		end
	end
end

slot0.changeCharAction = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4
	if slot0_1.actionName == slot1 and slot0_1.actionName ~= slot13_0 then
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
				slot0_1.anim:SetAction(slot11_0, 0)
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
	local slot3
	slot3 = pg.activity_event_monopoly_map[slot0.mapIds[slot1]].icon

	if slot3 == "icon_1" then
		return slot9_0
	elseif slot3 == "icon_2" then
		return slot7_0
	elseif slot3 == "icon_3" then
		return nil
	elseif slot3 == "icon_4" then
		return slot9_0
	elseif slot3 == "icon_5" then
		return slot8_0
	elseif slot3 == "icon_6" then
		return slot9_0
	end

	return slot9_0
end

slot0.onHide = function(slot0)
end

slot0.dispose = function(slot0)
	if slot0.reqeustChar then
		slot0._loader:CancelRequest(slot0.reqeustChar)

		slot0.reqeustChar = nil
	end

	for slot4 = #slot0.mapCells, 1, -1 do
		Destroy(slot0.mapCells[slot4])
	end

	slot0.mapCells = {}

	if slot0.randomMoveTiemr then
		if slot0.randomMoveTiemr.running then
			slot0.randomMoveTiemr:Stop()
		end

		slot0.randomMoveTiemr = nil
	end

	if LeanTween.isTweening(go(slot0.btnRp)) then
		LeanTween.cancel(go(slot0.btnRp))
	end

	if LeanTween.isTweening(go(slot0.cellPos)) then
		LeanTween.cancel(go(slot0.cellPos))
	end

	if slot0.awardsTimer then
		if slot0.awardsTimer.running then
			slot0.awardsTimer:Stop()
		end

		slot0.awardsTimer = nil
	end

	if slot0.awardTfs and #slot0.awardTfs > 0 then
		for slot4 = #slot0.awardTfs, 1, -1 do
			Destroy(table.remove(slot0.awardTfs, slot4))
		end
	end
end

return slot0
