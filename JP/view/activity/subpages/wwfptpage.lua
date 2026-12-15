local slot0_0, slot1_0
slot0_0 = class("WWFPtPage", import(".TemplatePage.PtTemplatePage"))
slot1_0 = 6000

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot0.collectBtn = slot0.bg:Find("collect_btn")
	slot0.taskRedDot = slot0.collectBtn:Find("red_dot")
	slot0.resNumTF = slot0.collectBtn:Find("res_num")
	slot0.title = slot0.bg:Find("title")
	slot0.tags = slot0.bg:Find("tags")
	slot0.convertBtn = slot0.bg:Find("convert_btn")
	slot0.switchBtn = slot0.bg:Find("switch_btn")
	slot1 = slot0.switchBtn
	slot0.switchRedDot = slot1:Find("red_dot")
	slot0.paintings = {
		slot0.bg:Find("paintings/ninghai"),
		slot0.bg:Find("paintings/pinghai")
	}
	slot0.anim = slot0.bg:Find("anim")
	slot0.ninghaiTF = slot0.bg:Find("anim/panda_anim/ninghai")
	slot0.pinghaiTF = slot0.bg:Find("anim/panda_anim/pinghai")
	slot0.heartImages = slot0.bg:Find("hearts")
	slot0.step2 = slot0.bg:Find("step2")
	slot0.taskWindow = slot0._tf:Find("TaskWindow")
	slot0.closeBtn = slot0.taskWindow:Find("panel/close_btn")
	slot0.maskBtn = slot0.taskWindow:Find("mask")
	slot0.item = slot0.taskWindow:Find("panel/scrollview/item")
	slot0.items = slot0.taskWindow:Find("panel/scrollview/items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.typeImages = slot0.taskWindow:Find("panel/tags")
	slot0.barImages = slot0.taskWindow:Find("panel/bars")
	slot0.guide = slot0._tf:Find("Guide")
	slot0.guideTarget = slot0.guide:Find("target")
	slot0.guideContent = slot0.guide:Find("dialogBox/content")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.titleTxts = {
		i18n("wwf_bamboo_tip1"),
		i18n("wwf_bamboo_tip2")
	}
	slot0.resID = slot0.activity:getConfig("config_client").convertRes
	slot0.subActivities = slot0.activity:getConfig("config_client").ptActID
	slot0.taskList = slot0.activity:getConfig("config_data")

	slot0:initPtData()
	slot0:initTaskData()
	slot0:initLocalData()
end

slot0_0.initPtData = function(slot0)
	local slot6
	slot0.subPtDate = {}

	for slot4, slot5 in ipairs(slot0.subActivities) do
		slot6 = getProxy(ActivityProxy):getActivityById(slot5)

		if slot0.subPtDate[slot5] then
			slot0.subPtDate[slot5]:Update(slot6)
		else
			slot0.subPtDate[slot5] = ActivityPtData.New(slot6)
		end
	end

	slot0.resNum = getProxy(PlayerProxy):getRawData():getResource(slot0.resID)
end

slot0_0.setPtActIndex = function(slot0)
	local slot1
	slot0.curActIndex = slot0.lastSelectIndex
	slot0.curSubActID = slot0.subActivities[slot0.curActIndex]
	slot1 = slot0.curActIndex == 1 and 2 or 1
	slot3 = slot0.subPtDate[slot0.subActivities[slot1]]:CanGetAward()

	if not slot0.subPtDate[slot0.curSubActID]:CanGetMorePt() or slot3 then
		slot0.curActIndex = slot1
		slot0.curSubActID = slot0.subActivities[slot0.curActIndex]

		PlayerPrefs.SetInt("wwf_select_index_" .. slot0.playerId, slot0.lastSelectIndex)
		PlayerPrefs.Save()
	end
end

slot0_0.setStep2Progress = function(slot0)
	setImageSprite(slot0.step2, slot0.heartImages:Find(tostring(slot0.curActIndex)):GetComponent(typeof(Image)).sprite)

	slot0.step2:GetComponent(typeof(Image)).fillAmount = slot0.subPtDate[slot0.curSubActID].count / slot1_0
end

slot0_0.initTaskData = function(slot0)
	local slot6
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.curTask = {}
	slot0.todoTaskNum = 0

	for slot4, slot5 in ipairs(slot0.taskList) do
		slot6 = slot0.taskProxy:getTaskById(slot5)
		slot6 = slot6 or slot0.taskProxy:getFinishTaskById(slot5)

		if slot6 then
			table.insert(slot0.curTask, slot6.id)

			if slot6:getTaskStatus() == 0 then
				slot0.todoTaskNum = slot0.todoTaskNum + 1
			end
		end
	end
end

slot0_0.initLocalData = function(slot0)
	local slot1
	slot0.playerId = getProxy(PlayerProxy):getData().id
	slot0.isFirst = PlayerPrefs.GetInt("wwf_first_" .. slot0.playerId)

	if PlayerPrefs.GetInt("wwf_select_index_" .. slot0.playerId) == 0 then
		slot0.lastSelectIndex = 1
	else
		slot0.lastSelectIndex = PlayerPrefs.GetInt("wwf_select_index_" .. slot0.playerId)
	end

	slot0.showTaskRedDot = false
	slot1 = PlayerPrefs.GetInt("wwf_todo_task_num_" .. slot0.playerId)

	if (slot1 == 0 and not slot0.todoTaskNum == 0 or slot1 < slot0.todoTaskNum) and not slot0:isFinishAllAct() then
		slot0.showTaskRedDot = true
	end

	slot0.hasClickTask = false

	PlayerPrefs.SetInt("wwf_todo_task_num_" .. slot0.playerId, slot0.todoTaskNum)
	PlayerPrefs.Save()
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3, slot1_1, slot2_1
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
			type = slot0_1.subPtDate[slot0_1.curSubActID].type,
			dropList = slot0_1.subPtDate[slot0_1.curSubActID].dropList,
			targets = slot0_1.subPtDate[slot0_1.curSubActID].targets,
			level = slot0_1.subPtDate[slot0_1.curSubActID].level,
			count = slot0_1.subPtDate[slot0_1.curSubActID].count,
			resDrop = Drop.New(slot0_1.subPtDate[slot0_1.curSubActID]:GetRes())
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3, slot4_2
		slot0 = {}
		slot1 = slot0_1.subPtDate[slot0_1.curSubActID]:GetAward()
		slot3 = getProxy(PlayerProxy):getData()

		if slot1.type == DROP_TYPE_RESOURCE and slot1.id == PlayerConst.ResGold and slot3:GoldMax(slot1.count) then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("gold_max_tip_title") .. i18n("award_max_warning"),
					onYes = slot0
				})
			end)
		end

		slot4_2 = function()
			if not slot0_1.subPtDate[slot0_1.curSubActID]:CanGetNextAward() then
				triggerButton(slot0_1.switchBtn)
			end
		end

		seriesAsync(slot0, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1.subPtDate[slot0_1.curSubActID]:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.subPtDate[slot0_1.curSubActID]:GetId(),
				arg1 = slot1,
				callback = slot4_2
			})
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("wwf_bamboo_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.convertBtn, function ()
		if slot0_1.resNum <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("wwf_bamboo_tip3"))
			slot0_1:openTask()
		else
			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 5,
				activity_id = slot0_1.curSubActID,
				arg1 = slot0_1.resID
			})
			slot0_1:playSpineAni()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		if slot0_1.isSwitching then
			return
		end

		slot0_1.curActIndex = slot0_1.curActIndex == 1 and 2 or 1
		slot0_1.lastSelectIndex = slot0_1.curActIndex

		PlayerPrefs.SetInt("wwf_select_index_" .. slot0_1.playerId, slot0_1.lastSelectIndex)
		PlayerPrefs.Save()

		slot0_1.curSubActID = slot0_1.subActivities[slot0_1.curActIndex]

		slot0_1:OnUpdatePtAct()
		slot0_1:playPaintingAni()
		slot0_1:setStep2Progress()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.collectBtn, function ()
		slot0_1:openTask()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeTask()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maskBtn, function ()
		slot0_1:closeTask()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.guideTarget, function ()
		setActive(slot0_1.guide, false)
		slot0_1:openTask()
		PlayerPrefs.SetInt("wwf_first_" .. slot0_1.playerId, 1)
		PlayerPrefs.Save()

		if #slot0_1.finishItemList > 0 then
			slot0_1:autoFinishTask()
		end
	end, SFX_PANEL)

	slot1_1 = "ninghai_7"
	slot2_1 = "pinghai_7"

	if not slot0_1.model1 then
		slot3 = pg.UIMgr.GetInstance()

		slot3:LoadingOn()

		slot3 = PoolMgr.GetInstance()

		slot3:GetSpineChar(slot1_1, true, function (slot0)
			pg.UIMgr.GetInstance():LoadingOff()

			slot0_1.prefab1 = slot1_1
			slot0_1.model1 = slot0
			tf(slot0).localScale = Vector3(1, 1, 1)

			setParent(slot0, slot0_1.ninghaiTF)
			setActive(slot0, false)
		end)
	end

	if not slot0_1.model2 then
		slot3 = pg.UIMgr.GetInstance()

		slot3:LoadingOn()

		slot3 = PoolMgr.GetInstance()

		slot3:GetSpineChar(slot2_1, true, function (slot0)
			pg.UIMgr.GetInstance():LoadingOff()

			slot0_1.prefab2 = slot2_1
			slot0_1.model2 = slot0
			tf(slot0).localScale = Vector3(1, 1, 1)

			setParent(slot0, slot0_1.pinghaiTF)
			setActive(slot0, false)
		end)
	end

	slot0_1:setPtActIndex()
	slot0_1:setStep2Progress()
	slot0_1:initTaskWindow()

	if slot0_1.isFirst == 0 then
		setActive(slot0_1.guide, true)
		setText(slot0_1.guideContent, i18n("wwf_guide_tip"))
	elseif #slot0_1.finishItemList > 0 then
		slot0_1:openTask()
		slot0_1:autoFinishTask()
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(slot0.subActivities) do
		slot6 = getProxy(ActivityProxy):getActivityById(slot5)

		if slot0.subPtDate[slot5] then
			slot0.subPtDate[slot5]:Update(slot6)
		else
			slot0.subPtDate[slot5] = ActivityPtData.New(slot6)
		end
	end

	slot0.resNum = getProxy(PlayerProxy):getRawData():getResource(slot0.resID)

	setText(slot0.resNumTF, slot0.resNum)
	slot0:OnUpdatePtAct()

	GetOrAddComponent(slot0.paintings[slot0.curActIndex], typeof(CanvasGroup)).alpha = 1
	GetOrAddComponent(slot0.paintings[slot0.curActIndex == 1 and 2 or 1], typeof(CanvasGroup)).alpha = 0
