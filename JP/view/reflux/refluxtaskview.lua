slot0 = class("RefluxTaskView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "RefluxTaskUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
end

slot0.OnDestroy = function(slot0)
end

slot0.OnBackPress = function(slot0)
	slot0:Hide()
end

slot0.initData = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.refluxProxy = getProxy(RefluxProxy)
	slot0.totalDayCount = pg.return_task_template[pg.return_task_template.all[#pg.return_task_template.all]].reward_date
	slot0.taskVOList = nil
	slot0.taskVOListForShow = nil
	slot0.lastSubmitTaskIDList = {}
end

slot0.initUI = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._tf:Find("DayImg")
	slot0_1.daySpriteList = {}

	for slot5 = 0, slot0_1.totalDayCount - 1 do
		table.insert(slot0_1.daySpriteList, getImageSprite(slot1:GetChild(slot5)))
	end

	slot2 = slot0_1._tf
	slot0_1.itemTpl = slot2:Find("ItemTpl")
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.taskUIList = UIItemList.New(slot3:Find("ScrollRect/Container"), slot2:Find("TaskTpl"))
	slot4 = slot0_1.taskUIList

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTask(slot2, slot0_1.taskVOListForShow[slot1 + 1])
		end
	end)

	slot4 = slot0_1._tf
	slot0_1.taskProgressText = slot4:Find("BG/ProgressText")
	slot4 = slot0_1._tf
	slot0_1.oneStepBtnDisable = slot4:Find("OneStepDisable")
	slot4 = slot0_1._tf
	slot0_1.oneStepBtn = slot4:Find("OneStepBtn")

	onButton(slot0_1, slot0_1.oneStepBtn, function ()
		local slot1, slot2, slot10, slot11
		if slot0_1:isTaskListOverflow() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("award_overflow_tip"))

			return
		else
			slot1 = {}
			slot2 = {}

			for slot7, slot8 in ipairs(slot0_1:getTaskVOList()) do
				slot10, slot11 = slot0_1:isTaskOverflow(slot8)

				if slot8:getTaskStatus() == 1 and slot0_1:isTaskUnlocked(slot8) and not slot10 then
					table.insert(slot1, slot8)
					table.insert(slot2, slot8.id)
				end
			end

			if #slot1 > 0 then
				slot0_1:setLastSubmitTask(slot2)
				pg.m02:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
					resultList = slot1
				})
			end
		end
	end, SFX_PANEL)
end

slot0.updateData = function(slot0)
	slot0.taskVOList = slot0:getTaskVOList()
	slot0.taskVOListForShow = slot0:getTaskVOListForShow()
end

slot0.updateUI = function(slot0)
	slot0:updateData()
	slot0:updateTaskList()
	slot0:updateTaskProgress()
	slot0:updateOneStepBtn()
end

slot0.updateOutline = function(slot0)
end

slot0.updateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:Find("Icon")

	setText(slot1:Find("Count"), slot2.count)

	if slot2.type ~= DROP_TYPE_SHIP then
		setImageSprite(slot3, LoadSprite(slot2:getIcon()))
	else
		setImageSprite(slot3, LoadSprite("QIcon/" .. Ship.New({
			configId = slot2.id
		}):getPainting()))
	end
end

slot0.updateTaskList = function(slot0)
	slot0.taskUIList:align(#slot0.taskVOListForShow)
end

slot0.updateTask = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot17, slot18, slot21, slot20_1
	slot3 = slot1:Find("Go")
	slot4 = slot3:Find("Btn")
	slot5 = slot3:Find("Progress")
	slot6 = slot5:Find("Text")
	slot7 = slot1:Find("Get")
	slot8 = slot7:Find("Btn")
	slot9 = slot7:Find("Progress")
	slot10 = slot9:Find("Text")
	slot11 = slot1:Find("Got")
	slot12 = slot2_1:getTaskStatus()

	setActive(slot3, slot12 == 0)
	setActive(slot7, slot12 == 1)
	setActive(slot11, slot12 == 2)
	setImageSprite(slot1:Find("DayImg"), slot0_1.daySpriteList[slot0_1:getTaskUnlockSignCount(slot2_1)])
	setActive(slot1:Find("Lock"), not slot0_1:isTaskUnlocked(slot2_1))
	setText(slot1:Find("DescText"), slot2_1:getConfig("desc"))

	slot17 = slot2_1:getProgress()
	slot18 = slot2_1:getConfig("target_num")

	setSlider(slot5, 0, slot18, slot17)
	setText(slot6, slot17 .. "/" .. slot18)
	setSlider(slot9, 0, slot18, slot17)
	setText(slot10, slot17 .. "/" .. slot18)

	slot20_1 = slot0_1:getTaskAwardForShow(slot2_1)
	slot21 = UIItemList.New(slot1:Find("Drops"), slot0_1.itemTpl)

	slot21:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateItem(slot2, slot20_1[slot1 + 1])
		end
	end)
	slot21:align(#slot20_1)
	onButton(slot0_1, slot4, function ()
		pg.m02:sendNotification(GAME.TASK_GO, {
			taskVO = slot2_1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot8, function ()
		local slot0, slot1, slot2, slot3
		slot0 = function()
			pg.m02:sendNotification(GAME.SUBMIT_TASK, slot2_1.id)
			slot0_1:setLastSubmitTask({
				slot2_1.id
			})
		end

		slot1, slot2 = slot0_1:isTaskOverflow(slot2_1)

		if slot1 then
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("award_max_warning"),
				items = slot2,
				onYes = slot0
			})
		else
			slot0()
		end
	end, SFX_PANEL)
end

slot0.updateTaskProgress = function(slot0)
	local slot2
	slot1 = slot0:getTaskVOList()
	slot2 = 0
	slot3 = #slot1

	for slot7, slot8 in ipairs(slot1) do
		if slot0:isTaskUnlocked(slot8) then
			slot2 = slot2 + 1
		end
	end

	setText(slot0.taskProgressText, slot2 .. "/" .. slot3)
end

slot0.updateOneStepBtn = function(slot0)
	local slot1
	slot1 = 0

	for slot6, slot7 in ipairs(slot0:getTaskVOList()) do
		if slot7:getTaskStatus() == 1 and slot0:isTaskUnlocked(slot7) then
			slot1 = slot1 + 1
		end
	end

	setActive(slot0.oneStepBtnDisable, slot1 <= 1)
end

slot0.getTaskVOList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(pg.return_task_template.all) do
		table.insert(slot1, slot0.taskProxy:getTaskVO(slot6))
	end

	return slot1
end

slot0.getTaskVOListForShow = function(slot0_1)
	local slot1, slot2, slot5
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0_1.taskVOList) do
		if slot0_1:isTaskUnlocked(slot7) then
			table.insert(slot1, slot7)
		else
			table.insert(slot2, slot7)
		end
	end

	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:getTaskStatus()
		slot3 = slot1:getTaskStatus()

		if slot2 == 2 then
			slot2 = -1
		end

		if slot3 == 2 then
			slot3 = -1
		end

		if slot2 == slot3 then
			return slot0_1:getTaskUnlockSignCount(slot0) < slot0_1:getTaskUnlockSignCount(slot1)
		else
			return slot3 < slot2
		end
	end)
	table.sort(slot2, function (slot0, slot1)
		return slot0.id < slot1.id
	end)

	slot5 = {}

	for slot9, slot10 in ipairs(slot1) do
		table.insert(slot5, slot10)
	end

	for slot9, slot10 in ipairs(slot2) do
		table.insert(slot5, slot10)
	end

	return slot5
