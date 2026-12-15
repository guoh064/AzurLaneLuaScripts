local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("SenrankaguraMedalScene", import("..base.BaseUI"))
slot1_0, slot2_0 = nil
slot3_0 = 4
slot4_0 = "shan_luan_task_help"
slot5_0 = "shan_luan_task_help"

slot0.getUIName = function(slot0)
	return "SenrankaguraMedalUI"
end

slot0.GetTaskCountAble = function()
	local slot0, slot3, slot4, slot10, slot11, slot12, slot13, slot5_1
	slot0 = ActivityConst.SENRANKAGURA_TASK_ID

	if not getProxy(ActivityProxy):getActivityById(slot0) then
		return false
	end

	slot3 = {}
	slot4 = 0

	for slot8, slot9 in ipairs(pg.activity_template[slot0].config_client.player_task) do
		for slot13, slot14 in ipairs(slot9) do
			table.insert(slot3, slot14)
		end
	end

	slot5_1 = nil

	slot5_1 = function(slot0)
		local slot1, slot2, slot3
		if not slot0 then
			return true
		end

		slot1 = getProxy(TaskProxy):getTaskById(slot0)
		slot2 = getProxy(TaskProxy):getFinishTaskById(slot0)

		if not slot1 and not slot2 then
			return false
		end

		slot3 = pg.task_data_template[slot0].activity_client_config.before

		if slot1 and slot1:getTaskStatus() <= 0 then
			return false
		end

		return slot5_1(slot3)
	end

	for slot9 = 1, #slot3 do
		slot10 = slot3[slot9]
		slot11 = getProxy(TaskProxy):getTaskById(slot10)

		if slot11 then
			slot12 = pg.task_data_template[slot10].activity_client_config.before

			if slot11:getTaskStatus() == 1 then
				slot13 = pg.task_data_template[slot10].activity_client_config.before

				if not slot13 then
					slot4 = slot4 + 1
				elseif slot5_1(slot13) then
					slot4 = slot4 + 1
				end
			end
		end
	end

	return slot4 > 0, slot4
end

