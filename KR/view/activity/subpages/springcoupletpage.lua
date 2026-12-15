local slot0, slot11, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0
slot0 = class("SpringCoupletPage", import("...base.BaseActivityPage"))
slot1_0 = 7
slot2_0 = 7
slot3_0 = 7
slot4_0 = 400
slot5_0 = 78
slot6_0 = 1
slot7_0 = "ui/activityuipage/springcoupletpage_atlas"
slot8_0 = "couplete_activty_desc"
slot9_0 = "couplete_click_desc"
slot10_0 = "couplet_index_desc"
slot11 = "couplete_help"
slot12_0 = "couplete_drag_tip"
slot13_0 = "couplete_remind"
slot14_0 = "couplete_complete"
slot15_0 = "couplete_enter"
slot16_0 = "couplete_stay"
slot17_0 = "couplete_task"
slot18_0 = {
	"couplete_pass_1",
	"couplete_pass_2"
}
slot19_0 = {
	"couplete_fail_1",
	"couplete_fail_2"
}
slot20_0 = 20

slot0.OnInit = function(slot0_1)
	local slot1, slot3, slot4, slot5
	slot0_1.itemTpl = findTF(slot0_1._tf, "AD/itemTpl")
	slot0_1.iconTpl = findTF(slot0_1._tf, "AD/iconTpl")
	slot0_1.wordTpl = findTF(slot0_1._tf, "AD/wordTpl")
	slot0_1.itemContainer = findTF(slot0_1._tf, "AD/itemContainer")
	slot0_1.taskIcon = findTF(slot0_1._tf, "AD/task/icon")
	slot0_1.taskSlider = findTF(slot0_1._tf, "AD/task/Slider")
	slot0_1.taskBtnGet = findTF(slot0_1._tf, "AD/task/btnGet")
	slot0_1.taskBtnGot = findTF(slot0_1._tf, "AD/task/btnGot")
	slot0_1.taskBtnGo = findTF(slot0_1._tf, "AD/task/btnGo")
	slot0_1.taskDesc = findTF(slot0_1._tf, "AD/task/desc")
	slot0_1.taskCur = findTF(slot0_1._tf, "AD/task/cur")
	slot0_1.taskMax = findTF(slot0_1._tf, "AD/task/max")
	slot0_1.finalAward = findTF(slot0_1._tf, "AD/finalAward")
	slot0_1.charPos = findTF(slot0_1._tf, "AD/charPos")
	slot0_1.charClick = findTF(slot0_1.charPos, "click")
	slot0_1.btnConfirm = findTF(slot0_1._tf, "AD/btnConfirm")
	slot0_1.imgComplete = findTF(slot0_1._tf, "AD/imgComplete")
	slot0_1.charTip = findTF(slot0_1._tf, "AD/charTip")

	setActive(slot0_1.charTip, false)

	slot0_1.btnHelp = findTF(slot0_1._tf, "AD/btnHelp")
	slot0_1.remindDesc = findTF(slot0_1._tf, "AD/remindDesc")

	setText(slot0_1.remindDesc, i18n(slot9_0))

	slot0_1.dragTip = findTF(slot0_1._tf, "AD/dragTip")

	setText(slot0_1.dragTip, i18n(slot12_0))

	slot0_1.btnPre = findTF(slot0_1._tf, "AD/pre")
	slot0_1.btnNext = findTF(slot0_1._tf, "AD/next")
	slot0_1.activityDesc = findTF(slot0_1._tf, "AD/desc")

	setText(slot0_1.activityDesc, i18n(slot8_0))

	slot0_1.coupletUpImg = GetComponent(findTF(slot0_1._tf, "AD/coupletUp/contents/img"), typeof(Image))
	slot0_1.coupletUpContents = findTF(slot0_1._tf, "AD/coupletUp/contents")
	slot0_1.coupletBottomContents = findTF(slot0_1._tf, "AD/coupletBottom/contents")
	slot0_1.coupletUpLock = findTF(slot0_1._tf, "AD/coupletUp/lock")
	slot0_1.coupletBottomLock = findTF(slot0_1._tf, "AD/coupletBottom/lock")
	slot0_1.awardIcon = tf(instantiate(slot0_1.iconTpl))
	slot4 = 0
	slot0_1.awardIcon.anchoredPosition = Vector2(0, slot4)

	setActive(slot0_1.awardIcon, true)
	setParent(slot0_1.awardIcon, slot0_1.taskIcon)

	slot0_1.countDesc = findTF(slot0_1._tf, "AD/countDesc")
	slot0_1.items = {}

	for slot4 = 1, slot2_0 do
		slot5 = tf(instantiate(slot0_1.itemTpl))

		setActive(slot5, true)
		setParent(slot5, slot0_1.itemContainer)
		table.insert(slot0_1.items, slot5)
	end

	slot0_1.coupletBottomWords = {}

	for slot4 = 1, slot3_0 do
		slot5 = slot0_1:createWord(slot4, slot0_1.coupletBottomContents)

		slot0_1:addCoupletWordEvent(slot5)
		table.insert(slot0_1.coupletBottomWords, slot5)
	end

	slot1 = GameObject.Find("UICamera")
	slot0_1._uiCamera = slot1:GetComponent(typeof(Camera))
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 2, -1)
	slot1 = slot0_1.timer

	slot1:Start()
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:finishCouplete()
	end)
	onButton(slot0_1, slot0_1.btnPre, function ()
		slot0_1.coupletIndex = slot0_1.coupletIndex - 1

		slot0_1:selectCoupletChange()
	end)
	onButton(slot0_1, slot0_1.btnNext, function ()
		slot0_1.coupletIndex = slot0_1.coupletIndex + 1

		slot0_1:selectCoupletChange()
	end)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.couplete_help.tip
		})
	end)
	onButton(slot0_1, slot0_1.charClick, function ()
		if not slot0_1.charClickCount then
			slot0_1.charClickCount = 0
		end

		slot0_1.charClickCount = slot0_1.charClickCount + 1

		if slot0_1.charClickCount % 3 == 0 and not slot0_1.coupletComplete and slot0_1.coupletUnLock then
			slot0_1:showTips(i18n(slot13_0, i18n("couplete_pair_" .. slot0_1.coupletIndex)), true)
		end
	end)
	onButton(slot0_1, slot0_1.taskBtnGo, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot0_1.taskVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtnGet, function ()
		pg.m02:sendNotification(GAME.SUBMIT_TASK, {
			normal_submit = true,
			virtual = false,
			taskId = slot0_1.taskVO.id
		})
		slot0_1:showTips(i18n(slot15_0), true)
	end, SFX_PANEL)

	slot1 = Ship.New({
		skin_id = 502010,
		configId = 502011
	})
	slot3 = PoolMgr.GetInstance()

	slot3:GetSpineChar(slot1:getPrefab(), true, function (slot0)
		slot0_1.model = slot0
		slot0_1.model.transform.localScale = Vector3(0.7, 0.7, 0.7)
		slot0_1.model.transform.localPosition = Vector3.zero

		slot0_1.model.transform:SetParent(findTF(slot0_1.charPos, "pos"), false)

		slot0_1.anim = slot0_1.model:GetComponent(typeof(SpineAnimUI))

		slot0_1.anim:SetAction("stand", 0)
	end)
