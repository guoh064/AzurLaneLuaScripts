slot0 = class("MonopolyCar2024Page", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot0_1.startBtn = slot0_1._tf:Find("AD/start")
	slot0_1.leftCountTxt = slot0_1.startBtn:Find("Text"):GetComponent(typeof(Text))
	slot0_1.turnCntTxt = slot0_1._tf:Find("AD/turn"):GetComponent(typeof(Text))
	slot1 = slot0_1._tf:Find("AD/progress")
	slot0_1.progressTxt = slot1:GetComponent(typeof(Text))
	slot0_1.turnAwards = {
		slot0_1._tf:Find("AD/turn_awards/award_1"),
		slot0_1._tf:Find("AD/turn_awards/award_2"),
		slot0_1._tf:Find("AD/turn_awards/award_3")
	}
	slot0_1.turnGoBtn = slot0_1._tf:Find("AD/turn_awards/battle_btn")
	slot0_1.turnGetBtn = slot0_1._tf:Find("AD/turn_awards/get_btn")
	slot0_1.progressImage = slot0_1._tf:Find("AD/turn_awards/progress/bar")

	onButton(slot0_1, slot0_1.startBtn, function ()
		if not slot0_1.activity or slot0_1.activity:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		for slot3, slot4 in ipairs(slot0_1.turnAwards) do
			setActive(slot4:Find("mark/get"), false)
		end

		slot0_1:emit(ActivityMediator.GO_MONOPOLY2024, slot0_1.activity.id, function ()
			for slot3, slot4 in ipairs(slot0_1.turnAwards) do
				setActive(slot4:Find("mark/get"), true)
			end
		end)
	end, SFX_PANEL)

	slot0_1.taskGoBtn = slot0_1._tf:Find("AD/battle_btn")
	slot0_1.taskGetBtn = slot0_1._tf:Find("AD/get_btn")
	slot0_1.taskGotBtn = slot0_1._tf:Find("AD/got_btn")
	slot0_1.taskDesc = slot0_1._tf:Find("AD/Text"):GetComponent(typeof(Text))
	slot0_1.taskAward = slot0_1._tf:Find("AD/award")
	slot0_1.taskProgress = slot0_1._tf:Find("AD/taskProgress")
end

slot0.OnDataSetting = function(slot0)
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0)
	slot0:UpdateTurnAwards()
	slot0:UpdateTask()
end

slot0.UpdateTurnAwards = function(slot0_1)
	local slot2, slot3, slot4, slot8, slot10, slot11, slot12, slot13, slot15, slot16, slot1_1, slot9_1
	slot1_1 = slot0_1.activity
	slot2 = 3
	slot3 = (slot1_1.data1_list[3] or 1) - 1
	slot4 = slot1_1.data1_list[6]
	slot4 = slot4 or 0
	slot0_1.turnCntTxt.text = slot3 .. "/" .. slot2

	if (math.max(slot1_1.data2, 1) - 1) / #(slot1_1:getDataConfig("map") or {}) == 0 and slot3 > 0 then
		slot8 = 1
	end

	slot0_1.progressTxt.text = string.format("%.1f", slot8 * 100) .. "%"
	slot9_1 = slot4 + 1
	slot10 = slot1_1:getDataConfig("sum_lap_reward_show")

	for slot14, slot15 in ipairs(slot0_1.turnAwards) do
		local slot17_1
		slot16 = slot10[slot14]
		slot17_1 = Drop.New({
			type = slot16[1],
			id = slot16[2],
			count = slot16[3]
		})

		updateDrop(slot15:Find("mask"), slot17_1)
		onButton(slot0_1, slot15, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot17_1)
		end, SFX_PANEL)
		setActive(slot15:Find("mark"), slot14 == slot9_1)
		setActive(slot15:Find("got"), slot14 <= slot4)
	end

	slot11 = slot2 < slot9_1
	slot12 = slot9_1 <= slot3
	slot15 = not slot12 and not slot11

	setActive(slot0_1.turnGoBtn, slot15)
	setActive(slot0_1.turnGetBtn, slot12 and not slot11)

	slot13 = {
		0.183,
		0.587,
		1
	}

	if slot3 <= 0 then
		setFillAmount(slot0_1.progressImage, 0)
	else
		setFillAmount(slot0_1.progressImage, slot13[slot3] or 1)
	end

	slot0_1.leftCountTxt.text = i18n("MonopolyCar2024Game_total_num_tip", math.ceil((pg.TimeMgr.GetInstance():GetServerTime() - slot1_1.data1) / 86400) * slot1_1:getDataConfig("daily_time") + (slot1_1.data1_list[1] or 0) - (slot1_1.data1_list[2] or 0))

	onButton(slot0_1, slot0_1.turnGetBtn, function ()
		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1_1.id,
			arg1 = slot9_1,
			cmd = ActivityConst.MONOPOLY_OP_ROUND_AWD
		})
	end, SFX_PANEL)