slot0.init = function(slot0_1)
	local slot1, slot2, slot6, slot7, slot5_1
	slot0_1.activityId = ActivityConst.SENRANKAGURA_TASK_ID
	slot0_1.taskActivity = getProxy(ActivityProxy):getActivityById(slot0_1.activityId)
	slot0_1.taskIds = pg.activity_template[slot0_1.activityId].config_client.player_task
	slot0_1.taskCount = 0
	slot0_1.allTasksIds = {}

	for slot4, slot5_1 in ipairs(slot0_1.taskIds) do
		slot0_1.taskCount = slot0_1.taskCount + #slot5_1

		for slot9, slot10 in ipairs(slot5_1) do
			table.insert(slot0_1.allTasksIds, slot10)
		end
	end

	slot0_1.openTaskFlag = slot0_1.contextData.task
	slot0_1.buffs = pg.activity_template[slot0_1.activityId].config_client.buff
	slot0_1.ptId = pg.activity_template[slot0_1.activityId].config_client.pt_id
	slot0_1.ptName = pg.player_resource[slot0_1.ptId].name
	slot0_1.ptMaxNum = #slot0_1.allTasksIds
	slot1_0 = #slot0_1.taskIds
	slot2_0 = #slot0_1.buffs
	slot0_1.taskListDatas = {}

	for slot4 = 1, #slot0_1.taskIds do
		slot6 = {}

		for slot10, slot11 in ipairs(slot0_1.taskIds[slot4]) do
			slot0_1:initTaskListIds(slot11, slot6)
		end

		slot0_1:sortListDatas(slot6)
		table.insert(slot0_1.taskListDatas, slot6)
	end

	slot1 = findTF(slot0_1._tf, "ad")
	slot0_1.btnDetail = findTF(slot1, "btnDetail")
	slot0_1.btnBack = findTF(slot1, "frame/btnBack")
	slot0_1.btnHelp = findTF(slot1, "frame/btnHelp")
	slot0_1.btnHome = findTF(slot1, "frame/btnHome")
	slot0_1.hxTf = findTF(slot1, "hx")

	setActive(slot0_1.hxTf, PLATFORM_CODE == PLATFORM_CH)
	onButton(slot0_1, slot0_1.btnDetail, function ()
		if slot0_1:getMedalGetAble() then
			pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
				cmd = 1,
				activity_id = ActivityConst.SENRANKAGURA_MEDAL_ID
			})
		elseif slot0_1.taskActivity then
			slot0_1:openDetailPane()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))
		end
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnHome, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_CONFIRM)

	slot5_1 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[slot4_0].tip
		})
	end

	onButton(slot0_1, slot0_1.btnHelp, slot5_1, SFX_CONFIRM)

	slot0_1.btnPlayers = {}

	for slot5_1 = 1, slot1_0 do
		slot6 = slot5_1
		slot7 = findTF(slot1, "player/" .. slot5_1)
		GetComponent(findTF(slot7, "img"), typeof(Image)).alphaHitTestMinimumThreshold = 0.5

		if slot0_1.taskActivity then
			onButton(slot0_1, slot7, function ()
				slot0_1:openTaskPanel(slot5_1)
			end, SFX_CONFIRM)
		end

		setActive(findTF(slot7, "redTip"), false)
		table.insert(slot0_1.btnPlayers, slot7)
	end

	slot2 = findTF(slot0_1._tf, "pop")
	slot0_1.detailPanel = findTF(slot2, "detailPanel")

	setActive(slot0_1.detailPanel, false)
	slot0_1:initDetailPanel()

	slot0_1.taskPanel = findTF(slot2, "taskPanel")

	setActive(slot0_1.taskPanel, false)
	slot0_1:initTaskPanel()

	slot0_1.submitPanel = findTF(slot2, "submitPanel")

	setActive(slot0_1.submitPanel, false)
	slot0_1:initSubmitPanel()
end

slot0.didEnter = function(slot0)
	slot0:updateUI()

	if slot0.taskActivity and slot0.openTaskFlag then
		slot0.openTaskFlag = false

		slot0:openTaskPanel()
	end
end

slot0.updateUI = function(slot0)
	local slot1, slot7, slot8, slot12, slot17
	slot1 = slot0:getMedalGetAble()

	setActive(findTF(slot0.btnDetail, "detail"), not slot1 and slot0.taskActivity)
	setActive(findTF(slot0.btnDetail, "get"), slot1)

	slot3 = getProxy(ActivityProxy):getActivityById(ActivityConst.SENRANKAGURA_MEDAL_ID)
	slot4 = slot3.data2_list
	slot5 = slot3:GetPicturePuzzleIds()

	for slot9 = 1, #slot0.btnPlayers do
		slot10 = slot5[slot9]
		slot11 = slot0.btnPlayers[slot9]

		setActive(findTF(slot11, "medal/icon"), table.contains(slot4, slot10))
		setActive(findTF(slot11, "img/got"), table.contains(slot4, slot10))
	end

	slot7 = getProxy(ActivityProxy):getActivityById(ActivityConst.SENRANKAGURA_MEDAL_ID)
	slot8 = slot7.data1_list
	slot9 = slot7.data2_list
	slot10 = false

	for slot14 = 1, #slot8 do
		if not slot10 and not table.contains(slot9, slot8[slot14]) then
			slot10 = true

			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot8[slot14],
				actId = slot7.id
			})
		end
	end

	if slot0.taskActivity then
		slot11 = slot0:getGetAbleTask()
		slot12 = {}

		for slot16 = 1, #slot0.taskIds do
			slot17 = slot16

			for slot21, slot22 in ipairs(slot0.taskIds[slot16]) do
				if table.contains(slot11, slot22) then
					if not slot12[slot17] then
						slot12[slot17] = 1
					else
						slot12[slot17] = slot12[slot17] + 1
					end
				end
			end
		end

		for slot16 = 1, #slot0.btnPlayers do
			setActive(findTF(slot0.btnPlayers[slot16], "redTip"), slot12[slot16] ~= nil)
		end

		slot0:updateDetailPanel()
		slot0:updateTask()
	end