end

slot0.OnShowFlush = function(slot0)
	slot0.tipStayIndex = slot20_0

	if slot0.data1List and slot0.data2List and #slot0.data1List ~= #slot0.data2List then
		slot0:showTips(i18n(slot15_0))
	elseif slot0.data1List and slot0.data2List and #slot0.data1List == #slot0.data2List and not slot0.coupletFinishAll then
		slot0:showTips(i18n(slot17_0))
	elseif slot0.coupletFinishAll then
		slot0:showTips(i18n(slot14_0))
	end
end

slot0.OnHideFlush = function(slot0)
	setActive(slot0.charTip, false)
end

slot0.OnDataSetting = function(slot0)
	if not slot0.coupletIds then
		slot0.coupletIds = slot0.activity:getConfig("config_client").couplet
		slot0.coupletDatas = {}

		for slot4 = 1, #slot0.coupletIds do
			table.insert(slot0.coupletDatas, pg.activity_spring_couplets[slot0.coupletIds[slot4]])
		end
	end

	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskActivity = getProxy(ActivityProxy):getActivityById(slot0.activity:getConfig("config_client").linkActID)
	slot0.taskGroup = slot0.taskActivity:getConfig("config_data")
	slot0.tipStayIndex = slot20_0

	return updateActivityTaskStatus(slot0.taskActivity)
end

slot0.onTimer = function(slot0)
	if slot0.tipStayIndex and slot0.tipStayIndex > 0 then
		slot0.tipStayIndex = slot0.tipStayIndex - 1
	elseif slot0.tipStayIndex == 0 then
		slot0.tipStayIndex = -1

		slot0:showTips(i18n(slot16_0), true)
	end

	if slot0.charClickCount and slot0.charClickCount > 0 then
		slot0.charClickCount = slot0.charClickCount - 1
	end
