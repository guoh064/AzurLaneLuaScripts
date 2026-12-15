local slot0_0
slot0_0 = class("TrainingCampScene", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "TrainingCampUI"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:initData()
	slot0:addListener()

	if TechnologyConst.isNormalActOn() then
		slot0:initNormalPanel()
	end

	if TechnologyConst.isTecActOn() then
		slot0:initTecPanel()
	end

	slot0:closeMsgBox()
end

slot0_0.findUI = function(slot0)
	slot0.adaptPanel = slot0._tf:Find("blur_panel/adapt")
	slot0.panelContainer = slot0._tf:Find("PanelContainer")
	slot0.normalPanel = slot0.panelContainer:Find("NormalPanel")
	slot0.tecPanel = slot0.panelContainer:Find("TecPanel")
	slot0.switchToNormalBtn = slot0._tf:Find("SwitchToNormal")
	slot0.switchToTecBtn = slot0._tf:Find("SwitchToTec")
	slot0.switchToNormalLight = GetOrAddComponent(slot0.switchToNormalBtn:Find("Light"), "Animator")
	slot0.switchToTecLight = GetOrAddComponent(slot0.switchToTecBtn:Find("Light"), "Animator")
	slot0.awardMsg = slot0._tf:Find("ChooseAwardPanel")
	slot0.helpBtn = slot0._tf:Find("HelpBtn")
	slot0.titleTf = slot0._tf:Find("blur_panel/adapt/top/title")

	GetComponent(findTF(slot0.titleTf, "img"), typeof(Image)):SetNativeSize()
end

slot0_0.initData = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.normalTaskactivity = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_GUIDE_TASKS)
	slot0.tecTaskActivity = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP)
	slot0.phaseId = nil
	slot0.cachePageID = nil
	slot0.activity = nil
end

slot0_0.addListener = function(slot0_1)
	local slot3
	slot3 = slot0_1.adaptPanel

	onButton(slot0_1, slot3:Find("top/back_button"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchToNormalBtn, function ()
		if not slot0_1.isOnSwitchAni and TechnologyConst.isNormalActOn() then
			slot0_1:switchPanel(slot0_1.normalTaskactivity, true)
			setActive(slot0_1.switchToNormalBtn, false)
			setActive(slot0_1.switchToTecBtn, true)
			slot0_1:resetSwitchBtnsLight()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchToTecBtn, function ()
		if not slot0_1.isOnSwitchAni and TechnologyConst.isTecActOn() then
			slot0_1:switchPanel(slot0_1.tecTaskActivity, true)
			setActive(slot0_1.switchToNormalBtn, true)
			setActive(slot0_1.switchToTecBtn, false)
			slot0_1:resetSwitchBtnsLight()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("newplayer_help_tip")
		})
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	slot0:updateSwitchBtns()
	slot0:updateSwitchBtnsTag()
	slot0:autoSelectPanel()
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.normalPanel))
	LeanTween.cancel(go(slot0.tecPanel))
end

slot0_0.updateSwitchBtns = function(slot0)
	local slot6
	slot1, slot2 = TechnologyConst.isNormalActOn()
	slot3, slot4 = TechnologyConst.isTecActOn()

	if not slot1 or not slot3 then
		setActive(slot0.switchToNormalBtn, false)
		setActive(slot0.switchToTecBtn, false)
	elseif slot1 and slot3 then
		setActive(slot0.switchToNormalBtn, true)
		setActive(slot0.switchToTecBtn, true)
	end

	slot6 = slot0.switchToTecBtn:Find("Tag")

	setActive(slot0.switchToNormalBtn:Find("Tag"), slot2)
	setActive(slot6, slot4)
end

slot0_0.updateSwitchBtnsTag = function(slot0)
	local slot6, slot7
	slot1, slot2 = TechnologyConst.isNormalActOn()
	slot3, slot4 = TechnologyConst.isTecActOn()
	slot6 = slot0.switchToTecBtn:Find("Tag")

	setActive(slot0.switchToNormalBtn:Find("Tag"), slot2)
	setActive(slot6, slot4)

	slot7 = PlayerPrefs.GetInt("TrainCamp_Tec_Catchup_First_Tag", 0)
	slot0.switchToNormalLight.enabled = slot7 == 0
	slot0.switchToTecLight.enabled = slot7 == 0

	if slot7 == 0 then
		PlayerPrefs.SetInt("TrainCamp_Tec_Catchup_First_Tag", 1)
	end
