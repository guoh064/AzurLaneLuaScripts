slot0 = class("SenrankaguraTaskPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.activityProxy = getProxy(ActivityProxy)

	slot0:findUI()
end

slot0.OnDataSetting = function(slot0)
	slot0.configID = slot0.activity:getConfig("config_id")
	slot0.configData = pg.activity_event_turning[slot0.configID]
	slot0.groupNum = slot0.configData.total_num
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1
	slot1 = slot0:getCurIndex()

	if slot0.markClickPos and slot0.markClickPos > 0 then
		print("有操作再更新任务面板")
		slot0:openTaskAni()
	elseif slot1 > 0 then
		if slot0.activity.data4 <= slot0.groupNum then
			print("直接更新任务面板")
			slot0:updateTaskPanel()
			setActive(slot0.posPanel, false)
			setActive(slot0.taskPanel, true)
		end
	elseif slot1 == 0 then
		slot0:updatePosPanel()
		setActive(slot0.posPanel, true)
		setActive(slot0.taskPanel, false)

		if slot0.groupNum < slot0:getStep() then
			-- Nothing
		end
	end

	slot0:check()
	slot0:updateLogText()
end

slot0.onDestroy = function(slot0)
end

slot0.findUI = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot9
	slot1 = slot0_1._tf:Find("IconList")
	slot0_1.nameList = {
		"feiniao",
		"banjiu",
		"yan",
		"xuequan",
		"xuebugui",
		"zi",
		"xishao"
	}
	slot0_1.paintingList = {
		"asuka",
		"ikaruga",
		"homura",
		"yumi",
		"fubuki",
		"murasaki",
		"yuuyaki"
	}
	slot0_1.iconSpriteDict = {}

	for slot5, slot6 in ipairs(slot0_1.nameList) do
		local slot8_1
		slot8_1 = getImageSprite(slot1:Find(slot6))
		slot0_1.iconSpriteDict[slot5] = slot8_1
		slot0_1.iconSpriteDict[slot6] = slot8_1
	end

	slot2 = slot0_1._tf:Find("HXList")
	slot0_1.hxSpriteDict = {}

	for slot7, slot8_1 in ipairs({
		"feiniao",
		"yan",
		"xuequan",
		"xuebugui",
		"xishao"
	}) do
		slot0_1.hxSpriteDict[slot8_1] = getImageSprite(slot2:Find(slot8_1))
	end

	slot0_1.hxPosDict = {
		feiniao = {
			x = -47,
			y = -7
		},
		yan = {
			x = 24,
			y = -176
		},
		xuequan = {
			x = -92,
			y = -126
		},
		xuebugui = {
			x = 5,
			y = 22
		},
		xishao = {
			x = -86,
			y = -21
		}
	}
	slot0_1.paintingPosDict = {
		feiniao = {
			x = 42,
			y = -22
		},
		banjiu = {
			x = 23,
			y = -8
		},
		yan = {
			x = -11,
			y = 20
		},
		xuequan = {
			x = 39,
			y = 30
		},
		xuebugui = {
			x = 26,
			y = 12
		},
		zi = {
			x = 46,
			y = 36
		},
		xishao = {
			x = 20,
			y = -1
		}
	}
	slot0_1.posPanel = slot0_1._tf:Find("PosPanel")
	slot0_1.finalLockTF = slot0_1.posPanel:Find("FinalAward/Lock")
	slot0_1.finalGotTF = slot0_1.posPanel:Find("FinalAward/Got")
	slot0_1.posTFList = {}
	slot4 = slot0_1.posPanel:Find("PosList")

	for slot8_1 = 1, #slot0_1.nameList do
		slot9 = slot4:Find(slot8_1)

		table.insert(slot0_1.posTFList, slot9)
		onButton(slot0_1, slot9:Find("Get"), function ()
			local slot0
			slot0 = slot0_1:getStep()

			if slot0 < slot0_1:getCurDayCount() and slot0 < slot0_1.groupNum then
				slot0_1.markClickPos = slot8_1

				slot0_1:selectPos(slot8_1)
			end
		end, SFX_PANEL)
	end

	slot0_1.taskPanel = slot0_1._tf:Find("TaskPanel")
	slot0_1.paintingTF = slot0_1.taskPanel:Find("PaintingPanel/Main/Painting")
	slot0_1.paintingHXTF = slot0_1.taskPanel:Find("PaintingPanel/Main/HX")
	slot0_1.progressTFList = {}
	slot5 = slot0_1.taskPanel:Find("Progress")

	for slot9 = 1, #slot0_1.nameList do
		slot0_1.progressTFList[slot9] = slot5:Find(slot9)
	end

	slot0_1.taskTFList = {
		slot0_1.taskPanel:Find("Task1"),
		slot0_1.taskPanel:Find("Task2")
	}
	slot0_1.logText = slot0_1._tf:Find("LogText")
end

slot0.updatePosPanel = function(slot0)
	local slot2
	slot2 = slot0.activity.data1_list

	for slot6, slot7 in ipairs(slot0.posTFList) do
		slot9 = slot7:Find("Got")

		setImageSprite(slot9:Find("Icon"), slot0.iconSpriteDict[slot2[slot6]], true)
		setActive(slot9, slot2[slot6] > 0)
	end

	slot3 = slot0:isGotFinalAward()

	setActive(slot0.finalGotTF, slot3)
	setActive(slot0.finalLockTF, not slot3)
end

slot0.updateTaskPanel = function(slot0)
	slot0:updateTaskList()
	slot0:updateProgress()
	slot0:updatePainting()
end

slot0.updateTaskList = function(slot0_1)
	local slot1, slot10, slot11, slot13, slot14, slot15, slot16, slot17, slot18, slot20, slot23
	slot1 = slot0_1:getCurTaskIDList()

	for slot5, slot6 in ipairs(slot0_1.taskTFList) do
		local slot8_1, slot19_1
		slot8_1 = slot0_1.taskProxy:getTaskVO(slot1[slot5])

		setText(slot6:Find("Desc"), slot8_1:getConfig("desc"))

		slot10 = slot8_1:getProgress()
		slot11 = slot8_1:getConfig("target_num")
		slot13 = slot6:Find("ProgressBar")

		setText(slot6:Find("ProgressText"), slot10 .. "/" .. slot11)
		setSlider(slot13, 0, slot11, slot10)

		slot14 = slot8_1:getTaskStatus()
		slot15 = slot6:Find("GetBtn")
		slot16 = slot6:Find("GotBtn")
		slot17 = slot6:Find("GoBtn")

		setActive(slot17, slot14 == 0)
		setActive(slot15, slot14 == 1)
		setActive(slot16, slot14 == 2)
		onButton(slot0_1, slot17, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_GO, slot8_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot15, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot8_1)
		end, SFX_PANEL)

		slot18 = slot8_1:getConfig("award_display")[1]
		slot19_1 = {
			type = slot18[1],
			id = slot18[2],
			count = slot18[3]
		}
		slot20 = slot6:Find("Icon")

		updateDrop(slot20, slot19_1)
		onButton(slot0_1, slot20, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot19_1)
		end, SFX_PANEL)

		if slot0_1:isFinishedCurTaskList() then
			slot23 = slot0_1.configData.story_task[slot0_1:getStep()][1]

			print("story", tostring(slot23))

			if slot23 then
				pg.NewStoryMgr.GetInstance():Play(slot23, nil)
			end
		end
	end