end

slot0.getMedalGetAble = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.SENRANKAGURA_MEDAL_ID)
	slot3 = slot2.data1_list

	if #slot2.data2_list == #slot2:GetPicturePuzzleIds() and slot2.data1 ~= 1 then
		return true
	end

	return false
end

slot0.openDetailPane = function(slot0)
	setActive(slot0.detailPanel, true)
end

slot0.initDetailPanel = function(slot0_1)
	local slot1, slot5, slot7
	slot0_1.detailSlider = findTF(slot0_1.detailPanel, "ad/progressSlider")
	slot0_1.detailClose = findTF(slot0_1.detailPanel, "ad/btnClose")
	slot5 = SOUND_BACK

	onButton(slot0_1, findTF(slot0_1.detailPanel, "ad/black"), function ()
		setActive(slot0_1.detailPanel, false)
	end, slot5)
	onButton(slot0_1, slot0_1.detailClose, function ()
		setActive(slot0_1.detailPanel, false)
	end)

	slot0_1.detailProgressTipContent = findTF(slot0_1.detailPanel, "ad/progressDetail")
	slot0_1.detailProgressTipTpl = findTF(slot0_1.detailPanel, "ad/progressDetail/tipTpl")

	setActive(slot0_1.detailProgressTipTpl, false)

	slot1 = findTF(slot0_1.detailPanel, "ad/progressDetail").sizeDelta.x
	slot0_1.medalTfs = {}

	for slot5 = 1, slot1_0 do
		table.insert(slot0_1.medalTfs, findTF(slot0_1.detailPanel, "ad/medals/" .. slot5))
	end

	for slot5 = 1, slot2_0 do
		slot7 = tf(instantiate(slot0_1.detailProgressTipTpl))

		setImageSprite(findTF(slot7, "num"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "buff_" .. slot5), true)
		setImageSprite(findTF(slot7, "count"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "buff_count_" .. slot5), true)

		slot7.anchoredPosition = Vector3(slot0_1.buffs[slot5].pt[1] / slot0_1.ptMaxNum * slot1, 0, 0)

		SetParent(slot7, slot0_1.detailProgressTipContent)
		SetActive(slot7, true)
	end

	slot0_1.detailBuffTfs = {}

	for slot5 = 1, slot3_0 do
		table.insert(slot0_1.detailBuffTfs, findTF(slot0_1.detailPanel, "ad/buff/" .. slot5))
	end

	slot0_1.detailProgressDesc = findTF(slot0_1.detailPanel, "ad/progressDesc")
	slot0_1.detailLevelDesc = findTF(slot0_1.detailPanel, "ad/levelDesc")
end

slot0.updateDetailPanel = function(slot0)
	local slot1, slot2, slot3, slot5, slot6, slot7, slot8
	slot1 = slot0:getPtNum()
	slot2 = slot0:getBuildLv(slot1)
	slot3 = nil

	if slot2 ~= 0 then
		slot3 = slot0.buffs[slot2].benefit
	end

	for slot7 = 1, slot3_0 do
		slot8 = nil

		setText(findTF(slot0.detailBuffTfs[slot7], "desc"), (not slot3 or pg.benefit_buff_template[slot3[slot7]].desc) and i18n("shan_luan_task_buff_default"))
	end

	setSlider(slot0.detailSlider, 0, slot0.ptMaxNum, slot1)

	slot5 = getProxy(ActivityProxy):getActivityById(ActivityConst.SENRANKAGURA_MEDAL_ID)
	slot6 = slot5.data1_list
	slot7 = slot5.data2_list
	slot8 = slot5:GetPicturePuzzleIds()

	for slot12 = 1, #slot0.medalTfs do
		setActive(findTF(slot0.medalTfs[slot12], "icon"), table.contains(slot7, slot8[slot12]))
	end

	setText(findTF(slot0.detailProgressDesc, "desc"), i18n("shan_luan_task_progress_tip", slot0:getTaskCompleteCount() .. "/" .. slot0.taskCount))
	setText(findTF(slot0.detailLevelDesc, "desc"), i18n("shan_luan_task_level_tip", "Lv." .. slot2))