end

slot0_0.resetSwitchBtnsLight = function(slot0)
	slot0.switchToNormalLight.enabled = false
	slot0.switchToTecLight.enabled = false
end

slot0_0.autoSelectPanel = function(slot0)
	slot1, slot2 = TechnologyConst.isNormalActOn()
	slot3, slot4 = TechnologyConst.isTecActOn()

	if slot1 and slot3 then
		slot0:switchPanel(slot0.normalTaskactivity)
		setActive(slot0.switchToNormalBtn, false)
		setActive(slot0.switchToTecBtn, true)
	elseif slot1 then
		slot0:switchPanel(slot0.normalTaskactivity)
	elseif slot3 then
		slot0:switchPanel(slot0.tecTaskActivity)
	end
end

slot0_0.initNormalPanel = function(slot0_1)
	local slot1, slot4, slot6, slot5_1
	slot1 = slot0_1.normalPanel:Find("ToggleList")
	slot0_1.normalToggles = {
		slot1:Find("Phase1"),
		slot1:Find("Phase2"),
		slot1:Find("Phase3")
	}
	slot4 = slot0_1.normalPanel
	slot5_1 = slot4
	slot6 = "ScrollRect/TaskTpl"
	slot0_1.normalTaskUIItemList = UIItemList.New(slot0_1.normalPanel:Find("ScrollRect/Content"), slot4.Find(slot5_1, slot6))
	slot0_1.normalProgressPanel = slot0_1.normalPanel:Find("ProgressPanel")

	for slot5_1, slot6 in pairs(slot0_1.normalToggles) do
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				if slot0_1.phaseId < slot5_1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("newplayer_notice_7"))
					triggerToggle(slot0_1.normalToggles[slot0_1.cachePageID], true)
				else
					slot0_1:updateNormalPanel(slot5_1)
				end
			end
		end, SFX_PANEL)
	end
end

slot0_0.updateNormalPanel = function(slot0, slot1)
	slot0.cachePageID = slot1
	slot3 = slot0.normalTaskactivity:getConfig("config_data")[3]
	slot4 = slot3[slot1][1]

	slot0:sortTaskIDList(slot4)
	slot0:updateTaskUIItemList(slot0.normalTaskUIItemList, slot4)
	slot0:updateNormalProgressPanel(slot1, slot3[slot1][2], slot4)
end