end

slot0_0.OnUpdatePtAct = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot1_1
	setText(slot0_1.title, slot0_1.titleTxts[slot0_1.curActIndex])
	eachChild(slot0_1.tags, function (slot0)
		setActive(slot0, tonumber(slot0.name) == slot0_1.curActIndex)
	end)

	slot1_1, slot2, slot3 = slot0_1.subPtDate[slot0_1.curSubActID]:GetLevelProgress()
	slot4, slot5, slot6 = slot0_1.subPtDate[slot0_1.curSubActID]:GetResProgress()

	eachChild(slot0_1.step, function (slot0)
		setActive(slot0, tonumber(slot0.name) < slot1_1 and true or false)
	end)
	setText(slot0_1.progress, (slot6 >= 1 and setColorStr(slot4, "#94D979") or slot4) .. "/" .. slot5)
	updateDrop(slot0_1.awardTF, slot0_1.subPtDate[slot0_1.curSubActID]:GetAward())

	slot8 = slot0_1.subPtDate[slot0_1.curSubActID]:CanGetAward()
	slot9 = slot0_1.subPtDate[slot0_1.curSubActID]:CanGetNextAward()
	slot10 = slot0_1.subPtDate[slot0_1.curSubActID]:CanGetMorePt()

	setActive(slot0_1.convertBtn, not slot8)
	setActive(slot0_1.getBtn, slot8)
	setActive(slot0_1.gotBtn, not slot9)
	setActive(slot0_1.step:Find("10"), not slot9)
	setActive(slot0_1.switchRedDot, not slot9 and not slot0_1:isFinishAllAct())
	setActive(slot0_1.taskRedDot, slot0_1.showTaskRedDot and not slot0_1.hasClickTask)