end

slot0.getTaskCompleteCount = function(slot0)
	local slot1
	slot1 = 0

	for slot6, slot7 in ipairs(slot0:getActiveTask()) do
		if slot0:getTask(slot7):getTaskStatus() == 2 then
			slot1 = slot1 + 1
		else
			print()
		end
	end

	return slot1
end

slot0.getPtNum = function(slot0)
	local slot1
	slot1 = 0
	slot1 = slot0.ptId and (getProxy(PlayerProxy):getData()[slot0.ptName] or 0) or getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2):GetBuildingLevelSum()

	if slot0.ptMaxNum < slot1 then
		slot1 = slot0.ptMaxNum
	end

	return slot1
end

slot0.getBuildLv = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6 = #slot0.buffs, 1, -1 do
		if slot0.buffs[slot6].pt[1] <= slot1 and slot2 < slot6 then
			slot2 = slot6 or slot2
		end
	end

	return slot2
end

slot0.initTaskListIds = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = nil
	slot3 = pg.task_data_template[slot1].activity_client_config.before
	slot5 = {
		id = slot1,
		before = slot3,
		special = pg.task_data_template[slot1].activity_client_config.special or false
	}

	for slot9, slot10 in ipairs(slot2) do
		for slot14, slot15 in ipairs(slot10) do
			if slot15.id == slot3 then
				table.insert(slot10, slot5)

				return
			elseif slot15.before == slot1 then
				table.insert(slot10, slot5)

				return
			end
		end
	end

	table.insert(slot2, {
		slot5
	})
end