slot0_0.updateNormalProgressPanel = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot4_1, slot11_1
	slot4_1 = slot0_1:getTask(slot2)

	if slot1 == slot0_1.phaseId and slot0_1:isMissTask(slot3) then
		slot0_1:emit(TrainingCampMediator.ON_TRIGGER, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end

	if slot4_1 and slot4_1:isClientTrigger() and not slot4_1:isFinish() then
		slot0_1:emit(TrainingCampMediator.ON_UPDATE, slot4_1)
	end

	slot5 = slot0_1.normalProgressPanel:Find("Get")
	slot6 = slot0_1.normalProgressPanel:Find("Lock")
	slot7 = slot0_1.normalProgressPanel:Find("Go")
	slot8 = slot0_1.normalProgressPanel:Find("Pass")

	setActive(slot5, slot4_1 and slot4_1:isFinish() and not slot4_1:isReceive())
	setActive(slot6, not slot4_1)

	slot11_1 = slot4_1 and not slot4_1:isFinish()

	setActive(slot7, slot11_1)
	setActive(slot8, slot4_1 and slot4_1:isReceive())

	slot9 = slot0_1.normalProgressPanel:Find("Slider/LabelText")
	slot10 = slot0_1.normalProgressPanel:Find("Slider/ProgressText")

	if not slot4_1 then
		slot4_1 = Task.New({
			id = slot2
		})

		if slot0_1:isFinishedAll(slot3) then
			slot0_1:emit(TrainingCampMediator.ON_TRIGGER, {
				cmd = 2,
				activity_id = slot0_1.activity.id
			})
		end

		setText(slot9, i18n("newplayer_notice_" .. slot1))

		slot11_1 = 0

		_.each(slot3, function (slot0)
			if slot0_1.taskProxy:getFinishTaskById(slot0) ~= nil then
				slot11_1 = slot11_1 + 1
			end
		end)
		setText(slot10, slot11_1 .. "/" .. #slot3)
	else
		setText(slot9, slot4_1:getConfig("desc"))
		setText(slot10, math.min(slot4_1.progress, slot4_1:getConfig("target_num")) .. "/" .. slot4_1:getConfig("target_num"))
	end

	slot11 = slot0_1.normalProgressPanel
	slot11 = slot11:Find("Slider")
	slot11:GetComponent(typeof(Slider)).value = slot4_1.progress / slot4_1:getConfig("target_num")
	slot11 = slot0_1.normalProgressPanel
	slot11 = slot11:Find("Icon")
	slot11:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/trainingcampui_atlas", "panel_phase_award_" .. slot1)
	slot12 = slot0_1.normalProgressPanel

	setText(slot12:Find("TipText"), i18n("newplayer_notice_" .. 3 + slot1))
	onButton(slot0_1, slot5, function ()
		local slot0
		if slot4_1:isSelectable() then
			slot0 = slot0_1

			slot0:openMsgbox(function (slot0)
				slot0_1:emit(TrainingCampMediator.ON_SELECTABLE_GET, slot4_1, slot0)
			end)
		else
			slot0_1:emit(TrainingCampMediator.ON_GET, slot4_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot7, function ()
		slot0_1:emit(TrainingCampMediator.ON_GO, slot4_1)
	end, SFX_PANEL)
end

slot0_0.initTecPanel = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1.tecTaskActivity:getConfig("config_data")[3]
	slot0_1.allTechPhase = #slot0_1.tecTaskActivity:getConfig("config_data")[3] + 1
	slot3 = slot0_1.tecPanel:Find("ToggleList")

	UIItemList.StaticAlign(slot3, slot3:Find("Phase1"), slot0_1.allTechPhase, function (slot0, slot1_2, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			slot2_2.name = "Phase" .. slot1_2

			setText(slot2_2:Find("TextImg"), i18n("tec_catchup_" .. slot1_2))
			onToggle(slot0_1, slot2_2, function (slot0)
				setTextColor(slot2_2:Find("TextImg"), slot0 and Color.white or Color.NewHex("525252"))

				if slot0 then
					slot0_1:updateTecPanel(slot1_2)
				end
			end, SFX_PANEL)
			onButton(slot0_1, slot2_2:Find("Disable"), function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("tec_notice_not_open_tip"))
			end, SFX_PANEL)
			onButton(slot0_1, slot2_2:Find("Unlock"), function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = string.format("are you unlock phase %d ?", slot1_2),
					onYes = function ()
						if slot1_2 == 1 then
							warning("cmd 3")
							slot0_1:emit(TrainingCampMediator.ON_TRIGGER, {
								cmd = 3,
								activity_id = slot0_1.tecTaskActivity.id
							})
						else
							slot0_1:emit(TrainingCampMediator.ON_TRIGGER, {
								cmd = 1,
								activity_id = slot0_1.tecTaskActivity.id,
								arg1 = slot1_2 == 0 and 1 or slot1_2
							})
						end
					end
				})
			end, SFX_PANEL)
		end
	end)

	slot0_1.tecTaskUIItemList = UIItemList.New(slot0_1.tecPanel:Find("ScrollRect/Content"), slot0_1.tecPanel:Find("ScrollRect/TaskTpl"))
	slot0_1.tecProgressPanel = slot0_1.tecPanel:Find("ProgressPanel")
end

slot0_0.updateTecPanel = function(slot0, slot1)
	slot0.cachePageID = slot1
	slot3 = slot0.tecTaskActivity:getConfig("config_data")[3]
	slot4 = slot3[math.max(1, slot1)][1]

	slot0:sortTaskIDList(slot4)
	slot0:updateTaskUIItemList(slot0.tecTaskUIItemList, slot4)
	slot0:updateTecProgressPanel(slot3[math.max(1, slot1)][2], slot1, slot4)
end

slot0_0.updateTecProgressPanel = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot15, slot4_1, slot11_1, slot13_1
	if slot0_1:isFinishedAll(slot3) then
		slot0_1:emit(TrainingCampMediator.ON_TRIGGER, {
			cmd = 2,
			activity_id = slot0_1.activity.id
		})
	end

	slot4_1 = nil
	slot4_1 = (slot0_1.phaseId ~= slot2 or slot0_1.taskProxy:getTaskVO(slot1)) and slot0_1:getTask(slot1)

	if slot4_1 and slot4_1:isClientTrigger() and not slot4_1:isFinish() then
		slot0_1:emit(TrainingCampMediator.ON_UPDATE, slot4_1)
	end

	slot5 = slot0_1.tecProgressPanel:Find("Get")
	slot6 = slot0_1.tecProgressPanel:Find("Lock")
	slot7 = slot0_1.tecProgressPanel:Find("Go")
	slot8 = slot0_1.tecProgressPanel:Find("Pass")

	setActive(slot5, slot4_1 and slot4_1:isFinish() and not slot4_1:isReceive())
	setActive(slot6, not slot4_1)

	slot11_1 = slot4_1 and not slot4_1:isFinish()

	setActive(slot7, slot11_1)
	setActive(slot8, slot4_1 and slot4_1:isReceive())

	slot9 = slot0_1.tecProgressPanel:Find("Slider/LabelText")
	slot10 = slot0_1.tecProgressPanel:Find("Slider/ProgressText")

	if not slot4_1 then
		slot11_1 = 0

		_.each(slot3, function (slot0)
			local slot1
			slot1 = slot0_1.taskProxy:getTaskVO(slot0)

			if slot1 and slot1:isReceive() then
				slot11_1 = slot11_1 + 1
			end
		end)

		slot4_1 = Task.New({
			id = slot1
		})

		setText(slot9, i18n("tec_notice", i18n("tec_catchup_" .. slot2)))
	else
		setText(slot9, slot4_1:getConfig("desc"))
	end

	setText(slot10, math.min(slot4_1.progress, slot4_1:getConfig("target_num")) .. "/" .. slot4_1:getConfig("target_num"))

	slot12 = slot0_1.tecProgressPanel

	setSlider(slot12:Find("Slider"), 0, slot4_1:getConfig("target_num"), slot4_1.progress)

	slot11 = slot0_1.tecProgressPanel
	slot11 = slot11:Find("Icon/Item")
	slot12 = slot4_1:getConfig("award_display")[1]
	slot13_1 = {
		type = slot12[1],
		id = slot12[2],
		count = slot12[3]
	}

	updateDrop(slot11, slot13_1)
	onButton(slot0_1, slot11, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot13_1)
	end, SFX_PANEL)

	slot15 = slot0_1.tecProgressPanel

	setActive(slot15:Find("TipText"), false)
	onButton(slot0_1, slot5, function ()
		local slot0
		if slot4_1:isSelectable() then
			slot0 = slot0_1

			slot0:openMsgbox(function (slot0)
				slot0_1:emit(TrainingCampMediator.ON_SELECTABLE_GET, slot4_1, slot0)
			end)
		else
			slot0_1:emit(TrainingCampMediator.ON_GET, slot4_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot7, function ()
		slot0_1:emit(TrainingCampMediator.ON_GO, slot4_1)
	end, SFX_PANEL)
end

slot0_0.updateToggleDisable = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		setActive(slot6:Find("Disable"), slot0.phaseId < slot5)
	end
end

slot0_0.updateTechToggleState = function(slot0_1)
	local slot1, slot4, slot2_1
	slot1 = slot0_1.techFinishTaskId
	slot1 = slot1 and slot0_1.taskProxy:getTaskVO(slot0_1.techFinishTaskId)

	if slot0_1.phaseId ~= "ready" then
		slot2_1 = TechnologyConst.isTecActOn()

		if slot2_1 and slot1 then
			slot2_1 = slot1:isReceive()

			if slot1:isReceive() then
				slot2_1 = false
			end
		end
	else
		slot2_1 = true
	end

	slot4 = slot0_1.tecPanel

	eachChild(slot4:Find("ToggleList"), function (slot0, slot1)
		local slot2, slot3, slot6
		slot2 = not slot0_1.finishPhaseDic[slot1] and slot0_1.phaseId ~= slot1
		slot3 = slot2_1
		slot3 = slot3 and (slot1 ~= 1 or slot0_1.finishPhaseDic[0] or slot0_1.phaseId == 0)
		slot6 = slot0

		setActive(slot0.Find(slot6, "Unlock"), slot2 and slot3)

		slot6 = slot0

		setActive(slot0.Find(slot6, "Disable"), slot2 and not slot3)
	end)
end

slot0_0.updateTaskUIItemList = function(slot0_1, slot1, slot2_1)
	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTask(slot2_1[slot1 + 1], slot2)
		end
	end)
	slot1:align(#slot2_1)
end

slot0_0.updateTask = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot8, slot6_1, slot9_1
	slot3 = slot2:Find("Get")
	slot4 = slot2:Find("Got")
	slot5 = slot2:Find("Go")
	slot6_1 = slot0_1:getTask(slot1)
	slot9_1 = slot6_1 and slot6_1:isFinish() and not slot6_1:isReceive()

	setActive(slot3, slot9_1)

	slot9_1 = slot6_1 and slot6_1:isReceive()

	setActive(slot4, slot9_1)
	setActive(slot5, not slot6_1 or slot6_1 and not slot6_1:isFinish())

	if slot6_1 and slot6_1:isClientTrigger() and not slot6_1:isFinish() then
		slot0_1:emit(TrainingCampMediator.ON_UPDATE, slot6_1)
	end

	setText(slot2:Find("TitleText"), slot6_1:getConfig("desc"))

	slot7 = slot6_1:getConfig("award_display")[1]
	slot8 = slot2:Find("Item")
	slot9_1 = {
		type = slot7[1],
		id = slot7[2],
		count = slot7[3]
	}

	updateDrop(slot8, slot9_1)
	onButton(slot0_1, slot8, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot9_1)
	end, SFX_PANEL)
	setText(slot2:Find("ProgressText"), math.min(slot6_1.progress, slot6_1:getConfig("target_num")) .. "/" .. slot6_1:getConfig("target_num"))
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(TrainingCampMediator.ON_GET, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot5, function ()
		slot0_1:emit(TrainingCampMediator.ON_GO, slot6_1)
	end, SFX_PANEL)