end

slot0.OnFirstFlush = function(slot0)
	slot0:updateUI()
	slot0:finishAll()
end

slot0.OnUpdateFlush = function(slot0)
	slot0:updateUI()
end

slot0.updateUI = function(slot0)
	local slot5, slot6, slot7, slot8, slot11
	slot0.data1 = slot0.activity.data1
	slot0.data2 = slot0.activity.data2
	slot0.data3 = slot0.activity.data3
	slot0.data1List = slot0.activity.data1_list
	slot0.data2List = slot0.activity.data2_list
	slot0.data3List = slot0.activity.data3_list
	slot0.coupletFinishAll = false

	if slot0.data2List and #slot0.data2List == #slot0.coupletIds then
		slot0.coupletFinishAll = true
	end

	slot0.coupletIndex = 1

	for slot4 = #slot0.coupletIds, 1, -1 do
		slot5 = slot0.coupletIds[slot4]

		if table.contains(slot0.data1List, slot5) and not table.contains(slot0.data2List, slot5) then
			slot0.coupletIndex = slot4
		end

		slot6 = table.contains(slot0.data2List, slot5) or false
		slot7 = table.contains(slot0.data1List, slot5)
		slot7 = slot7 or false
		slot8 = slot0.items[slot4]
		slot11 = slot8

		setActive(findTF(slot11, "got"), slot6 or false)

		slot11 = slot8

		setActive(findTF(slot11, "bgMask"), not slot7 or slot6 or false)
		setActive(findTF(slot8, "red"), slot7)
		setActive(findTF(slot8, "lock"), not slot7 or false)

		if slot4 == 7 then
			setActive(findTF(slot0.finalAward, "lock"), not slot7 or false)
			setActive(findTF(slot0.finalAward, "mask"), not slot7 or slot6 or false)
			setActive(findTF(slot0.finalAward, "got"), slot0.coupletFinishAll)
		end
	end

	slot0:selectCoupletChange()
	slot0:updateCoupletWord()
	slot0:updateTask()
end

slot0.finishAll = function(slot0)
	if #slot0.data2List == #slot0.coupletIds and #slot0.data2List == #slot0.data1List and slot0.activity.data1 == 0 then
		pg.m02:sendNotification(GAME.PUZZLE_PIECE_OP, {
			cmd = 1,
			actId = slot0.activity.id
		})
	end
end

slot0.updateTask = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot7, slot8, slot4_1
	slot0_1.nday = slot0_1.taskActivity.data3
	slot1 = slot0_1.taskGroup[slot0_1.nday][1]
	slot2 = slot0_1.taskProxy:getTaskById(slot1)
	slot2 = slot2 or slot0_1.taskProxy:getFinishTaskById(slot1)
	slot0_1.taskVO = slot2
	slot3 = slot2:getConfig("award_display")[1]
	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot0_1.awardIcon, slot4_1)
	onButton(slot0_1, slot0_1.taskIcon, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
	setText(slot0_1.taskDesc, slot2:getConfig("desc"))

	slot6 = slot2:getTaskStatus()

	setActive(slot0_1.taskBtnGo, slot6 == 0)
	setActive(slot0_1.taskBtnGet, slot6 == 1)
	setActive(slot0_1.taskBtnGot, slot6 == 2)

	slot7 = slot2:getProgress()
	slot8 = slot2:getConfig("target_num")

	setSlider(slot0_1.taskSlider, 0, slot8, slot7)
	setText(slot0_1.taskCur, slot7)
	setText(slot0_1.taskMax, "/" .. slot8)
end

slot0.finishCouplete = function(slot0_1)
	local slot1, slot3, slot4, slot8, slot9, slot14
	if slot0_1.coupletUnLock and not slot0_1.coupletComplete then
		slot1 = slot0_1.coupletIds[slot0_1.coupletIndex]
		slot3 = slot0_1.coupletDatas[slot0_1.coupletIndex].repeated_jp

		for slot7 = 1, #slot0_1.coupletBottomWords do
			slot8 = slot0_1.coupletBottomWords[slot7]
			slot9 = false

			if slot8.index == slot8.swapIndex then
				slot9 = true
			elseif PLATFORM_CODE == PLATFORM_JP and slot3 and #slot3 > 0 then
				for slot13 = 1, #slot3 do
					slot14 = slot3[slot13]

					if table.contains(slot14, slot8.index) and table.contains(slot14, slot8.swapIndex) then
						slot9 = true
					end
				end
			end

			if not slot9 then
				slot0_1:showTips(slot19_0, true)

				return
			end
		end

		if table.contains(slot0_1.data1List, slot1) and not table.contains(slot0_1.activity.data2_list, slot1) then
			slot4 = nil

			if #slot0_1.activity.data2_list == #slot0_1.coupletIds - 1 then
				slot4 = function(slot0)
					slot0_1:emit(ActivityMediator.NEXT_DISPLAY_AWARD, slot0)
					slot0_1:finishAll()
				end

				slot0_1:showTips(i18n(slot14_0), true)
			else
				slot0_1:showTips(slot18_0, true)
			end

			pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
				id = slot1,
				actId = slot0_1.activity.id,
				awardCallback = slot4
			})
		end
	elseif not slot0_1.coupletUnLock then
		-- Nothing
	elseif slot0_1.coupletComplete then
		-- Nothing
	end