slot0.initTaskPanel = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11, slot13, slot14, slot19, slot21, slot27, slot28
	slot2 = findTF(slot0_1.taskPanel, "ad/frame/btnHelp")
	slot3 = findTF(slot0_1.taskPanel, "ad/frame/btnHome")

	onButton(slot0_1, findTF(slot0_1.taskPanel, "ad/frame/btnBack"), function ()
		setActive(slot0_1.taskPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot2, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[slot5_0].tip
		})
	end, SFX_CONFIRM)

	slot0_1.taskTagTfs = {}
	slot4 = findTF(slot0_1.taskPanel, "ad/tag/content")
	slot5 = findTF(slot0_1.taskPanel, "ad/tag/content/tagTpl")

	setActive(slot5, false)

	for slot9 = 1, slot1_0 do
		local slot10_1
		slot10_1 = slot9
		slot11 = tf(instantiate(slot5))

		setImageSprite(findTF(slot11, "icon"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "player_icon_" .. slot9), true)
		SetParent(slot11, slot4)
		setActive(slot11, true)
		table.insert(slot0_1.taskTagTfs, slot11)
		onButton(slot0_1, slot11, function ()
			slot0_1:taskSelectTag(slot10_1, true)
		end, SFX_CONFIRM)
	end

	slot0_1.taskButtonTpl = findTF(slot0_1.taskPanel, "ad/taskButtonTpl")
	slot0_1.taskList = {}
	slot6 = findTF(slot0_1.taskPanel, "ad/task/content")
	slot0_1.taskDragTf = findTF(slot0_1.taskPanel, "ad/task/drag")
	slot7 = findTF(slot0_1.taskPanel, "ad/taskTpl")
	slot8 = findTF(slot0_1.taskPanel, "ad/taskButtonTpl")

	setActive(slot7, false)
	setActive(slot8, false)

	slot0_1.taskGroups = {}

	for slot12 = 1, slot1_0 do
		slot13 = {}
		slot14 = slot0_1.taskListDatas[slot12]

		for slot18 = 1, #slot14 do
			slot19 = tf(instantiate(slot7))

			setParent(slot19, slot6)
			setActive(slot19, true)

			slot21 = {}

			for slot25, slot26_1 in ipairs(slot14[slot18]) do
				slot27 = tf(instantiate(slot8))
				slot27.anchoredPosition = Vector2(slot26_1.pos[1] * 325 + slot26_1.pos[2] * 90, slot26_1.pos[2] * 190)
				slot28 = slot26_1.special

				if slot28 then
					if slot26_1.pos[2] ~= 0 then
						setImageSprite(findTF(slot27, "get"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "task_get_" .. 4), true)
						setImageSprite(findTF(slot27, "got"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "task_got_" .. 4), true)
					else
						setImageSprite(findTF(slot27, "get"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "task_get_" .. 2), true)
						setImageSprite(findTF(slot27, "got"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "task_got_" .. 2), true)
					end
				elseif not slot28 and slot26_1.pos[2] ~= 0 then
					setImageSprite(findTF(slot27, "get"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "task_get_" .. 3), true)
					setImageSprite(findTF(slot27, "got"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "task_got_" .. 3), true)
				end

				setActive(slot27, true)
				SetParent(slot27, slot19)
				table.insert(slot21, {
					tf = slot27,
					data = slot26_1
				})
				onButton(slot0_1, slot27, function ()
					slot0_1:openSubmitPanel(slot26_1)
				end, SFX_CONFIRM)
			end

			slot13.listTf = slot19
			slot13.taskDic = slot21
		end

		table.insert(slot0_1.taskGroups, slot13)
	end

	slot0_1.taskButtonTpl = findTF(slot0_1.taskPanel, "ad/buttonTpl")
	slot0_1.taskBtnGetAll = findTF(slot0_1.taskPanel, "ad/btnGetAll")

	onButton(slot0_1, slot0_1.taskBtnGetAll, function ()
		local slot0
		slot0 = slot0_1:getGetAbleTask()

		if slot0 and #slot0 > 0 then
			slot0_1:emit(SenrankaguraMedalMediator.SUBMIT_TASK_ALL, slot0)
		end
	end, SFX_CONFIRM)
end

