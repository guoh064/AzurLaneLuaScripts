local slot0, slot1_0, slot2_0
slot0 = class("SixYearUsTaskScene", import("view.base.BaseUI"))
slot1_0 = {
	{
		6,
		9004
	},
	{
		16,
		1006
	}
}
slot2_0 = 65011

slot0.getUIName = function(slot0)
	return "SixYearUsTaskPage"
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
		local slot4, slot5, slot6, slot7, slot9, slot11, slot12, slot13
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setText(slot2:Find("frame/desc"), slot3_2:getConfig("desc"))

			slot4, slot5 = slot0_1:getTaskProgress(slot3_2)
			slot6, slot7 = slot0_1:getTaskTarget(slot3_2)
			slot4 = math.min(slot4, slot6)

			setText(slot2:Find("frame/progress"), slot5 .. "/" .. slot7)

			slot2:Find("frame/slider"):GetComponent(typeof(Slider)).value = slot4 / slot6
			slot9 = slot2:Find("frame/awards")

			slot0_1:updateAwards(slot3_2:getConfig("award_display"), slot9, slot9:GetChild(0))

			slot11 = slot2:Find("frame/go_btn")
			slot12 = slot2:Find("frame/get_btn")
			slot13 = slot2:Find("frame/got_btn")

			if slot3_2:getTaskStatus() == 0 then
				setActive(slot11, true)
				setActive(slot12, false)
				setActive(slot13, false)
			elseif slot3_2:getTaskStatus() == 1 then
				setActive(slot11, false)
				setActive(slot12, true)
				setActive(slot13, false)
			elseif slot3_2:getTaskStatus() == 2 then
				setActive(slot11, false)
				setActive(slot12, false)
				setActive(slot13, true)
			end

			onButton(slot0_1, slot11, function ()
				slot0_1:emit(SixYearUsTaskMediator.ON_TASK_GO, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot12, function ()
				slot0_1:checkAwardOverFlow({
					slot3_2
				}, function ()
					slot0_1:emit(SixYearUsTaskMediator.ON_TASK_SUBMIT, slot3_2)
				end)
			end, SFX_PANEL)
		end
	end)
	slot0_1.UIlist:align(#slot1_1)

	if slot0_1.canGetAward then
		setActive(slot0_1.getBtn, true)
		onButton(slot0_1, slot0_1.getBtn, function ()
			local slot0
			slot0 = slot0_1

			slot0:checkAwardOverFlow(slot0_1.canGetTaskVOs, function ()
				slot0_1:emit(SixYearUsTaskMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.canGetTaskIds)
			end)
		end, SFX_PANEL)
	else
		setActive(slot0_1.getBtn, false)
		removeOnButton(slot0_1.getBtn)
	end
end

slot0.checkAwardOverFlow = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot10, slot13, slot16, slot17, slot14_1
	slot3 = {}
	slot4 = {}

	for slot8, slot9 in pairs(slot1) do
		for slot14_1, slot15 in ipairs(slot9:getConfig("award_display")) do
			slot16 = slot15
			slot17 = false

			for slot21, slot22 in pairs(slot4) do
				if slot22[1] == slot16[1] and slot22[2] == slot16[2] then
					slot17 = true
					slot22[3] = slot22[3] + slot16[3]

					break
				end
			end

			if not slot17 then
				table.insert(slot4, {
					slot16[1],
					slot16[2],
					slot16[3]
				})
			end
		end
	end

	slot5 = 0

	for slot9, slot10 in ipairs(slot4) do
		if slot10[2] == slot2_0 then
			slot5 = slot10[3]
		end
	end

	slot6, slot7 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN):IsOverGold(slot5)
	slot8 = nil

	if slot6 then
		slot8 = {
			id = slot2_0,
			type = DROP_TYPE_VITEM,
			count = "<color=#FF5C5CFF>" .. math.abs(slot7) .. "</color>"
		}
	end

	slot10 = getProxy(PlayerProxy):getRawData()
	slot13, slot14_1 = Task.StaticJudgeOverflow(slot10.gold, slot10.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot4)
	slot14_1 = slot14_1 or {}

	if slot8 then
		table.insert(slot14_1, slot8)
	end

	if slot13 or slot6 then
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("award_max_warning"),
				items = slot14_1,
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot3, slot2)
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
	local slot1, slot2
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.SIX_YEAR_US_TASK_ACT_ID)
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.SIX_YEAR_US_TASK_2_ACT_ID)
	slot0.taskVOs = {}

	if slot1 and not slot1:isEnd() then
		for slot7, slot8 in pairs(slot1:getConfig("config_data")) do
			table.insert(slot0.taskVOs, getProxy(TaskProxy):getTaskVO(slot8))
		end
	end

	if slot2 and not slot2:isEnd() then
		for slot7, slot8 in pairs(slot2:getConfig("config_data")) do
			table.insert(slot0.taskVOs, getProxy(TaskProxy):getTaskVO(slot8))
		end
	end
end

slot0.getTaskProgress = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1_0) do
		if slot6[1] == slot1:getConfig("type") and slot6[2] == slot1:getConfig("sub_type") then
			return slot1:getProgress() / 1000, string.format("%.2d", slot1:getProgress() / 1000)
		end
	end

	return slot1:getProgress(), tostring(slot1:getProgress())
end

slot0.getTaskTarget = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1_0) do
		if slot6[1] == slot1:getConfig("type") and slot6[2] == slot1:getConfig("sub_type") then
			return slot1:getConfig("target_num") / 1000, string.format("%.2d", slot1:getConfig("target_num") / 1000)
		end
	end

	return slot1:getConfig("target_num"), tostring(slot1:getConfig("target_num"))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