end

slot0_0.playPaintingAni = function(slot0_1)
	local slot4, slot3_1, slot5_1, slot6_1
	slot0_1.isSwitching = true
	slot3_1 = slot0_1.paintings[slot0_1.curActIndex]
	slot4 = slot0_1.paintings[slot0_1.curActIndex == 1 and 2 or 1]
	slot5_1 = GetOrAddComponent(slot3_1, typeof(CanvasGroup))
	slot6_1 = GetOrAddComponent(slot4, typeof(CanvasGroup))

	LeanTween.value(go(slot4), 1, 0, 0.4):setOnUpdate(System.Action_float(function (slot0)
		slot6_1.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		LeanTween.value(go(slot3_1), 0, 1, 0.4):setOnUpdate(System.Action_float(function (slot0)
			slot5_1.alpha = slot0
		end)):setOnComplete(System.Action(function ()
			slot0_1.isSwitching = false
		end))
	end))
end

slot0_0.playSpineAni = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	setActive(slot0_1.anim, true)

	slot1_1 = 0.4
	slot2_1 = slot0_1.anim:Find("panda_anim")
	slot3_1 = slot0_1.anim:Find("heart_anim")
	slot4_1 = GetOrAddComponent(slot2_1, typeof(CanvasGroup))

	setActive(slot2_1, true)

	slot4_1.alpha = 1

	LeanTween.value(go(slot2_1), 0, 1, slot1_1):setOnUpdate(System.Action_float(function (slot0)
		slot4_1.alpha = slot0
	end))

	slot5_1 = function()
		LeanTween.value(go(slot2_1), 1, 0, slot1_1):setOnUpdate(System.Action_float(function (slot0)
			slot4_1.alpha = slot0
		end))
		LeanTween.scale(slot2_1, Vector3(1, 0, 1), slot1_1):setFrom(Vector3(1, 1, 1)):setOnComplete(System.Action(function ()
			setActive(slot2_1, false)
		end))
		setActive(slot3_1, true)
		LeanTween.delayedCall(2, System.Action(function ()
			setActive(slot3_1, false)
			LeanTween.value(go(slot0_1.step2), slot0_1.step2:GetComponent(typeof(Image)).fillAmount, slot0_1.subPtDate[slot0_1.curSubActID].count / slot1_0, 1):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.step2:GetComponent(typeof(Image)).fillAmount = slot0
			end)):setOnComplete(System.Action(function ()
				setActive(slot0_1.anim, false)

				slot0_1.heartAni = false
			end))
		end))
	end

	slot6_1 = slot0_1.curActIndex == 1 and slot0_1.model1 or slot0_1.model2

	LeanTween.scale(slot2_1, Vector3(1, 1, 1), slot1_1):setFrom(Vector3(1, 0, 1)):setOnComplete(System.Action(function ()
		setActive(slot6_1, true)
		slot6_1:GetComponent("SpineAnimUI"):SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				slot6_1:GetComponent("SpineAnimUI"):SetActionCallBack(nil)
				setActive(slot6_1, false)
				slot5_1()
			end
		end)
		slot6_1:GetComponent("SpineAnimUI"):SetAction("event", 0)
	end))

	slot0_1.heartAni = false

	onButton(slot0_1, slot0_1.anim, function ()
		if slot0_1.heartAni then
			return
		end

		slot6_1:GetComponent("SpineAnimUI"):SetActionCallBack(nil)
		setActive(slot6_1, false)

		slot0_1.heartAni = true

		slot5_1()
	end, SFX_PANEL)