slot0.updateTask = function(slot0)
	local slot12, slot13, slot14, slot15, slot16, slot18
	for slot4 = 1, #slot0.taskGroups do
		for slot10, slot11 in ipairs(slot0.taskGroups[slot4].taskDic) do
			slot12 = slot11.tf
			slot13 = slot0:getTask(slot11.data.id)

			setActive(findTF(slot12, "lock"), false)
			setActive(findTF(slot12, "getAble"), false)
			setActive(findTF(slot12, "get"), false)
			setActive(findTF(slot12, "got"), false)

			if slot13 then
				if slot0:checkTaskBeforeComplete(slot13:getConfig("activity_client_config").before) then
					if slot13:getTaskStatus() == 0 then
						setActive(findTF(slot12, "get"), true)
					elseif slot13:getTaskStatus() == 1 then
						setActive(findTF(slot12, "get"), true)
						setActive(findTF(slot12, "getAble"), true)
					elseif slot13:getTaskStatus() == 2 then
						setActive(findTF(slot12, "got"), true)
					end
				else
					setActive(findTF(slot12, "lock"), true)
					setActive(findTF(slot12, "get"), true)
				end
			else
				setActive(findTF(slot12, "lock"), true)
				setActive(findTF(slot12, "get"), true)
			end
		end
	end

	if #slot0:getGetAbleTask() > 0 then
		setActive(slot0.taskBtnGetAll, true)
	else
		setActive(slot0.taskBtnGetAll, false)
	end

	for slot5 = 1, #slot0.taskGroups do
		slot7 = slot0.taskGroups[slot5].listTf

		for slot11, slot12 in ipairs(slot0.taskGroups[slot5].taskDic) do
			slot13 = slot12.data.pos
			slot14 = slot12.data.before
			slot15 = slot12.tf

			setActive(findTF(slot15, "line/back"), false)
			setActive(findTF(slot15, "line/bottom"), false)
			setActive(findTF(slot15, "line/top"), false)
			slot15:SetAsFirstSibling()

			if not slot14 then
				setActive(findTF(slot15, "line"), false)
			else
				slot16 = slot0:getTaskPos(slot14)
				slot17 = slot0:getTask(slot14)
				slot18 = slot0:checkTaskBeforeComplete(slot14) and Color.New(0.9921568627450981, 0.9647058823529412, 0.8666666666666667)
				slot18 = slot18 or Color.New(0.48627450980392156, 0.35294117647058826, 0.2901960784313726)

				if slot16[1] < slot13[1] then
					setActive(findTF(slot15, "line/back"), true)
					setImageColor(findTF(slot15, "line/back"), slot18)
				elseif slot16[2] < slot13[2] then
					setActive(findTF(slot15, "line/bottom"), true)
					setImageColor(findTF(slot15, "line/bottom"), slot18)
				else
					setActive(findTF(slot15, "line/top"), true)
					setImageColor(findTF(slot15, "line/top"), slot18)
				end

				setActive(findTF(slot15, "line"), true)
			end
		end
	end
end

slot0.checkTaskBeforeComplete = function(slot0, slot1)
	local slot4
	if not slot1 then
		return true
	end

	slot3 = slot0:getTaskGroupData(slot1).before
	slot4 = slot0:getTask(slot1)

	if not slot4 then
		return true
	end

	if slot4:getTaskStatus() == 0 then
		return false
	end

	if slot4:getTaskStatus() >= 1 then
		return slot0:checkTaskBeforeComplete(slot3)
	end

	return true
end

slot0.getTaskGroupData = function(slot0, slot1)
	for slot5 = 1, #slot0.taskGroups do
		for slot10, slot11 in ipairs(slot0.taskGroups[slot5].taskDic) do
			if slot11.data.id == slot1 then
				return slot11.data
			end
		end
	end

	return nil
end

slot0.getTaskPos = function(slot0, slot1)
	for slot5 = 1, #slot0.taskGroups do
		for slot10, slot11 in ipairs(slot0.taskGroups[slot5].taskDic) do
			if slot11.data.id == slot1 then
				return slot11.data.pos
			end
		end
	end

	return nil
end

slot0.getTask = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(TaskProxy)
	slot3 = nil
	slot3 = slot2:getTaskById(slot1)

	if slot3 then
		return slot3
	end

	slot3 = slot2:getFinishTaskById(slot1)

	if slot3 then
		return slot3
	end

	return nil
end

slot0.getGetAbleTask = function(slot0)
	local slot1, slot3, slot8
	slot1 = {}
	slot2 = getProxy(TaskProxy)
	slot3 = slot0:getActiveTask()

	for slot7 = 1, #slot3 do
		slot8 = slot2:getTaskById(slot3[slot7])

		if slot8 and slot8:getTaskStatus() == 1 then
			table.insert(slot1, slot8.id)
		end
	end

	return slot1
end

slot0.getActiveTask = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, #slot0.taskGroups do
		for slot10, slot11 in ipairs(slot0.taskGroups[slot5].taskDic) do
			if not slot11.data.before then
				table.insert(slot1, slot11.data.id)
			elseif slot0:checkTaskBeforeComplete(slot11.data.before) then
				table.insert(slot1, slot11.data.id)
			end
		end
	end

	return slot1
end