end

slot0.updateProgress = function(slot0)
	local slot1, slot7, slot9
	slot1 = slot0:getStep()

	for slot5, slot6 in ipairs(slot0.progressTFList) do
		slot7 = slot6:Find("Get")
		slot9 = slot6:Find("Doing")

		setActive(slot6:Find("Got"), slot5 < slot1)
		setActive(slot7, slot1 < slot5)
		setActive(slot9, slot5 == slot1)
	end
end

slot0.updatePainting = function(slot0)
	local slot2, slot6
	slot1 = slot0:getCurIndex()
	slot2 = slot0.nameList[slot1]
	slot3 = slot0.paintingList[slot1]

	setImageSprite(slot0.paintingTF, LoadSprite("activitypainting/" .. slot3, slot3), true)
	setLocalPosition(slot0.paintingTF, slot0.paintingPosDict[slot2])

	if PLATFORM_CODE == PLATFORM_CH then
		slot6 = slot0.hxPosDict[slot2]

		if slot6 then
			setImageSprite(slot0.paintingHXTF, slot0.hxSpriteDict[slot2], true)
			setLocalPosition(slot0.paintingHXTF, slot6)
			setActive(slot0.paintingHXTF, true)
		else
			setActive(slot0.paintingHXTF, false)
		end
	else
		setActive(slot0.paintingHXTF, false)
	end
end

