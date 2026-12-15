local slot18, slot22, slot23, slot0_0, slot1_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot19_0, slot20_0, slot21_0
slot0_0 = class("RyzaTaskRePage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = "ryza_task_level_desc"
slot6_0 = {
	"ryza_task_tag_explore",
	"ryza_task_tag_battle",
	"ryza_task_tag_dalegate",
	"ryza_task_tag_develop"
}
slot7_0 = "ryza_task_detail_content"
slot8_0 = "ryza_task_detail_award"
slot9_0 = "ryza_task_go"
slot10_0 = "ryza_task_get"
slot11_0 = "ryza_task_detail"
slot12_0 = "ryza_task_submit"
slot13_0 = "ryza_task_get_all"
slot14_0 = "ryza_task_confirm"
slot15_0 = "ryza_task_cancel"
slot16_0 = "ryza_task_level_num"
slot17_0 = "ryza_task_level_add"
slot18 = "ryza_task_empty_tag"
slot19_0 = "sub_item_warning"
slot20_0 = "ui/ryzaicon_atlas"
slot21_0 = 4
slot22 = 5
slot23 = 4

slot0_0.OnInit = function(slot0)
	local slot1, slot2, slot3, slot4, slot8, slot9
	slot0.activityId = ActivityConst.RYZA_TASK
	slot0.enterTaskId = slot0.contextData.task_id or nil
	slot0.taskGroups = pg.activity_template[slot0.activityId].config_data
	slot0.leanTweens = {}
	slot0.exitFlag = false
	slot1 = pg.activity_template[slot0.activityId].config_client
	slot0.ptName = pg.player_resource[slot1.pt_id].name
	slot0.ptBuffs = slot1.pt_buff
	slot0.maxNum = slot0.ptBuffs[#slot0.ptBuffs].pt[1]
	slot2 = findTF(slot0._tf, "AD")
	slot0.btnBack = findTF(slot2, "btnBack")
	slot0.btnMain = findTF(slot2, "btnMain")
	slot0.btnHelp = findTF(slot2, "btnHelp")
	slot0.btnGetAll = findTF(slot2, "btnGetAll")
	slot0.btnPoint = findTF(slot2, "btnPoint")
	slot0.imgPoint = findTF(slot2, "btnPoint/imgPoint")
	slot0.taskTagPanel = findTF(slot2, "taskTagPanel")
	slot0.taskListPanel = findTF(slot2, "taskListPanel")
	slot0.scrollRect = findTF(slot2, "taskListPanel/Content"):GetComponent("LScrollRect")
	slot0.taskDetailPanel = findTF(slot2, "taskDetailPanel")
	slot0.detailTag = findTF(slot0.taskDetailPanel, "tag")
	slot0.detailTitleText = findTF(slot0.taskDetailPanel, "title/text")
	slot0.detailIcon = findTF(slot0.taskDetailPanel, "icon/image")
	slot0.detailDescText = findTF(slot0.taskDetailPanel, "desc/text")
	slot0.detaiProgressText = findTF(slot0.taskDetailPanel, "progress/text")
	slot0.detailAwardContent = findTF(slot0.taskDetailPanel, "awardDisplay/viewport/content")
	slot0.detailBtnGo = findTF(slot0.taskDetailPanel, "btnGo")
	slot0.detailBtnGet = findTF(slot0.taskDetailPanel, "btnGet")
	slot0.detailBtnSubmit = findTF(slot0.taskDetailPanel, "btnSubmit")
	slot0.detailBtnDetail = findTF(slot0.taskDetailPanel, "btnDetail")
	slot0.detailActive = findTF(slot0.taskDetailPanel, "active")
	slot0.taskItemTpl = findTF(slot2, "tpl/taskItemTpl")
	slot0.IconTpl = findTF(slot2, "tpl/IconTpl")
	slot3 = findTF(slot0._tf, "AD/pop")
	slot0.pointPanel = findTF(slot3, "pointPanel")

	setActive(slot0.pointPanel, false)

	slot0.pointProgressText = findTF(slot0.pointPanel, "progressContent/progress")
	slot0.pointProgressSlider = findTF(slot0.pointPanel, "slider")
	slot0.pointLevelStar = findTF(slot0.pointPanel, "levelStar")
	slot0.pointStarTpl = findTF(slot0.pointPanel, "levelStar/starTpl")
	slot0.pointAdd = findTF(slot0.pointPanel, "add")
	slot0.pointClose = findTF(slot0.pointPanel, "btnClose")
	slot0.pointMask = findTF(slot0.pointPanel, "mask")
	slot0.submitPanel = findTF(slot3, "submitPanel")
	slot0.submitDisplayContent = findTF(slot0.submitPanel, "itemDisplay/viewport/content")
	slot0.submitConfirm = findTF(slot0.submitPanel, "btnComfirm")
	slot0.submitCancel = findTF(slot0.submitPanel, "btnCancel")
	slot0.subimtItem = findTF(slot0.submitPanel, "itemDisplay/viewport/content/item")
	slot0.submitItemDesc = findTF(slot0.submitPanel, "itemDesc")
	slot0.btnCancel = findTF(slot0.submitPanel, "btnCancel")

	setText(findTF(slot0.btnPoint, "text"), i18n(slot1_0))

	for slot7 = 1, slot21_0 do
		slot8 = findTF(slot0.taskTagPanel, "btn" .. slot7)

		setText(findTF(slot8, "off/text"), i18n(slot6_0[slot7]))
		setText(findTF(slot8, "on/text"), i18n(slot6_0[slot7]))
	end

	setText(findTF(slot0.taskDetailPanel, "desc/title"), i18n(slot7_0))
	setText(findTF(slot0.taskDetailPanel, "awardText"), i18n(slot8_0))
	setText(findTF(slot0.taskDetailPanel, "btnGet/text"), i18n(slot10_0))
	setText(findTF(slot0.taskDetailPanel, "btnGo/text"), i18n(slot9_0))
	setText(findTF(slot0.taskDetailPanel, "btnSubmit/text"), i18n(slot12_0))
	setText(findTF(slot0.taskDetailPanel, "btnDetail/text"), i18n(slot11_0))
	setText(findTF(slot0.btnGetAll, "text"), i18n(slot13_0))
	setText(findTF(slot0.submitPanel, "btnComfirm/text"), i18n(slot14_0))
	setText(findTF(slot0.submitPanel, "btnCancel/text"), i18n(slot15_0))
	setText(findTF(slot0.submitPanel, "bg/text"), i18n(slot19_0))
	setText(findTF(slot0.pointPanel, "title"), i18n(slot1_0))
	setText(findTF(slot0.pointPanel, "levelNum/text"), i18n(slot16_0))
	setText(findTF(slot0.pointPanel, "levelBuff/text"), i18n(slot17_0))

	slot0.pointStarTfs = {}
	slot4 = slot0.pointLevelStar.sizeDelta.x

	for slot8 = 1, #slot0.ptBuffs do
		slot9 = tf(Instantiate(slot0.pointStarTpl))

		SetParent(slot9, slot0.pointLevelStar)
		setActive(slot9, true)
		setText(findTF(slot9, "bg/text"), slot8)
		setText(findTF(slot9, "img/text"), slot8)

		slot9.anchoredPosition = Vector3(slot0.ptBuffs[slot8].pt[1] / slot0.maxNum * slot4, -18, 0)

		table.insert(slot0.pointStarTfs, slot9)

		if slot8 == 1 then
			setActive(slot9, false)
		end
	end

	slot0:updateTask()
end

slot0_0.updateTask = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15
	slot0.displayTask = {}
	slot0.allDisplayTask = {}
	slot2 = getProxy(ActivityTaskProxy):getTaskById(slot0.activityId)
	slot0.getAllTasks = {}

	for slot6 = 1, #slot2 do
		slot7 = slot2[slot6]
		slot8 = slot7.id
		slot9 = slot7:getProgress()
		slot10 = slot7:getTarget()
		slot11 = slot7:getConfig("ryza_type")
		slot12 = slot7:getConfig("type")
		slot13 = slot7:getConfig("sub_type")

		if slot11 > 0 then
			if not slot0.displayTask[slot11] then
				slot0.displayTask[slot11] = {}
			end

			table.insert(slot0.displayTask[slot11], slot7)
			table.insert(slot0.allDisplayTask, slot7)

			if slot7:isFinish() and not slot7:isOver() then
				if slot13 ~= 1006 then
					table.insert(slot0.getAllTasks, slot8)
				end
			end
		end
	end

	slot3 = getProxy(ActivityProxy):getActivityById(slot0.activityId)
	slot4 = {}

	if slot3 then
		slot4 = slot3.data1_list
	end

	if slot4 and #slot4 > 0 then
		for slot8 = 1, #slot4 do
			slot10 = ActivityTask.New(slot0.activityId, {
				progress = 0,
				id = slot4[slot8]
			})

			slot10:setOver()

			slot11 = slot10:getConfig("ryza_type")

			if slot11 > 0 then
				if not slot0.displayTask[slot11] then
					slot0.displayTask[slot11] = {}
				end

				table.insert(slot0.displayTask[slot11], slot10)
				table.insert(slot0.allDisplayTask, slot10)
			end
		end
	end

	slot5 = function(slot0, slot1)
		if slot0:isOver() and not slot1:isOver() then
			return false
		elseif not slot0:isOver() and slot1:isOver() then
			return true
		end

		if slot0:isFinish() and not slot1:isFinish() then
			return true
		elseif not slot0:isFinish() and slot1:isFinish() then
			return false
		end

		if slot0:isNew() and not slot1:isNew() then
			return true
		elseif not slot0:isNew() and slot1:isNew() then
			return false
		end

		if slot1.id < slot0.id then
			return false
		elseif slot0.id < slot1.id then
			return true
		end
	end

	for slot9, slot10 in pairs(slot0.displayTask) do
		table.sort(slot10, slot5)
	end

	table.sort(slot0.allDisplayTask, slot5)

	if slot1 then
		slot0:onClickTag()
	end

	if #slot0.getAllTasks > 0 then
		setActive(slot0.btnGetAll, true)
	else
		setActive(slot0.btnGetAll, false)
	end

	slot6 = getProxy(PlayerProxy):getData()[slot0.ptName]
	slot6 = slot6 or 0
	slot7 = 1

	if slot0.maxNum < slot6 then
		slot6 = slot0.maxNum
	end

	for slot11 = #slot0.ptBuffs, 1, -1 do
		if slot0.ptBuffs[slot11].pt[1] <= slot6 and slot7 < slot11 then
			slot7 = slot11 or slot7
		end
	end

	for slot11 = 1, #slot0.pointStarTfs do
		slot12 = slot0.pointStarTfs[slot11]

		if slot11 <= slot7 then
			setActive(findTF(slot12, "img"), true)
		else
			setActive(findTF(slot12, "img"), false)
		end
	end

	slot8 = slot0.ptBuffs[slot7].benefit

	for slot12 = 1, #slot8 do
		slot14 = pg.benefit_buff_template[slot8[slot12]].desc
		slot15 = findTF(slot0.pointPanel, "add/" .. slot12)

		if PLATFORM_CODE == PLATFORM_JP then
			findTF(slot15, "img").sizeDelta = Vector2(450, 70)

			setText(findTF(slot15, "text_jp"), slot14)
		else
			setText(findTF(slot15, "text"), slot14)
		end
	end

	setSlider(slot0.pointProgressSlider, 0, slot0.maxNum, slot6)
	setText(slot0.pointProgressText, slot6 .. "/" .. slot0.maxNum)
	setText(findTF(slot0.btnPoint, "text"), i18n(slot1_0) .. "Lv." .. slot7)
	setText(findTF(slot0.pointPanel, "levelNum/num"), "Lv." .. slot7)
	setText(findTF(slot0.pointPanel, "levelBuff/num"), "Lv." .. slot7)
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnGetAll, function ()
		pg.m02:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot0_1.activityId,
			task_ids = slot0_1.getAllTasks
		})
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnPoint, function ()
		if isActive(slot0_1.pointPanel) then
			setActive(slot0_1.pointPanel, false)
		else
			setActive(slot0_1.pointPanel, true)
		end
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnMain, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("ryza_task_help_tip")
		})
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.detailBtnGo, function ()
		pg.m02:sendNotification(GAME.TASK_GO, {
			taskVO = Task.New(slot0_1.selectTask)
		})
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.pointMask, function ()
		setActive(slot0_1.pointPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.pointClose, function ()
		setActive(slot0_1.pointPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.detailBtnSubmit, function ()
		local slot0
		slot0 = slot0_1.selectTask:getConfig("type")

		if slot0_1.selectTask:getConfig("sub_type") == 1006 then
			slot0_1:openSubmitPanel(slot0_1.selectTask)
		else
			pg.m02:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
				act_id = slot0_1.activityId,
				task_ids = {
					slot0_1.selectTask.id
				}
			})
		end
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.detailBtnGet, function ()
		local slot0
		slot0 = slot0_1.selectTask:getConfig("type")

		if slot0_1.selectTask:getConfig("sub_type") == 1006 then
			slot0_1:openSubmitPanel(slot0_1.selectTask)
		else
			pg.m02:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
				act_id = slot0_1.activityId,
				task_ids = {
					slot0_1.selectTask.id
				}
			})
		end
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.detailBtnDetail, function ()
		local slot0, slot1, slot2
		if slot0_1.selectTask then
			slot0 = tonumber(slot0_1.selectTask:getConfig("target_id_2"))

			if slot0 and slot0 > 0 then
				slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)
				slot2 = AtelierMaterial.New({
					configId = slot0,
					count = slot0_1.selectTask:getConfig("target_num")
				})

				slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
					mediator = AtelierMaterialDetailMediator,
					viewComponent = AtelierMaterialDetailLayer,
					data = {
						material = slot2
					}
				}))
			end
		end
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.submitConfirm, function ()
		pg.m02:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = slot0_1.activityId,
			task_ids = {
				slot0_1.selectTask.id
			}
		})
		setActive(slot0_1.submitPanel, false)
	end, SOUND_BACK)

	slot4 = function()
		setActive(slot0_1.submitPanel, false)
	end

	onButton(slot0_1, slot0_1.submitCancel, slot4, SOUND_BACK)

	slot0_1.btnTags = {}

	for slot4 = 1, slot21_0 do
		local slot5_1
		slot5_1 = slot4
		slot6 = findTF(slot0_1.taskTagPanel, "btn" .. slot5_1)

		onButton(slot0_1, slot6, function ()
			if slot0_1.showTagIndex then
				setActive(findTF(slot0_1.btnTags[slot0_1.showTagIndex], "on"), false)

				if slot0_1.showTagIndex == slot5_1 then
					slot0_1.showTagIndex = nil
				else
					slot0_1.showTagIndex = slot5_1

					setActive(findTF(slot0_1.btnTags[slot0_1.showTagIndex], "on"), true)
				end
			else
				slot0_1.showTagIndex = slot5_1

				setActive(findTF(slot0_1.btnTags[slot0_1.showTagIndex], "on"), true)
			end

			slot0_1:onClickTag()
		end)
		table.insert(slot0_1.btnTags, slot6)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateTaskItem(slot0, slot1)
	end

	slot0_1.iconTfs = {}
	slot0_1.awards = {}

	slot0_1:onClickTag()

	slot1 = false

	if PlayerPrefs.GetInt("ryza_task_help_" .. getProxy(PlayerProxy):getRawData().id) ~= 1 then
		slot1 = true
	end

	if slot1 then
		slot5 = getProxy(PlayerProxy)

		PlayerPrefs.SetInt("ryza_task_help_" .. slot5:getRawData().id, 1)

		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("ryza_task_help_tip")
		})
	end
