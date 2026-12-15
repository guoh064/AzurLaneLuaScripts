local slot0_0
slot0_0 = class("XiaobeiFaPage", import("...base.BaseActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.layer = slot0._tf:Find("layer")
	slot0.btn = slot0.layer:Find("btn")
	slot0.bonusList = slot0.layer:Find("bonus_list")
	slot0.progress = slot0.layer:Find("progress")
	slot0.progressTxt = slot0.layer:Find("progressText")
	slot0.phaseTxt = slot0.layer:Find("phase/Text")
	slot0.award = slot0.layer:Find("award")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.activity

	onButton(slot0_1, slot0_1.bonusList, function ()
		local slot2
		slot2 = getProxy(ActivityProxy)

		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtTaskAwardWindow, {
			tasklist = slot1_1:getConfig("config_data"),
			ptId = slot1_1:getConfig("config_client").pt_id,
			totalPt = slot2:getActivityById(slot1_1:getConfig("config_client").rank_act_id).data1
		})
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:flush_task_list_pt_xiaobeifa()
end

slot0_0.flush_task_list_pt_xiaobeifa = function(slot0)
	local slot1
	slot0:flush_task_list_pt()

	slot1 = slot0.activity
	slot2, slot3, slot4 = slot0:getDoingTask(slot1)

	if slot1:getConfig("config_client").main_task then
		slot0:setImportantProgress(slot1, slot0._tf:Find("progress_important"), slot4 and slot2 or slot2 - 1, slot1:getConfig("config_client").main_task, slot1:getConfig("config_data"))
	end
end

slot0_0.getDoingTask = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot11
	slot3 = getProxy(TaskProxy)
	slot4 = _.flatten(slot1:getConfig("config_data"))
	slot5, slot6 = nil

	if slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TASKS then
		for slot10 = #slot4, 1, -1 do
			slot11 = slot3:getFinishTaskById(slot4[slot10])

			if slot11 then
				if not slot6 then
					slot5 = slot4[slot10]
					slot6 = slot11
				end

				break
			end

			slot5 = slot4[slot10]
			slot6 = slot3:getTaskById(slot4[slot10])
		end
	else
		slot5, slot6 = getActivityTask(slot1)
	end

	if not slot2 then
		assert(slot6, "without taskVO " .. slot5 .. " from server")
	end

	return table.indexof(slot4, slot5), slot5, slot6
end

slot0_0.flush_task_list_pt = function(slot0_1)
	local slot1, slot3, slot4, slot7, slot8, slot10, slot5_1
	slot1 = slot0_1.activity
	slot3, slot4, slot5_1 = slot0_1:getDoingTask(slot1)
	slot7 = getProxy(ActivityProxy):getActivityById(slot1:getConfig("config_client").rank_act_id).data1

	setText(slot0_1.phaseTxt, slot3 .. "/" .. #_.flatten(slot1:getConfig("config_data")))

	if slot5_1 then
		local slot11_1
		slot8 = slot5_1:getConfig("target_num")

		setText(slot0_1.progressTxt, setColorStr(math.min(slot7, slot8), slot7 < slot8 and COLOR_RED or COLOR_GREEN) .. "/" .. slot8)
		setSlider(slot0_1.progress, 0, slot8, math.min(slot7, slot8))

		slot10 = slot5_1:getConfig("award_display")[1]
		slot11_1 = {
			type = slot10[1],
			id = slot10[2],
			count = slot10[3]
		}

		updateDrop(slot0_1.award, slot11_1)
		onButton(slot0_1, slot0_1.award, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot11_1)
		end, SFX_PANEL)

		slot0_1.btn:GetComponent(typeof(Image)).enabled = not slot5_1:isFinish()

		setActive(slot0_1.btn:Find("get"), slot5_1:isFinish() and not slot5_1:isReceive())
		setActive(slot0_1.btn:Find("achieved"), slot5_1:isReceive())
		onButton(slot0_1, slot0_1.btn, function ()
			if not slot5_1:isFinish() then
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot5_1)
			else
				if not slot0_1:TaskSubmitCheck(slot5_1) then
					return
				end

				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot5_1)
			end
		end, SFX_PANEL)
		setButtonEnabled(slot0_1.btn, not slot5_1:isReceive())
	end
end

slot0_0.TaskSubmitCheck = function(slot0, slot1)
	if slot0_0.checkList[slot1.id] then
		for slot6, slot7 in ipairs(getProxy(BayProxy):getShips()) do
			if slot7:getGroupId() == slot0_0.checkList[slot1.id] and slot7:isActivityNpc() then
				return true
			end
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("task_submitTask_error_client"))

		return false
	end

	return true
end

slot0_0.setImportantProgress = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9, slot12, slot13, slot14, slot25, slot26, slot27
	slot6 = slot2:Find("award_display")
	slot7 = slot2:Find("important_task_tpl")
	slot8 = getProxy(TaskProxy)
	slot9 = pg.task_data_template[slot5[#slot5]].target_num

	setSlider(slot2, 0, slot9, getProxy(ActivityProxy):getActivityById(slot1:getConfig("config_client").rank_act_id).data1)

	slot12 = nil
	slot13 = slot6:GetComponent(typeof(RectTransform)).rect.width
	slot14 = nil

	removeAllChildren(slot6)
	setActive(slot7, false)

	for slot18, slot19 in ipairs(slot4) do
		for slot23, slot24 in ipairs(slot5) do
			if slot19 == slot24 then
				local slot28_1
				slot14 = Instantiate(slot7)

				SetParent(slot14, slot6)
				setActive(slot14, true)
				setAnchoredPosition(slot14, {
					x = pg.task_data_template[slot5[slot23]].target_num / slot9 * slot13
				})

				slot25 = pg.task_data_template[slot19]
				slot26 = slot25.award_display[1]
				slot27 = slot14:Find("award")
				slot28_1 = {
					type = slot26[1],
					id = slot26[2],
					count = slot26[3]
				}

				updateDrop(slot27, slot28_1)
				onButton(slot0_1, slot27, function ()
					slot0_1:emit(BaseUI.ON_DROP, slot28_1)
				end, SFX_PANEL)
				setText(slot14:Find("Text"), slot25.target_num)
				setActive(slot27:Find("mask"), slot23 <= slot3)

				break
			end
		end
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