end

slot0_0.getTask = function(slot0, slot1)
	local slot2
	slot2 = slot0.taskProxy:getTaskVO(slot1)

	if not slot2 then
		slot2 = Task.New({
			id = slot1
		})
		slot2.progress = slot2:getConfig("target_num")
		slot2.submitTime = 1
	end

	return slot2
end

slot0_0.getTaskState = function(slot0, slot1)
	if slot1:isReceive() then
		return 0
	elseif slot1:isFinish() then
		return 2
	elseif not slot1:isFinish() then
		return 1
	end

	return -1
end

slot0_0.sortTaskIDList = function(slot0_1, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0_1.taskProxy:getTaskVO(slot0)
		slot2 = slot2 or Task.New({
			id = slot0
		})
		slot3 = slot0_1.taskProxy:getTaskVO(slot1)
		slot3 = slot3 or Task.New({
			id = slot1
		})
		slot4 = slot0_1:getTaskState(slot2)
		slot5 = slot0_1:getTaskState(slot3)

		if slot4 == slot5 then
			return slot2.id < slot3.id
		else
			return slot5 < slot4
		end
	end)

	return slot1
end

slot0_0.isFinishedAll = function(slot0_1, slot1)
	return _.all(slot1, function (slot0)
		local slot1
		slot1 = slot0_1.taskProxy:getTaskVO(slot0)

		return slot1 and slot1:isReceive() or false
	end)