end

slot0.selectCoupletChange = function(slot0)
	local slot1
	if slot1_0 < slot0.coupletIndex then
		slot0.coupletIndex = 1
	end

	if slot0.coupletIndex <= 0 then
		slot0.coupletIndex = slot1_0
	end

	slot1 = slot0.coupletIds[slot0.coupletIndex]
	slot0.coupletComplete = table.contains(slot0.data2List, slot1) or false
	slot0.coupletUnLock = table.contains(slot0.data1List, slot1) or false

	if not slot0.coupletUnLock then
		slot0.btnConfirm:GetComponent("UIGrayScale").enabled = true
		slot0.btnConfirm:GetComponent("Image").raycastTarget = false

		setActive(slot0.imgComplete, false)
		setActive(slot0.btnConfirm, true)
	elseif slot0.coupletComplete then
		setActive(slot0.imgComplete, true)
		setActive(slot0.btnConfirm, false)
	else
		slot0.btnConfirm:GetComponent("UIGrayScale").enabled = false
		slot0.btnConfirm:GetComponent("Image").raycastTarget = true

		setActive(slot0.imgComplete, false)
		setActive(slot0.btnConfirm, true)
	end

	slot0:updateCoupletWord()
end

slot0.updateCoupletWord = function(slot0)
	local slot2, slot7, slot8, slot9, slot11, slot16
	setImageSprite(slot0.coupletUpImg, GetSpriteFromAtlas(slot7_0, "couplet_" .. slot0.coupletIndex .. "_list"))
	setActive(slot0.coupletUpContents, slot0.coupletUnLock)
	setActive(slot0.coupletUpLock, not slot0.coupletUnLock)

	slot2 = {}

	if not slot0.coupletComplete then
		for slot6 = 1, slot3_0 do
			table.insert(slot2, slot6)
		end
	end

	for slot6 = 1, #slot0.coupletBottomWords do
		slot7 = slot0.coupletBottomWords[slot6]
		slot8 = nil
		slot8 = (#slot2 <= 0 or table.remove(slot2, math.random(1, #slot2))) and slot6
		slot7.swapIndex = slot8
		slot7.tf.anchoredPosition = slot0:getWordPosition(slot8)

		setImageSprite(findTF(slot7.tf, "img"), GetSpriteFromAtlas(slot7_0, "couplet_" .. slot0.coupletIndex .. "_" .. slot7.index), true)

		slot9 = false
		slot11 = slot0.coupletDatas[slot0.coupletIndex].repeated_jp

		if slot7.index == slot7.swapIndex then
			slot9 = slot7.index == slot7.swapIndex
		elseif PLATFORM_CODE == PLATFORM_JP and slot11 and #slot11 > 0 then
			for slot15 = 1, #slot11 do
				slot16 = slot11[slot15]

				if table.contains(slot16, slot7.index) and table.contains(slot16, slot7.swapIndex) then
					slot9 = true
				end
			end
		end

		setActive(findTF(slot7.tf, "bgOn"), slot9)
		GetComponent(findTF(slot7.tf, "bgOn"), typeof(Image)):SetNativeSize()
		GetComponent(findTF(slot7.tf, "bgOff"), typeof(Image)):SetNativeSize()
	end

	setActive(slot0.coupletBottomContents, slot0.coupletUnLock)
	setActive(slot0.coupletBottomLock, not slot0.coupletUnLock)
	setText(slot0.countDesc, i18n(slot10_0, slot0.coupletIndex))
end

slot0.addCoupletWordEvent = function(slot0_1, slot1_1)
	local slot2, slot3, slot4
	slot2 = slot1_1.event
	slot3 = slot1_1.tf
	slot4 = slot1_1.parent

	slot2:AddBeginDragFunc(function (slot0, slot1)
		if slot0_1.coupletUnLock and not slot0_1.coupletComplete and not slot0_1.swapWord then
			slot0_1.swapWord = slot1_1
		end
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		local slot2, slot4, slot5
		if slot0_1.swapWord then
			slot2 = slot1.position
			slot2.y = slot2.y
			slot4 = slot0_1:getWordByPosition(slot0_1._uiCamera:ScreenToWorldPoint(slot2))

			if slot4 and slot0_1.swapWord ~= slot4 then
				slot5 = slot4.swapIndex
				slot4.swapIndex = slot0_1.swapWord.swapIndex
				slot0_1.swapWord.swapIndex = slot5

				slot0_1:tweenWord(slot0_1.swapWord)
				slot0_1:tweenWord(slot4)
			end
		end
	end)
	slot2:AddDragEndFunc(function (slot0, slot1)
		slot0_1.swapWord = nil
	end)
end

slot0.createWord = function(slot0, slot1, slot2)
	local slot4
	slot3 = tf(instantiate(slot0.wordTpl))

	setParent(slot3, slot2)
	setActive(slot3, true)

	slot3.anchoredPosition = slot0:getWordPosition(slot1)
	slot4 = GetComponent(slot3, typeof(EventTriggerListener))

	return {
		tf = slot3,
		index = slot1,
		swapIndex = slot1,
		event = slot4,
		parent = slot2
	}
end

slot0.getWordByPosition = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.coupletBottomContents:InverseTransformPoint(slot1)

	if math.abs(slot2.x) < slot4_0 / 2 then
		slot3 = math.floor(math.abs((slot2.y - slot5_0 / 2) / slot5_0)) + 1

		for slot7 = 1, #slot0.coupletBottomWords do
			if slot0.coupletBottomWords[slot7].swapIndex == slot3 then
				return slot0.coupletBottomWords[slot7]
			end
		end
	end
end

slot0.getWordPosition = function(slot0, slot1)
	return Vector2((slot1 - 1) % slot6_0 * slot4_0, -math.floor((slot1 - 1) / slot6_0) * slot5_0)
end

slot0.tweenWord = function(slot0_1, slot1_1)
	local slot3, slot4
	slot3 = slot0_1:getWordPosition(slot1_1.swapIndex)

	if LeanTween.isTweening(go(slot1_1.tf)) then
		LeanTween.cancel(go(slot1_1.tf))
	end

	slot4 = LeanTween.value(go(slot1_1.tf), slot1_1.tf.anchoredPosition.y, slot3.y, 0.1)
	slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
		slot1_1.tf.anchoredPosition = Vector2(slot1_1.tf.anchoredPosition.x, slot0)
	end))

	slot4:setOnComplete(System.Action(function ()
		local slot0, slot2, slot7
		slot0 = false
		slot2 = slot0_1.coupletDatas[slot0_1.coupletIndex].repeated_jp

		if slot1_1.index == slot1_1.swapIndex then
			slot0 = slot1_1.index == slot1_1.swapIndex
		elseif PLATFORM_CODE == PLATFORM_JP and slot2 and #slot2 > 0 then
			for slot6 = 1, #slot2 do
				slot7 = slot2[slot6]

				if table.contains(slot7, slot1_1.index) and table.contains(slot7, slot1_1.swapIndex) then
					slot0 = true
				end
			end
		end

		setActive(findTF(slot1_1.tf, "bgOn"), slot0)
	end))
end

slot0.clearTween = function(slot0)
	local slot5
	for slot4 = 1, #slot0.coupletBottomWords do
		slot5 = slot0.coupletBottomWords[slot4]

		if LeanTween.isTweening(go(slot5.tf)) then
			LeanTween.cancel(go(slot5.tf))
		end
	end
end

slot0.showTips = function(slot0, slot1, slot2)
	if type(slot1) == "table" then
		if slot1 and #slot1 > 0 then
			slot0.tipTime = Time.realtimeSinceStartup

			setText(findTF(slot0.charTip, "text"), i18n(slot1[math.random(1, #slot1)]))
			setActive(slot0.charTip, false)
			setActive(slot0.charTip, true)
		end
	else
		slot0.tipTime = Time.realtimeSinceStartup

		setText(findTF(slot0.charTip, "text"), slot1)
		setActive(slot0.charTip, false)
		setActive(slot0.charTip, true)
	end
end

slot0.OnDestroy = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.model then
		PoolMgr.GetInstance():ReturnSpineChar(502011, slot0.model)
	end

	slot0:clearTween()
end

return slot0