end

slot0_0.initTaskWindow = function(slot0_1)
	slot0_1.finishItemList = {}
	slot0_1.finishTaskVOList = {}

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13
		if slot0 == UIItemList.EventUpdate then
			local slot6_2, slot8_2
			slot4 = slot2:Find("item")
			slot5 = slot0_1.curTask[slot1 + 1]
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

			setText(slot2:Find("description"), slot6_2:getConfig("desc"))
			setText(slot2:Find("progressText"), slot9 .. "/" .. slot10)
			setSlider(slot2:Find("progress"), 0, slot10, slot9)

			slot11 = slot2:Find("go_btn")
			slot12 = slot6_2:getTaskStatus()

			if slot12 == 1 then
				table.insert(slot0_1.finishItemList, slot2)
				table.insert(slot0_1.finishTaskVOList, slot6_2)
			end

			setActive(slot2:Find("finnal"), slot12 == 2)
			onButton(slot0_1, slot11, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_2)
			end, SFX_PANEL)

			slot13 = slot6_2:getConfig("type")

			setImageSprite(slot2:Find("type"), slot0_1.typeImages:Find(tostring(slot13)):GetComponent(typeof(Image)).sprite, true)
			setImageSprite(slot2:Find("progress/slider"), slot0_1.barImages:Find(tostring(slot13)):GetComponent(typeof(Image)).sprite)
		end
	end)
	slot0_1.uilist:align(#slot0_1.curTask)
	setActive(slot0_1.taskWindow, false)
end

slot0_0.closeTask = function(slot0)
	setActive(slot0.taskWindow, false)
end

slot0_0.openTask = function(slot0)
	if not slot0.curSubActID then
		slot0:setPtActIndex()
		slot0:setStep2Progress()
	end

	setActive(slot0.taskWindow, true)

	if slot0.showTaskRedDot then
		setActive(slot0.taskRedDot, false)
		getProxy(ActivityProxy):updateActivity(slot0.activity)
	end

	slot0.hasClickTask = true

	eachChild(slot0.items, function (slot0)
		if isActive(slot0:Find("finnal")) then
			slot0:SetAsLastSibling()
		end
	end)
end

slot0_0.autoFinishTask = function(slot0_1)
	local slot1, slot2_1
	slot1 = 0.01
	slot2_1 = 0.5

	for slot6, slot7_1 in ipairs(slot0_1.finishItemList) do
		local slot8_1
		slot8_1 = GetOrAddComponent(slot7_1, typeof(CanvasGroup))

		slot0_1:managedTween(LeanTween.delayedCall, function ()
			local slot0
			slot0 = slot7_1

			slot0:SetAsFirstSibling()

			slot0 = LeanTween.value(go(slot7_1), 1, 0, slot2_1)
			slot0 = slot0:setOnUpdate(System.Action_float(function (slot0)
				slot8_1.alpha = slot0
			end))

			slot0:setOnComplete(System.Action(function ()
				slot8_1.alpha = 1

				setActive(slot7_1:Find("finnal"), true)
				slot7_1:SetAsLastSibling()
			end))
		end, slot1, nil)

		slot1 = slot1 + slot2_1 + 0.1
	end

	slot0_1:managedTween(LeanTween.delayedCall, function ()
		pg.m02:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
			resultList = slot0_1.finishTaskVOList
		})
	end, slot1, nil)