end

slot0_0.isMissTask = function(slot0_1, slot1)
	return _.any(slot1, function (slot0)
		return slot0_1.taskProxy:getTaskVO(slot0) == nil
	end)
end

slot0_0.setPhrase = function(slot0_1)
	local slot1, slot3, slot4, slot2_1
	if slot0_1.lockFirst == true then
		slot0_1.phaseId = 1

		return
	end

	slot1 = 1
	slot2_1 = slot0_1.activity
	slot2_1 = slot2_1:getConfig("config_data")[3]
	slot3 = #slot2_1

	slot4 = function(slot0)
		if slot0 > 1 then
			return slot0_1.taskProxy:getFinishTaskById(slot2_1[slot0 - 1][2]) ~= nil
		end
	end

	for slot8 = slot3, 1, -1 do
		if _.all(slot2_1[slot8][1], function (slot0)
			return slot0_1.taskProxy:getTaskVO(slot0) ~= nil
		end) or slot4(slot8) then
			slot1 = slot8

			break
		end
	end

	slot0_1.phaseId = slot1
end

slot0_0.setTechPhrase = function(slot0)
	if slot0.activity.data1 == 0 then
		slot0.phaseId = "ready"
	else
		slot0.phaseId = slot0.activity.data1

		if slot0.phaseId == 1 and slot0.activity.data2 < 1 then
			slot0.phaseId = 0
		end
	end

	slot0.techFinishTaskId = slot0.phaseId ~= "ready" and slot0.activity:getConfig("config_data")[3][math.max(1, slot0.phaseId)][2] or nil
	slot0.finishPhaseDic = {}

	for slot4, slot5 in ipairs(slot0.activity.data1_list) do
		slot0.finishPhaseDic[slot5] = true
	end

	slot0.finishPhaseDic[0] = slot0.finishPhaseDic[1]
	slot0.finishPhaseDic[1] = slot0.activity.data2 == 1 and slot0.activity.data1 ~= 1

	slot0:updateTechToggleState()