slot0.taskSelectTag = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot5_1
	slot3 = 0

	if slot0_1.currentSelectIndex then
		slot3 = math.abs(slot0_1.currentSelectIndex - slot1)
	end

	slot0_1.currentSelectIndex = slot1
	slot0_1.currentSelectTag = slot0_1.taskTagTfs[slot1]
	slot0_1.currentTaskDatas = slot0_1.taskListDatas[slot1]

	for slot7 = 1, #slot0_1.taskTagTfs do
		slot8 = slot0_1.taskTagTfs[slot7]

		setActive(findTF(slot8, "select"), slot0_1.currentSelectTag == slot8)
	end

	slot0_1.taskScrollRect = GetComponent(findTF(slot0_1.taskPanel, "ad/task"), typeof(ScrollRect))
	slot4 = slot1_0 - 1
	slot5_1 = Vector2(slot0_1.taskScrollRect.normalizedPosition.x, slot0_1.taskScrollRect.normalizedPosition.y)

	if slot2 then
		slot6 = slot0_1.taskScrollRect.normalizedPosition.y
		slot7 = (slot4 - (slot1 - 1)) / slot4

		if LeanTween.isTweening(go(slot0_1._tf)) then
			LeanTween.cancel(go(slot0_1._tf))
		end

		slot8 = LeanTween.value(go(slot0_1._tf), slot6, slot7, 0.3 + slot3 * 0.1)

		slot8:setOnUpdate(System.Action_float(function (slot0)
			slot5_1.y = slot0
			slot0_1.taskScrollRect.normalizedPosition = slot5_1

			slot0_1.taskScrollRect.onValueChanged:Invoke(slot5_1)
		end))
	else
		scrollTo(slot0_1.taskScrollRect, 0, (slot4 - (slot1 - 1)) / slot4)
	end
end

slot0.openTaskPanel = function(slot0, slot1)
	slot0:taskSelectTag(slot1 or 1, false)
	setActive(slot0.taskPanel, true)
end

slot0.sortListDatas = function(slot0, slot1)
	local slot3, slot4, slot9, slot10, slot15, slot16, slot17, slot18, slot19, slot2_1
	slot2_1 = nil

	slot3 = function(slot0)
		for slot4, slot5 in ipairs(slot2_1) do
			if slot5[1] == slot0[1] and slot5[2] == slot0[2] then
				return false
			end
		end

		return true
	end

	slot4 = function(slot0, slot1)
		for slot5, slot6 in ipairs(slot1) do
			if slot6.id == slot0 then
				return slot6
			end
		end
	end

	for slot8 = 1, #slot1 do
		slot2_1 = {}
		slot9 = slot1[slot8]
		slot10 = nil

		for slot14 = 1, #slot9 do
			slot15 = nil
			slot16 = slot9[slot14]

			if not slot16.before then
				slot15 = {
					0,
					0
				}
			elseif slot16.before then
				slot17 = slot4(slot16.before, slot9)

				assert(slot17, "找不到前置id.." .. slot16.before)

				slot18 = slot17.pos
				slot19 = {
					slot18[1] + 1,
					slot18[2]
				}

				for slot23 = 1, 10 do
					if slot3(slot19) then
						break
					else
						if slot23 == 1 then
							slot19[1] = slot19[1] - 1
						end

						if slot19[2] > 0 then
							slot19[2] = slot19[2] * -1
						else
							slot19[2] = math.abs(slot19[2]) + 1
						end

						if slot18[2] - slot19[2] > 1 then
							slot17.pos = {
								slot19[1],
								slot19[2]
							}
							slot19[1] = slot19[1] + 1
						end
					end

					assert(slot23 ~= 10, "任务分支超过10个")
				end

				slot15 = slot19
			end

			slot16.pos = slot15

			table.insert(slot2_1, slot15)
		end
	end
end