end

slot0_0.canFinishTask = function(slot0, slot1)
	local slot8
	slot2 = false

	for slot6, slot7 in pairs(slot0) do
		slot8 = slot1:getTaskById(slot7)
		slot8 = slot8 or slot1:getFinishTaskById(slot7)

		if slot8:getTaskStatus() == 1 then
			slot2 = true

			break
		end
	end

	return slot2
end

slot0_0.canAddProgress = function(slot0, slot1)
	slot2 = false

	for slot6, slot7 in pairs(slot1) do
		slot8, slot9, slot10 = slot7:GetResProgress()

		if slot0 >= slot9 - slot8 and slot7:CanGetNextAward() then
			slot2 = true

			break
		end
	end

	return slot2
end

slot0_0.canGetPtAward = function(slot0)
	slot1 = false

	for slot5, slot6 in pairs(slot0) do
		if slot6:CanGetAward() then
			slot1 = true

			break
		end
	end

	return slot1
end

slot0_0.isFinishAllAct = function(slot0)
	slot1 = true

	for slot5, slot6 in pairs(slot0.subPtDate) do
		if slot6:CanGetNextAward() then
			slot1 = false

			break
		end
	end

	return slot1
end

slot0_0.isNewTask = function(slot0)
	local slot2
	slot2 = PlayerPrefs.GetInt("wwf_todo_task_num_" .. getProxy(PlayerProxy):getData().id)

	if slot2 == 0 and not slot0 == 0 or slot2 < slot0 then
		return true
	else
		return false
	end
