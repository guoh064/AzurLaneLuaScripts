slot0 = class("ChildishnessSchoolTaskPage", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ChildishnessSchoolTaskPage"
end

slot0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.scrollPanel = slot0._tf:Find("window/panel")
	slot0.UIlist = UIItemList.New(slot0._tf:Find("window/panel/list"), slot0._tf:Find("window/panel/list/Tasktpl"))
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.getBtn = slot0._tf:Find("window/btn_get")
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1.anim:Play("anim_kinder_schoolPT_out")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1.anim:Play("anim_kinder_schoolPT_out")
	end, SFX_PANEL)
	slot0_1:Show()

	slot0_1.anim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1.anim:GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:closeView()
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.Show = function(slot0)
	slot0:UpdateTaskData()

	slot0.canGetTaskVOs = {}
	slot0.canGetTaskIds = {}

	slot0:sort(slot0.taskVOs)
	slot0:UpdateList(slot0.taskVOs)
	Canvas.ForceUpdateCanvases()
end

slot0.sort = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot0.canGetAward = false

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 1 then
			table.insert(slot2, slot7)
			table.insert(slot0.canGetTaskVOs, slot7)
			table.insert(slot0.canGetTaskIds, slot7.id)

			slot0.canGetAward = true
		end
	end

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 0 then
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 2 then
			table.insert(slot2, slot7)
		end
	end

	slot0.taskVOs = slot2
end

slot0.UpdateList = function(slot0_1, slot1_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setText(slot2:Find("frame/desc"), slot3_2:getConfig("desc"))

			slot5 = slot3_2:getConfig("target_num")
			slot4 = math.min(slot3_2:getProgress(), slot5)

			setText(slot2:Find("frame/progress"), slot4 .. "/" .. slot5)

			slot2:Find("frame/slider"):GetComponent(typeof(Slider)).value = slot4 / slot5
			slot7 = slot2:Find("frame/awards")

			slot0_1:updateAwards(slot3_2:getConfig("award_display"), slot7, slot7:GetChild(0))

			slot9 = slot2:Find("frame/go_btn")
			slot10 = slot2:Find("frame/get_btn")
			slot11 = slot2:Find("frame/got_btn")

			if slot3_2:getTaskStatus() == 0 then
				setActive(slot9, true)
				setActive(slot10, false)
				setActive(slot11, false)
			elseif slot3_2:getTaskStatus() == 1 then
				setActive(slot9, false)
				setActive(slot10, true)
				setActive(slot11, false)
			elseif slot3_2:getTaskStatus() == 2 then
				setActive(slot9, false)
				setActive(slot10, false)
				setActive(slot11, true)
			end

			onButton(slot0_1, slot9, function ()
				slot0_1:emit(ChildishnessSchoolTaskMediator.ON_TASK_GO, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot10, function ()
				slot0_1:emit(ChildishnessSchoolTaskMediator.ON_TASK_SUBMIT, slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.UIlist:align(#slot1_1)

	if slot0_1.canGetAward then
		setActive(slot0_1.getBtn, true)
		onButton(slot0_1, slot0_1.getBtn, function ()
			local slot0, slot1, slot3, slot6, slot13, slot14, slot7_2
			slot0 = {}
			slot1 = {}

			for slot5, slot6 in pairs(slot0_1.canGetTaskVOs) do
				for slot11, slot12 in ipairs(slot6:getConfig("award_display")) do
					slot13 = slot12
					slot14 = false

					for slot18, slot19 in pairs(slot1) do
						if slot19[1] == slot13[1] and slot19[2] == slot13[2] then
							slot14 = true
							slot19[3] = slot19[3] + slot13[3]

							break
						end
					end

					if not slot14 then
						table.insert(slot1, slot13)
					end
				end
			end

			slot3 = getProxy(PlayerProxy):getRawData()
			slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot1)

			if slot6 then
				table.insert(slot0, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("award_max_warning"),
						items = slot7_2,
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot0, function ()
				slot0_1:emit(ChildishnessSchoolTaskMediator.ON_TASK_SUBMIT_ONESTEP, ActivityConst.ALVIT_TASK_ACT_ID, slot0_1.canGetTaskIds)
			end)
		end, SFX_PANEL)
	else
		setActive(slot0_1.getBtn, false)
		removeOnButton(slot0_1.getBtn)
	end
end

slot0.updateAwards = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12
	slot4 = _.slice(slot1, 1, 3)
	slot5 = slot2.childCount

	for slot9 = slot5, #slot4 - 1 do
		cloneTplTo(slot3, slot2)
	end

	slot5 = slot2.childCount

	for slot9 = 1, slot5 do
		slot10 = slot2:GetChild(slot9 - 1)
		slot11 = slot9 <= #slot4

		setActive(slot10, slot11)

		if slot11 then
			local slot13_1
			slot12 = slot4[slot9]
			slot13_1 = {
				type = slot12[1],
				id = slot12[2],
				count = slot12[3]
			}

			updateDrop(slot10:Find("mask"), slot13_1)

			if slot13_1.type == DROP_TYPE_EQUIPMENT_SKIN then
				setActive(slot10:Find("specialFrame"), true)
			else
				setActive(slot10:Find("specialFrame"), false)
			end

			onButton(slot0_1, slot10, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)
		end
	end
end

slot0.UpdateTaskData = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_TASK_ACT_ID)
	slot0.taskVOs = {}

	for slot6, slot7 in pairs(slot1:getConfig("config_data")) do
		table.insert(slot0.taskVOs, getProxy(TaskProxy):getTaskVO(slot7))
	end
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