slot0.openTaskAni = function(slot0_1)
	local slot4, slot8, slot9, slot5_1, slot6_1
	slot4 = slot0_1.posTFList[table.indexof(slot0_1.activity.data1_list, slot0_1:getCurIndex(), 1)]
	slot5_1 = slot4:Find("Get")
	slot6_1 = slot4:Find("Got")

	setImageAlpha(slot5_1, 1)
	setImageAlpha(slot6_1, 0)
	setActive(slot5_1, true)
	setActive(slot6_1, true)
	setActive(slot6_1:Find("Icon"), false)

	slot8 = System.Action_float(function (slot0)
		setImageAlpha(slot5_1, 1 - slot0)
		setImageAlpha(slot6_1, slot0)
	end)
	slot9 = System.Action(function ()
		local slot1
		slot1 = slot0_1.configData.story_list[slot0_1:getCurIndex()]

		if slot1 then
			pg.NewStoryMgr.GetInstance():Play(slot1, function ()
				slot0_1:updateTaskPanel()
				setActive(slot0_1.posPanel, false)
				setActive(slot0_1.taskPanel, true)
			end, true, true)
		else
			slot0_1:updateTaskPanel()
			setActive(slot0_1.posPanel, false)
			setActive(slot0_1.taskPanel, true)
		end

		slot0_1.markClickPos = nil
	end)

	slot4:SetAsLastSibling()
	slot0_1:managedTween(LeanTween.value, nil, go(slot4), slot8, 0, 1, 0.5):setOnComplete(slot9)

	slot0_1.tweenTF = slot4
end

slot0.check = function(slot0)
	local slot2
	if not slot0:isGotFinalAward() then
		slot2 = slot0:getStep()

		if slot2 <= slot0.groupNum and slot0:getCurTaskIDList() and slot0:isFinishedCurTaskList() then
			print("清除位置")
			slot0:resetPos()
		end

		if slot2 == slot0.groupNum and not slot0:getCurTaskIDList() then
			print("领取最终奖励")
			slot0:getFinalAward()
		end
	end
end

slot0.isGotFinalAward = function(slot0)
	return slot0.activity.data2 > 0
end

slot0.getStep = function(slot0)
	return slot0.activity.data3
end

slot0.getCurIndex = function(slot0)
	return slot0.activity.data4
end

slot0.getCurTaskIDList = function(slot0)
	return slot0.configData.task_table[slot0:getCurIndex()]
end

slot0.isFinishedCurTaskList = function(slot0_1)
	return _.all(slot0_1:getCurTaskIDList(), function (slot0)
		return slot0_1.taskProxy:getTaskVO(slot0):getTaskStatus() == 2
	end)
end

slot0.getCurDayCount = function(slot0)
	return pg.TimeMgr.GetInstance():DiffDay(slot0.activity.data1, pg.TimeMgr.GetInstance():GetServerTime()) + 1
end

slot0.getMaxDayCount = function(slot0)
	return math.clamp(slot0:getCurDayCount(), 1, slot0.configData.total_num)
end

slot0.resetPos = function(slot0)
	slot0:emit(ActivityMediator.EVENT_OPERATION, {
		cmd = 2,
		activity_id = slot0.activity.id
	})
end

slot0.selectPos = function(slot0, slot1)
	slot0:emit(ActivityMediator.EVENT_OPERATION, {
		cmd = 1,
		activity_id = slot0.activity.id,
		arg1 = slot1
	})
end

slot0.getFinalAward = function(slot0)
	slot0:emit(ActivityMediator.EVENT_OPERATION, {
		cmd = 1,
		activity_id = slot0.activity.id
	})
end

slot0.updateLogText = function(slot0)
	local slot1, slot4, slot6, slot7, slot9, slot10, slot12, slot11_1
	slot1 = slot0.activity.data1
	slot4 = slot0.activity.data4
	slot6 = slot0.activity
	slot6 = slot6:getConfig("config_id")
	slot7 = pg.activity_event_turning[slot6].total_num
	slot9 = pg.TimeMgr.GetInstance()
	slot12 = pg.TimeMgr.GetInstance()
	slot9 = slot9:DiffDay(slot1, slot12:GetServerTime()) + 1
	slot10 = math.clamp(slot9, 1, slot7)
	slot11_1 = ""

	slot12 = function(slot0)
		slot11_1 = slot11_1 .. slot0 .. "\n"
	end

	slot12("开始时间戳：" .. tostring(slot1))
	slot12("是否领取最终奖励：" .. tostring(slot0.activity.data2))
	slot12("当前进度：" .. tostring(slot0.activity.data3))
	slot12("抽到的索引：" .. tostring(slot4))
	slot12("抽到的位置-索引列表：" .. table.concat(slot0.activity.data1_list, "-"))
	slot12("活动开始到现在的天数：" .. tostring(slot9))
	slot12("活动的最大抽取次数：" .. tostring(slot10))
	slot12("配置的总段数：" .. tostring(slot7))
	slot12("配置的GroupID列表：" .. table.concat(pg.activity_event_turning[slot6].groupid_list, "-"))

	if slot4 > 0 then
		slot12("当前的GroupID：" .. tostring(pg.activity_event_turning[slot6][slot4]))
		slot12("当前的任务列表：" .. table.concat(pg.activity_event_turning[slot6].task_table[slot4], "-"))
		slot12("当前的剧情ID：" .. tostring(pg.activity_event_turning[slot6].story_list[slot4]))
	end

	setText(slot0.logText, slot11_1)
	print(slot11_1)
end

return slot0