end

slot0.getTaskUnlockSignCount = function(slot0, slot1)
	return pg.return_task_template[slot1.id].reward_date
end

slot0.isTaskUnlocked = function(slot0, slot1)
	return slot0:getTaskUnlockSignCount(slot1) <= slot0.refluxProxy.signCount
end

slot0.isTaskOverflow = function(slot0, slot1)
	slot2 = getProxy(PlayerProxy):getRawData()
	slot4 = LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1])
	slot5 = slot0:getTaskAwardForShow(slot1)
	slot8, slot9 = Task.StaticJudgeOverflow(false, false, false, true, true, {
		{
			slot5[1].type,
			slot5[1].id,
			slot5[1].count
		}
	})

	return slot8, slot9
end

slot0.isTaskListOverflow = function(slot0)
	local slot1, slot3, slot11, slot12, slot13
	slot1 = {}

	for slot6, slot7 in ipairs(slot0:getTaskVOList()) do
		if slot7:getTaskStatus() == 1 and slot0:isTaskUnlocked(slot7) then
			slot9 = slot0:getTaskAwardForShow(slot7)
			slot10 = slot9[1].type
			slot11 = slot9[1].id
			slot12 = slot9[1].count
			slot13 = slot1[slot11]

			if not slot13 then
				slot13 = {
					slot10,
					slot11,
					slot12
				}
			else
				slot13[3] = slot13[3] + slot12
			end

			slot1[slot11] = slot13
		end
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot1) do
		table.insert(slot3, slot8)
	end

	slot4, slot5 = Task.StaticJudgeOverflow(false, false, false, true, true, slot3)

	return slot4, slot5
end

slot0.setLastSubmitTask = function(slot0, slot1)
	slot0.lastSubmitTaskIDList = slot1
end

slot0.clearLastSubmitTask = function(slot0)
	slot0.lastSubmitTaskIDList = {}
end

slot0.calcLastSubmitTaskPT = function(slot0)
	local slot1
	slot1 = 0
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.lastSubmitTaskIDList) do
		slot8 = pg.return_task_template[slot7]
		slot1 = slot1 + slot8.pt_award
		slot2 = slot8.pt_item
	end

	slot0:clearLastSubmitTask()

	return {
		type = DROP_TYPE_ITEM,
		id = slot2,
		count = slot1
	}
end

slot0.getTaskAwardForShow = function(slot0, slot1)
	local slot3, slot5
	slot3 = pg.return_task_template[slot1.id]
	slot5 = slot0.refluxProxy.returnLV
	slot6 = nil

	for slot10, slot11 in ipairs(slot3.level) do
		slot13 = slot11[2]

		if slot11[1] <= slot5 and slot5 <= slot13 then
			slot6 = slot10
		end
	end

	slot7 = {}
	slot9 = slot3.award_display[slot6]

	table.insert(slot7, Drop.New({
		type = slot9[1],
		id = slot9[2],
		count = slot9[3]
	}))
	table.insert(slot7, Drop.New({
		type = DROP_TYPE_ITEM,
		id = slot3.pt_item,
		count = slot3.pt_award
	}))

	return slot7
end

slot0.isAnyTaskCanGetAward = function()
	local slot0, slot2, slot4, slot1_1, slot3_1
	slot0 = getProxy(TaskProxy)
	slot1_1 = getProxy(RefluxProxy)
	slot2 = {}

	for slot6, slot7 in ipairs(pg.return_task_template.all) do
		table.insert(slot2, slot0:getTaskVO(slot7))
	end

	slot3_1 = function(slot0)
		return pg.return_task_template[slot0.id].reward_date
	end

	slot4 = function(slot0)
		return slot3_1(slot0) <= slot1_1.signCount
	end

	for slot8, slot9 in ipairs(slot2) do
		if slot9:getTaskStatus() == 1 and slot4(slot9) then
			return true
		end
	end

	return false
end

return slot0
