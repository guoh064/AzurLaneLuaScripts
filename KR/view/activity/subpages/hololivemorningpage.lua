slot0 = class("HoloLivePtPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot0_1.taskProxy = getProxy(TaskProxy)
	slot0_1.activityProxy = getProxy(ActivityProxy)
	slot1 = slot0_1._tf
	slot0_1.circleTF = slot1:Find("CircleImg/Circle")
	slot1 = slot0_1._tf
	slot0_1.startBtn = slot1:Find("CircleImg/StartBtn")
	slot1 = slot0_1._tf
	slot0_1.helpBtn1 = slot1:Find("HelpBtn")
	slot1 = slot0_1._tf
	slot0_1.taskPanel = slot1:Find("AD")

	onButton(slot0_1, slot0_1.startBtn, function ()
		if slot0_1.isTurning then
			return
		end

		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn1, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.hololive_goodmorning.tip
		})
	end, SFX_PANEL)
end

slot0.OnDataSetting = function(slot0)
	slot0.activityStartTime = slot0.activity.data1
	slot0.isGotFinalAward = slot0.activity.data2
	slot0.progressStep = slot0.activity.data3
	slot0.configID = slot0.activity:getConfig("config_id")
	slot0.configData = pg.activity_event_turning[slot0.configID]
	slot0.groupNum = slot0.configData.total_num
	slot0.maxday = math.clamp(pg.TimeMgr.GetInstance():DiffDay(slot0.activityStartTime, pg.TimeMgr.GetInstance():GetServerTime()) + 1, 1, slot0.configData.total_num)

	print("init data on setting:", tostring(slot0.maxday), tostring(slot0.isGotFinalAward), tostring(slot0.progressStep), tostring(slot0.activity.data4))
end

slot0.OnFirstFlush = function(slot0)
	slot0.curIndex = slot0.activity.data4

	if slot0.curIndex ~= 0 then
		slot0.curShipGroupID = slot0.configData.groupid_list[slot0.curIndex]
		slot0.curTaskIDList = slot0.configData.task_table[slot0.curIndex]
		slot0.curStoryID = slot0.configData.story_list[slot0.curIndex]
	end
end

slot0.OnUpdateFlush = function(slot0)
	if slot0.curIndex == 0 and slot0.activity.data4 > 0 then
		slot0.curIndex = slot0.activity.data4
		slot0.curShipGroupID = slot0.configData.groupid_list[slot0.curIndex]
		slot0.curTaskIDList = slot0.configData.task_table[slot0.curIndex]
		slot0.curStoryID = slot0.configData.story_list[slot0.curIndex]

		print("before rotate", tostring(slot0.curShipGroupID), tostring(slot0.curIndex), tostring(slot0.curStoryID))
		slot0:rotate()
	elseif slot0.activity.data4 > 0 then
		if slot0.activity.data4 <= slot0.groupNum then
			slot0.curIndex = slot0.activity.data4
			slot0.curShipGroupID = slot0.configData.groupid_list[slot0.curIndex]
			slot0.curTaskIDList = slot0.configData.task_table[slot0.curIndex]
			slot0.curStoryID = slot0.configData.story_list[slot0.curIndex]

			print("direct update", tostring(slot0.curShipGroupID), tostring(slot0.curIndex), tostring(slot0.curStoryID))
			slot0:updateTaskPanel()
		end
	elseif slot0.activity.data4 == 0 then
		slot0.curIndex = 0
		slot0.curShipGroupID = nil
		slot0.curTaskIDList = nil
		slot0.curStoryID = nil

		setActive(slot0.taskPanel, false)

		if slot0.groupNum < slot0.progressStep then
			slot0:lockTurnTable()
		end
	end

	slot0:checkAward()
end

slot0.onDestroy = function(slot0)
	LeanTween.cancel(go(slot0.circleTF))
end

slot0.rotate = function(slot0_1)
	local slot1, slot9
	slot1 = slot0_1.activity
	slot0_1.isTurning = true
	slot9 = LeanTween.value(go(slot0_1.circleTF), 0, 360 - 360 / pg.activity_event_turning[slot1:getConfig("config_id")].total_num * ({
		6,
		0,
		4,
		2,
		5,
		3,
		1
	})[slot0_1.curIndex] + 8 * 360, 4)
	slot9 = slot9:setEase(LeanTweenType.easeInOutCirc)
	slot9 = slot9:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.circleTF.localEulerAngles = Vector3(0, 0, -slot0)
	end))

	slot9:setOnComplete(System.Action(function ()
		local slot0
		slot0 = pg.NewStoryMgr.GetInstance()

		slot0:Play(slot0_1.curStoryID, function ()
			slot0_1:updateTaskPanel()
		end, true, true)

		slot0_1.isTurning = false
	end))
end

