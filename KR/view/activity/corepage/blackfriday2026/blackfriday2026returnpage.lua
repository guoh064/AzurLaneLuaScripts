slot0 = class("BlackFriday2026ReturnPage", import("view.activity.CorePage.CoreLoginTemplatePage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.endAward = slot0.bg:Find("rule/item")
	slot0.taskProgress = slot0.bg:Find("rule/taskProgress")
	slot0.endGetBtn = slot0.bg:Find("rule/btn_get")
	slot0.endGotBtn = slot0.bg:Find("rule/btn_got")
	slot0.task = slot0.bg:Find("task")
	slot0.taskTouch = slot0.task:Find("bg")
	slot0.taskAward = slot0.task:Find("item")
	slot0.dayTF = slot0.task:Find("day")
	slot0.taskWindow = BlackFriday2026ReturnTaskWindow.New(slot0._tf, slot0.event)
end

slot0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_client").unlock_task

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.taskTouch, function ()
		slot0_1.taskWindow:ExecuteAction("Show", slot0_1.activity)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endGetBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.activity:getConfig("config_client").extra_task
		slot1 = slot0_1.taskProxy:getTaskById(slot0)
		slot1 = slot1 or slot0_1.taskProxy:getFinishTaskById(slot0)

		if slot1 and slot1:getTaskStatus() == 1 then
			slot0_1:SubmitTaskWithCheck(slot1)
		end
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot4
	slot0.nday = slot0:getTaskIdx(slot0.activity)
	slot1 = "#009BBC"
	slot2 = "#000000"
	slot4 = slot0.nday
	slot5 = #slot0.taskGroup

	if slot0:GetDayTaskVo(slot0.nday):getTaskStatus() ~= 2 then
		slot4 = slot4 - 1
	end

	setText(slot0.taskProgress, setColorStr(slot4, slot1) .. setColorStr("/" .. slot5, slot2))
	setText(slot0.dayTF, slot0.nday .. "/" .. slot5)
	slot0:UpdateTask()
	slot0:UpdateEndAward()

	if slot0.taskWindow:isShowing() then
		slot0.taskWindow:ExecuteAction("Show", slot0.activity)
	end
end

slot0.UpdateTask = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot1_1
	slot0_1:InitAward(slot0_1.taskAward, slot0_1.nday)

	slot1_1 = slot0_1:GetDayTaskVo(slot0_1.nday)
	slot2 = slot1_1:getProgress()
	slot3 = slot1_1:getConfig("target_num")

	setText(slot0_1.task:Find("description"), slot1_1:getConfig("desc"))
	setText(slot0_1.task:Find("progressText"), slot2 .. "/" .. slot3)
	setSlider(slot0_1.task:Find("progress"), 0, slot3, slot2)

	slot4 = slot0_1.task:Find("go_btn")
	slot5 = slot0_1.task:Find("get_btn")
	slot6 = slot0_1.task:Find("got_btn")
	slot7 = slot1_1:getTaskStatus()

	setActive(slot4, slot7 == 0)
	setActive(slot5, slot7 == 1)
	setActive(slot6, slot7 == 2)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot5, function ()
		slot0_1:SubmitTaskWithCheck(slot1_1)
	end, SFX_PANEL)
end

slot0.SubmitTaskWithCheck = function(slot0_1, slot1_1)
	local slot7, slot8, slot9, slot14, slot2_1, slot3_1, slot4_1, slot6_1
	slot2_1 = {}
	slot3_1 = slot1_1:getConfig("award_display")
	slot4_1 = getProxy(PlayerProxy):getRawData()
	slot6_1 = LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1])

	slot7 = function()
		local slot0, slot1_2
		slot0, slot1_2 = Task.StaticJudgeOverflow(slot4_1.gold, slot4_1.oil, slot6_1, true, true, slot3_1)

		if slot0 then
			table.insert(slot2_1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot1_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot2_1, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot1_1)
		end)
	end

	slot8 = false

	for slot12, slot13 in ipairs(slot3_1) do
		slot14 = Drop.Create(slot13)

		if slot14.type == DROP_TYPE_VITEM and slot14.id == 69985 then
			slot8 = true

			break
		end
	end

	if slot8 then
		slot9 = pg.MsgboxMgr.GetInstance()

		slot9:ShowMsgBox({
			content = i18n("shop_new_coupon_tip3"),
			onYes = slot7
		})
	else
		slot7()
	end
end

slot0.UpdateEndAward = function(slot0_1)
	local slot1, slot2, slot3, slot4_1
	slot1 = slot0_1.activity:getConfig("config_client").extra_task
	slot2 = slot0_1.taskProxy:getTaskById(slot1)
	slot2 = slot2 or slot0_1.taskProxy:getFinishTaskById(slot1)

	if slot2 == nil then
		warning("未获取到活动数据")

		return
	end

	slot3 = slot2:getTaskStatus()

	setActive(slot0_1.endGetBtn, slot3 == 1)
	setActive(slot0_1.endGotBtn, slot3 == 2)

	slot4_1 = Drop.Create(slot2:getConfig("award_display")[1])

	updateDrop(slot0_1.endAward, slot4_1)
	onButton(slot0_1, slot0_1.endAward, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0.InitAward = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0_1:GetDayTaskVo(slot2)
	slot4_1 = Drop.Create(slot3:getConfig("award_display")[1])

	updateDrop(slot1, slot4_1)
	onButton(slot0_1, slot1, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0.GetDayTaskVo = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.taskGroup[slot1][1]
	slot3 = slot0.taskProxy:getTaskById(slot2)
	slot3 = slot3 or slot0.taskProxy:getFinishTaskById(slot2)

	assert(slot3, "without this task by id: " .. slot2)

	return slot3
end

slot0.getTaskIdx = function(slot0, slot1)
	local slot4, slot5
	slot2 = 1
	slot4 = #slot0.taskGroup
	slot5 = math.min(slot1:getNDay(), slot4)
	slot6 = true

	for slot10 = 1, slot5 do
		if not slot6 then
			break
		end

		slot2 = slot10

		if slot10 < slot5 then
			for slot14, slot15 in ipairs(slot0.taskGroup[slot10]) do
				if not slot0:isTaskFinished(slot15) then
					slot6 = false

					break
				end
			end
		end
	end

	return math.min(slot2, slot4)
end

slot0.isTaskFinished = function(slot0, slot1)
	local slot2, slot3
	if not slot0.taskProxy then
		slot0.taskProxy = getProxy(TaskProxy)
	end

	slot2 = slot0.taskProxy
	slot3 = slot2
	slot2 = slot2.getTaskById(slot3, slot1)

	if not slot2 then
		slot2 = slot0.taskProxy
		slot3 = slot2
		slot2 = slot2.getFinishTaskById(slot3, slot1)
	end

	return slot2 and slot2:getTaskStatus() == 2
end

slot0.OnHideFlush = function(slot0)
	if slot0.taskWindow:isShowing() then
		slot0.taskWindow:Hide()
	end
end

slot0.OnDestroy = function(slot0)
	if slot0.taskWindow then
		slot0.taskWindow:Hide()
		slot0.taskWindow:Destroy()

		slot0.taskWindow = nil
	end
end

return slot0
