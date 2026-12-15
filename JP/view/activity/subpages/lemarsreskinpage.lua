local slot0_0
slot0_0 = class("LeMarsReSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.displayBtn = slot0.bg:Find("display_btn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.displayBtn, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot9, slot16
		slot0 = {}
		slot1 = {}
		slot2 = slot0_1.taskGroup[slot0_1.nday][1]
		slot3 = slot0_1.taskProxy:getTaskById(slot2)
		slot3 = slot3 or slot0_1.taskProxy:getFinishTaskById(slot2)
		slot4 = slot3:getProgress()
		slot5 = slot0_1.nday
		slot9 = "config_data"

		for slot9, slot10 in ipairs(slot0_1.activity:getConfig(slot9)) do
			for slot14, slot15 in ipairs(slot10) do
				slot16 = pg.task_data_template[slot15]

				if slot16 and slot16.award_display and slot16.award_display[1] then
					table.insert(slot0, slot16.award_display[1])
					table.insert(slot1, slot16.target_num)
				end
			end
		end

		if slot3:getTaskStatus() ~= 2 then
			slot5 = slot5 - 1
		end

		slot0_1:emit(ActivityMediator.ON_AWARD_WINDOW, slot0, slot5, {
			i18n("LeMarsReSkinPage_reward_target"),
			i18n("LeMarsReSkinPage_reward_title")
		}, {
			targetList = slot1,
			nowGet = slot4
		})
	end, SFX_PANEL)
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot6_1, slot7_1
	slot3 = slot1 + 1
	slot4 = slot2:Find("award")
	slot5 = slot0_1.taskGroup[slot0_1.nday][1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7_1 = Drop.Create(slot6_1:getConfig("award_display")[1])

	updateDrop(slot4, slot7_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot6_1:getProgress()
	slot9 = slot6_1:getConfig("target_num")

	setScrollText(slot2:Find("mask/description"), slot6_1:getConfig("desc"))

	slot10, slot11 = slot0_1:GetProgressColor()

	setText(slot2:Find("progress"), (slot10 and setColorStr(slot8, slot10) or slot8) .. (slot11 and setColorStr("/" .. slot9, slot11) or "/" .. slot9))
	setSlider(slot2:Find("slider"), 0, slot9, slot8)

	slot12 = slot2:Find("go_btn")
	slot13 = slot2:Find("get_btn")
	slot14 = slot2:Find("got_btn")
	slot15 = slot6_1:getTaskStatus()

	setActive(slot12, slot15 == 0)
	setActive(slot13, slot15 == 1)
	setActive(slot14, slot15 == 2)
	onButton(slot0_1, slot12, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot13, function ()
		local slot0, slot3, slot6, slot7_2
		slot0 = {}
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot6_1:getConfig("award_display"))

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
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_1)
		end)
	end, SFX_PANEL)
end

slot0_0.GetProgressColor = function(slot0)
	return "#1EA2ACFF", "#3DCCD7"
end

return slot0_0