slot0.openSubmitPanel = function(slot0, slot1)
	local slot3, slot4
	setActive(slot0.submitPanel, true)
	setImageSprite(findTF(slot0.submitPanel, "icon/img"), GetSpriteFromAtlas("ui/senrankaguramedalui_atlas", "player_icon_" .. slot0.currentSelectIndex), true)

	slot3 = slot0:getTask(slot1.id)
	slot4 = slot0:checkTaskBeforeComplete(slot1.before)

	if slot3 then
		slot0.selectTask = slot3

		setText(findTF(slot0.submitPanel, "taskDesc"), slot3:getConfig("desc"))
		setText(findTF(slot0.submitPanel, "img/taskName"), slot3:getConfig("name"))
		setText(findTF(slot0.submitPanel, "progress/taskProgress"), setColorStr(slot3:getProgress(), "#C2695B") .. "/" .. setColorStr(slot3:getConfig("target_num"), "#9D6B59"))
		slot0:setSubmitAward(slot3:getConfig("award_display"))
		setActive(slot0.submitGo, slot3:getTaskStatus() == 0 or not slot4)
		setActive(slot0.submitGet, slot3:getTaskStatus() == 1 and slot4)
		setActive(slot0.submitGot, slot3:getTaskStatus() == 2)
	end
end

slot0.initSubmitPanel = function(slot0_1)
	slot0_1.submitGet = findTF(slot0_1.submitPanel, "get")
	slot0_1.submitGot = findTF(slot0_1.submitPanel, "got")
	slot0_1.submitGo = findTF(slot0_1.submitPanel, "go")
	slot0_1.submitbtnBack = findTF(slot0_1.submitPanel, "back")
	slot0_1.submitDisplayContent = findTF(slot0_1.submitPanel, "itemDisplay/viewport/content")
	slot0_1.submitItemTpl = findTF(slot0_1.submitPanel, "itemDisplay/viewport/content/item")

	setActive(slot0_1.submitItemTpl, false)

	slot0_1.submitItemDesc = findTF(slot0_1.submitPanel, "itemDesc")
	slot0_1.submitItems = {}

	onButton(slot0_1, findTF(slot0_1.submitPanel, "black"), function ()
		setActive(slot0_1.submitPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.submitbtnBack, function ()
		setActive(slot0_1.submitPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.submitGet, function ()
		if slot0_1.selectTask then
			slot0_1:emit(SenrankaguraMedalMediator.SUBMIT_TASK, slot0_1.selectTask.id)
		end

		setActive(slot0_1.submitPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.submitGo, function ()
		setActive(slot0_1.submitPanel, false)

		if slot0_1.selectTask then
			slot0_1:emit(SenrankaguraMedalMediator.TASK_GO, slot0_1.selectTask)
		end
	end, SOUND_BACK)
	setText(findTF(slot0_1.submitPanel, "bg/txtDesc"), i18n("ryza_task_detail_content"))
	setText(findTF(slot0_1.submitPanel, "bg/txtAward"), i18n("ryza_task_detail_award"))
end

slot0.setSubmitAward = function(slot0_1, slot1)
	local slot6
	if #slot0_1.submitItems < #slot1 then
		for slot5 = 1, #slot1 - #slot0_1.submitItems do
			slot6 = tf(instantiate(slot0_1.submitItemTpl))

			setParent(slot6, slot0_1.submitDisplayContent)
			table.insert(slot0_1.submitItems, slot6)
		end
	end

	for slot5 = 1, #slot0_1.submitItems do
		slot6 = slot0_1.submitItems[slot5]

		if slot5 <= #slot1 then
			local slot7_1
			slot7_1 = {
				type = slot1[slot5][1],
				id = slot1[slot5][2],
				count = slot1[slot5][3]
			}

			updateDrop(slot6, slot7_1)
			onButton(slot0_1, slot6, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot7_1)
			end, SFX_PANEL)
			setActive(slot6, true)
		else
			setActive(slot6, false)
		end
	end
end

slot0.willExit = function(slot0)
	if LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end
end

return slot0