end

slot0_0.switchPanel = function(slot0, slot1, slot2)
	slot0.activity = slot1

	if slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_GUIDE_TASKS then
		slot0:setPhrase()

		if slot2 then
			slot0:aniOnSwitch(slot0.normalPanel, slot0.tecPanel)
		else
			setActive(slot0.normalPanel, true)
			setActive(slot0.tecPanel, false)
		end

		slot0:updateToggleDisable(slot0.normalToggles)
		triggerToggle(slot0.normalToggles[slot0.phaseId], true)
	elseif slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP then
		slot0:setTechPhrase()

		slot3 = slot0.phaseId == "ready"
		slot0.tecPanel:Find("ToggleList"):GetComponent(typeof(ToggleGroup)).allowSwitchOff = slot3

		setActive(slot0.tecPanel:Find("ScrollRect"), not slot3)
		setActive(slot0.tecPanel:Find("ProgressPanel"), not slot3)

		if slot2 then
			slot0:aniOnSwitch(slot0.tecPanel, slot0.normalPanel)
		else
			setActive(slot0.normalPanel, false)
			setActive(slot0.tecPanel, true)
		end

		if slot0.phaseId == "ready" then
			slot5 = slot0.tecPanel

			eachChild(slot5:Find("ToggleList"), function (slot0)
				triggerToggle(slot0, false)
			end)
		else
			triggerToggle(slot0.tecPanel:Find("ToggleList"):GetChild(slot0.phaseId), true)
		end
	end
end

slot0_0.switchPageByMediator = function(slot0)
	if slot0.activity:getConfig("type") == ActivityConst.ACTIVITY_TYPE_GUIDE_TASKS then
		slot0:switchPanel(slot0.normalTaskactivity)
	elseif slot0.activity:getConfig("type") == ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP then
		slot0:switchPanel(slot0.tecTaskActivity)
	end
end

slot0_0.aniOnSwitch = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1.isOnSwitchAni = true

	slot1:SetAsLastSibling()
	setActive(slot1, true)

	slot3 = GetOrAddComponent(slot1, "DftAniEvent")

	slot3:SetEndEvent(function ()
		slot0_1.isOnSwitchAni = false

		setActive(slot2_1, false)
	end)
end

slot0_0.openMsgbox = function(slot0_1, slot1_1)
	local slot3, slot6, slot2_1
	setActive(slot0_1.switchToNormalBtn, false)
	setActive(slot0_1.switchToTecBtn, false)
	setActive(slot0_1.awardMsg, true)
	setActive(slot0_1.normalPanel, false)

	slot2_1 = nil
	slot3 = slot0_1.awardMsg:Find("photos")

	for slot7_1 = 1, slot3.childCount do
		onToggle(slot0_1, slot3:GetChild(slot7_1 - 1), function (slot0)
			if slot0 then
				slot2_1 = slot7_1
			end
		end, SFX_PANEL)
	end

	slot6 = slot0_1.awardMsg

	onButton(slot0_1, slot6:Find("confirm_btn"), function ()
		if slot2_1 then
			if slot1_1 then
				slot1_1(slot2_1)
			end

			slot0_1:closeMsgBox()
		end
	end, SFX_PANEL)
end

slot0_0.closeMsgBox = function(slot0)
	setActive(slot0.awardMsg, false)
	setActive(slot0.normalPanel, true)
	slot0:updateSwitchBtns()
end

slot0_0.tryShowTecFixTip = function(slot0, slot1)
	if slot0.tecTaskActivity and slot1 == slot0.tecTaskActivity.id then
		slot0.tecTaskActivity = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP)
	end
end

return slot0_0