end

slot0_0.IsShowRed = function()
	local slot0, slot1, slot3, slot6, slot7, slot8, slot9, slot10, slot11, slot15, slot4_1
	slot0 = pg.activity_template[ActivityConst.WWF_TASK_ID]
	slot1 = slot0.config_client.convertRes
	slot3 = slot0.config_data
	slot4_1 = {}

	for slot8, slot9 in ipairs(slot0.config_client.ptActID) do
		slot10 = getProxy(ActivityProxy):getActivityById(slot9)

		if slot4_1[slot9] then
			slot4_1[slot9]:Update(slot10)
		else
			slot4_1[slot9] = ActivityPtData.New(slot10)
		end
	end

	slot6 = getProxy(PlayerProxy):getRawData():getResource(slot1)
	slot7 = getProxy(TaskProxy)
	slot8 = {}
	slot9 = 0

	for slot13, slot14 in ipairs(slot3) do
		slot15 = slot7:getTaskById(slot14)
		slot15 = slot15 or slot7:getFinishTaskById(slot14)

		if slot15 then
			table.insert(slot8, slot15.id)

			if slot15:getTaskStatus() == 0 then
				slot9 = slot9 + 1
			end
		end
	end

	if (function ()
		local slot0
		slot0 = true

		for slot4, slot5 in pairs(slot4_1) do
			if slot5:CanGetNextAward() then
				slot0 = false

				break
			end
		end

		return slot0
	end)() then
		return false
	else
		slot11 = slot0_0.canFinishTask(slot8, slot7) or slot0_0.canGetPtAward(slot4_1) or slot0_0.canAddProgress(slot6, slot4_1) or slot0_0.isNewTask(slot9)

		return slot11
	end

	return false
end

slot0_0.OnDestroy = function(slot0)
	if slot0.prefab1 and slot0.model1 then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab1, slot0.model1)

		slot0.prefab1 = nil
		slot0.model1 = nil
	end

	if slot0.prefab2 and slot0.model2 then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab2, slot0.model2)

		slot0.prefab2 = nil
		slot0.model2 = nil
	end

	slot0:cleanManagedTween()
end

return slot0_0