slot0.updateTaskPanel = function(slot0_1)
	local slot3, slot6, slot7, slot9
	slot0_1.charImg = slot0_1.taskPanel:Find("CharImg")
	slot0_1.nameImg = slot0_1.charImg:Find("NameImg")
	slot0_1.dayText = slot0_1.taskPanel:Find("ProgressImg/day")
	slot0_1.taskItemTpl = slot0_1.taskPanel:Find("item")
	slot0_1.taskItemContainer = slot0_1.taskPanel:Find("items")
	slot0_1.backBtn = slot0_1.taskPanel:Find("BackBtn")
	slot0_1.countText = slot0_1.backBtn:Find("RedPoint/Text")
	slot0_1.helpBtn2 = slot0_1.taskPanel:Find("HelpBtn")

	LoadSpriteAtlasAsync("ui/activityuipage/hololivemorningpage", "img_char_" .. slot0_1.curShipGroupID, function (slot0)
		if slot0_1.curShipGroupID == 1050001 then
			rtf(slot0_1.charImg).sizeDelta = Vector2(1058, 714)

			setImageSprite(slot0_1.charImg, slot0)
		elseif slot0_1.curShipGroupID == 1050003 then
			rtf(slot0_1.charImg).sizeDelta = Vector2(1122, 714)

			setImageSprite(slot0_1.charImg, slot0)
		elseif slot0_1.curShipGroupID == 1050005 then
			rtf(slot0_1.charImg).sizeDelta = Vector2(1044, 714)

			setImageSprite(slot0_1.charImg, slot0)
		else
			setImageSprite(slot0_1.charImg, slot0, true)
		end
	end)
	LoadSpriteAtlasAsync("ui/activityuipage/hololivemorningpage", "img_name_" .. slot0_1.curShipGroupID, function (slot0)
		setImageSprite(slot0_1.nameImg, slot0, true)
	end)

	slot7 = slot0_1.configData.total_num

	setText(slot0_1.dayText, slot0_1.progressStep .. "/" .. slot7)

	slot0_1.taskUIItemList = UIItemList.New(slot0_1.taskItemContainer, slot0_1.taskItemTpl)

	slot0_1.taskUIItemList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13, slot14
		if slot0 == UIItemList.EventUpdate then
			local slot6_2, slot8_2
			slot4 = slot2:Find("item")
			slot5 = slot0_1.curTaskIDList[slot1 + 1]
			slot6_2 = slot0_1.taskProxy:getTaskById(slot5)
			slot6_2 = slot6_2 or slot0_1.taskProxy:getFinishTaskById(slot5)

			assert(slot6_2, "without this task by id: " .. slot5)

			slot7 = slot6_2:getConfig("award_display")[1]
			slot8_2 = {
				type = slot7[1],
				id = slot7[2],
				count = slot7[3]
			}

			updateDrop(slot4, slot8_2)
			onButton(slot0_1, slot4, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot8_2)
			end, SFX_PANEL)

			slot9 = slot6_2:getProgress()
			slot10 = slot6_2:getConfig("target_num")

			setText(slot2:Find("description"), slot6_2:getConfig("desc") .. "(" .. slot9 .. "/" .. slot10 .. ")")
			setSlider(slot2:Find("progress"), 0, slot10, slot9)

			slot11 = slot2:Find("go_btn")
			slot12 = slot2:Find("get_btn")
			slot13 = slot2:Find("got_btn")
			slot14 = slot6_2:getTaskStatus()

			setActive(slot11, slot14 == 0)
			setActive(slot12, slot14 == 1)
			setActive(slot13, slot14 == 2)
			onButton(slot0_1, slot11, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot12, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.taskUIItemList:align(#slot0_1.curTaskIDList)

	slot3 = true

	for slot7, slot8 in ipairs(slot0_1.curTaskIDList) do
		slot9 = slot0_1.taskProxy:getTaskById(slot8)
		slot9 = slot9 or slot0_1.taskProxy:getFinishTaskById(slot8)

		if slot9:getTaskStatus() ~= 2 then
			slot3 = false

			break
		end
	end

	if slot3 then
		slot6 = pg.activity_event_turning[slot0_1.activity:getConfig("config_id")].story_task[slot0_1.progressStep][1]

		print("story", tostring(slot6))

		if slot6 then
			pg.NewStoryMgr.GetInstance():Play(slot6, nil)
		end
	end

	if slot0_1.maxday <= slot0_1.progressStep then
		slot3 = false
	end

	setActive(slot0_1.backBtn, slot3)

	if slot3 then
		setText(slot0_1.countText, tostring(slot0_1.maxday - slot0_1.progressStep))
	end

	setActive(slot0_1.taskPanel, true)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:resetIndex()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn2, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.hololive_goodmorning.tip
		})
	end, SFX_PANEL)
end

slot0.checkAward = function(slot0)
	local slot7
	if slot0.isGotFinalAward == 0 and slot0.progressStep == slot0.groupNum then
		if slot0.curTaskIDList then
			slot1 = true

			for slot5, slot6 in ipairs(slot0.curTaskIDList) do
				slot7 = slot0.taskProxy:getTaskById(slot6)
				slot7 = slot7 or slot0.taskProxy:getFinishTaskById(slot6)

				if slot7:getTaskStatus() ~= 2 then
					slot1 = false

					break
				end
			end

			if slot1 and slot0.activity.data4 ~= 0 and slot0.activity.data3 == slot0.groupNum then
				slot0:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 2,
					activity_id = slot0.activity.id
				})
			end
		else
			slot0:emit(ActivityMediator.EVENT_OPERATION, {
				cmd = 1,
				activity_id = slot0.activity.id
			})
		end
	end
end

slot0.resetIndex = function(slot0)
	slot0:emit(ActivityMediator.EVENT_OPERATION, {
		cmd = 2,
		activity_id = slot0.activity.id
	})
end

slot0.lockTurnTable = function(slot0)
	slot0.finalTip = slot0._tf:Find("FinalTip")
	slot0.finalLock = slot0._tf:Find("CircleImg/FinalLock")

	setActive(slot0.finalTip, true)
	setActive(slot0.finalLock, true)

	slot0.tipImg = slot0._tf:Find("TipImg")

	setActive(slot0.tipImg, false)
end

return slot0