end

slot0_0.onClickTag = function(slot0)
	local slot1
	print("点击了Tag")

	slot1 = slot0.showTagIndex

	if slot1 and slot1 > 0 then
		if slot0.displayTask[slot1] and #slot0.displayTask[slot1] > 0 then
			slot0.showTasks = slot0.displayTask[slot1]
		else
			triggerButton(slot0.btnTags[slot0.showTagIndex])

			return
		end
	else
		slot0.showTasks = slot0.allDisplayTask
	end

	if slot0.enterTaskId and slot0.enterTaskId > 0 then
		for slot5 = 1, #slot0.showTasks do
			if slot0.showTasks[slot5].id == slot0.enterTaskId then
				slot0.scrollIndex = slot5
			end
		end
	end

	if isActive(slot0._tf) then
		slot0.scrollRect:SetTotalCount(#slot0.showTasks, 0)

		if slot0.scrollIndex ~= nil then
			slot0.scrollRect:ScrollTo(slot0.scrollRect:HeadIndexToValue(slot0.scrollIndex - 1))
		end
	end
end

slot0_0.onUpdateTaskItem = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot14, slot3_1, slot4_1
	if slot0_1.exitFlag then
		return
	end

	slot0_1.leanTweens[slot2_1] = slot2_1

	table.insert(slot0_1.leanTweens, slot2_1)

	slot3_1 = GetComponent(slot2_1, typeof(CanvasGroup))
	slot3_1.alpha = 0

	LeanTween.value(slot2_1, 0, 1, 0.3):setEase(LeanTweenType.linear):setOnUpdate(System.Action_float(function (slot0)
		slot3_1.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		slot0_1.leanTweens[slot2_1] = nil
	end))

	slot1_1 = slot1_1 + 1
	slot4_1 = slot0_1.showTasks[slot1_1]
	slot5 = slot4_1.id
	slot6 = slot4_1:getProgress()
	slot7 = slot4_1:getConfig("name")
	slot8 = slot4_1:getConfig("ryza_icon")
	slot9 = slot4_1:isOver()
	slot10 = slot4_1:isFinish()
	slot11 = slot4_1:isCircle()

	setActive(findTF(slot2_1, "selected"), slot0_1.selectIndex == slot1_1)
	setActive(findTF(slot2_1, "typeNew"), slot4_1:isNew())
	setActive(findTF(slot2_1, "typeCircle"), slot4_1:isCircle())
	setActive(findTF(slot2_1, "finish"), slot9)
	setActive(findTF(slot2_1, "mask"), slot9)

	slot14 = slot2_1

	setActive(findTF(slot14, "complete"), not slot9 and slot10 and not slot11)
	setText(findTF(slot2_1, "desc/text"), shortenString(slot7, 10))

	if not slot8 or slot8 == 0 then
		slot8 = "attack"
	end

	setImageSprite(findTF(slot2_1, "icon/image"), LoadSprite(slot20_0, slot8))
	onButton(slot0_1, tf(slot2_1), function ()
		if slot0_1.selectItem then
			setActive(findTF(slot0_1.selectItem, "selected"), false)
		end

		setActive(findTF(slot2_1, "selected"), true)

		slot0_1.selectIndex = slot1_1
		slot0_1.selectItem = slot2_1
		slot0_1.selectTask = slot4_1

		slot0_1:updateDetail()
	end)

	if slot0_1.enterTaskId ~= nil and slot0_1.enterTaskId > 0 then
		if slot5 == slot0_1.enterTaskId then
			triggerButton(slot2_1)

			slot0_1.enterTaskId = nil
			slot0_1.scrollIndex = nil
		end
	elseif slot1_1 == 1 then
		triggerButton(slot2_1)

		slot0_1.scrollIndex = nil
	end
end

slot0_0.updateDetail = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15, slot17, slot18_1
	slot1 = slot0_1.showTasks[slot0_1.selectIndex]
	slot3 = slot1:getProgress()
	slot4 = slot1.target
	slot5 = pg.task_data_template[slot1.id]
	slot6 = slot1:isFinish()
	slot7 = slot1:isOver()
	slot8 = slot1:isCircle()
	slot9 = slot1:isSubmit()
	slot0_1.awards = slot5.award_display
	slot10 = slot5.desc
	slot11 = slot5.ryza_icon
	slot12 = slot1:getConfig("sub_type")

	if not slot11 or slot11 == 0 then
		slot11 = "attack"
	end

	if not slot9 and slot4 < slot3 then
		slot3 = slot4
	end

	setText(slot0_1.detailDescText, slot10)

	if not slot7 then
		setText(slot0_1.detaiProgressText, slot3 .. "/" .. slot4)
	else
		setText(slot0_1.detaiProgressText, "--/--")
	end

	setText(slot0_1.detailTitleText, slot5.name)
	setActive(slot0_1.detailBtnDetail, slot12 == 1006 and not slot6 and not slot7)

	slot15 = not slot7 and not slot6 and slot12 ~= 1006

	setActive(slot0_1.detailBtnGo, slot15)

	slot15 = not slot7 and slot6 and not slot9

	setActive(slot0_1.detailBtnGet, slot15)
	setActive(slot0_1.detailBtnSubmit, not slot7 and slot6 and slot9)
	setActive(slot0_1.detailActive, not slot7 and not slot6 and not slot8)
	setImageSprite(slot0_1.detailIcon, LoadSprite(slot20_0, slot11))

	if #slot0_1.iconTfs < #slot0_1.awards then
		slot13 = #slot0_1.awards - #slot0_1.iconTfs

		for slot17 = 1, slot13 do
			slot18_1 = tf(Instantiate(slot0_1.IconTpl))

			setParent(slot18_1, slot0_1.detailAwardContent)
			setActive(slot18_1, true)
			table.insert(slot0_1.iconTfs, slot18_1)
		end
	end

	for slot16 = 1, #slot0_1.iconTfs do
		if slot16 <= #slot0_1.awards then
			slot17 = slot0_1.awards[slot16]
			slot18_1 = {
				type = slot17[1],
				id = slot17[2],
				count = slot17[3]
			}

			updateDrop(slot0_1.iconTfs[slot16], slot18_1)
			onButton(slot0_1, slot0_1.iconTfs[slot16], function ()
				slot0_1:emit(BaseUI.ON_DROP, slot18_1)
			end, SFX_PANEL)
			setActive(slot0_1.iconTfs[slot16], true)
		else
			setActive(slot0_1.iconTfs[slot16], false)
		end
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:updateTask(true)
end

slot0_0.OnShowFlush = function(slot0)
	slot0:updateTask(true)
end

slot0_0.openSubmitPanel = function(slot0, slot1)
	setActive(slot0.submitPanel, true)

	slot2 = tonumber(slot1:getConfig("target_id_2"))

	updateDrop(slot0.subimtItem, {
		type = DROP_TYPE_RYZA_DROP,
		id = tonumber(slot2),
		count = slot1:getConfig("target_num")
	})
	setText(slot0.submitItemDesc, pg.activity_ryza_item[slot2].name)
end

slot0_0.willExit = function(slot0)
	local slot5
	slot0.exitFlag = true

	if slot0.leanTweens and #slot0.leanTweens > 0 then
		for slot4, slot5 in pairs(slot0.leanTweens) do
			if LeanTween.isTweening(slot5) then
				LeanTween.cancel(slot5)
			end
		end

		slot0.leanTweens = {}
	end

	for slot4 = 1, #slot0.allDisplayTask do
		slot5 = slot0.allDisplayTask[slot4]

		if slot5:isNew() then
			slot5:changeNew()
		end
	end

	ClearLScrollrect(slot0.scrollRect)
end

return slot0_0