end

slot0.UpdateTask = function(slot0_1)
	local slot2, slot3, slot4, slot7, slot9, slot10, slot11, slot12, slot13, slot15, slot16, slot5_1, slot8_1
	slot2 = getProxy(ActivityProxy):getActivityById(pg.activity_const.MONOPOLY_TASK_ACT_ID.act_id)

	if not slot2 or slot2:isEnd() then
		return
	end

	slot3 = slot2:getConfig("config_data")[1]
	slot4 = getProxy(TaskProxy)
	slot5_1 = slot4:getTaskById(slot3)

	if not slot5_1 then
		slot5_1 = slot4:getFinishTaskById(slot3)
		slot5_1 = slot5_1 or Task.New({
			id = slot3
		})
	end

	slot7 = slot5_1:getConfig("award_display")[1]
	slot8_1 = Drop.New({
		type = slot7[1],
		id = slot7[2],
		count = slot7[3]
	})

	updateDrop(slot0_1.taskAward:Find("mask"), slot8_1)
	onButton(slot0_1, slot0_1.taskAward, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot8_1)
	end, SFX_PANEL)

	slot9 = slot5_1:getConfig("target_num")

	if slot4:getTaskById(slot3) ~= nil then
		slot10 = math.min(slot5_1:getProgress(), slot9)
		slot15 = slot10

		setSlider(slot0_1.taskProgress, 0, slot9, slot15)

		slot11 = slot5_1:getConfig("desc")

		for slot15, slot16 in ipairs({
			slot10
		}) do
			slot11 = string.gsub(slot11, "$" .. slot15, slot16)
		end

		slot0_1.taskDesc.text = slot11
		slot12 = slot5_1:isFinish()
		slot13 = slot5_1:isReceive()
		slot16 = not slot12 and not slot13

		setActive(slot0_1.taskGoBtn, slot16)
		setActive(slot0_1.taskGetBtn, slot12 and not slot13)
		setActive(slot0_1.taskGotBtn, slot13)
	else
		slot10 = slot9
		slot15 = slot10

		setSlider(slot0_1.taskProgress, 0, slot9, slot15)

		slot11 = slot5_1:getConfig("desc")

		for slot15, slot16 in ipairs({
			slot10
		}) do
			slot11 = string.gsub(slot11, "$" .. slot15, slot16)
		end

		slot0_1.taskDesc.text = slot11

		setActive(slot0_1.taskGoBtn, false)
		setActive(slot0_1.taskGetBtn, false)
		setActive(slot0_1.taskGotBtn, true)
	end

	onButton(slot0_1, slot0_1.taskGetBtn, function ()
		local slot0
		slot0 = slot0_1

		slot0:emit(ActivityMediator.ON_TASK_SUBMIT, slot5_1, function (slot0)
			if slot0 then
				slot0_1:OnUpdateFlush()
			end
		end)
	end, SFX_PANEL)
end

slot0.OnHideFlush = function(slot0)
end

slot0.OnDestroy = function(slot0)
end

return slot0
