slot0 = class("RapidSeasideMonopolyPage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1, slot4
	slot0_1.startBtn = slot0_1._tf:Find("AD/start")
	slot0_1.leftCountTxt = slot0_1.startBtn:Find("Text"):GetComponent(typeof(Text))
	slot0_1.turnTxt = slot0_1._tf:Find("AD/loop_cnt/turn"):GetComponent(typeof(Text))
	slot0_1.turnCntTxt = slot0_1._tf:Find("AD/loop_cnt/turn_cnt"):GetComponent(typeof(Text))
	slot0_1.progressTxt = slot0_1._tf:Find("AD/loop_cnt/progress"):GetComponent(typeof(Text))
	slot1 = slot0_1._tf:Find("AD/loop_cnt/progress_cnt")
	slot0_1.progressCntTxt = slot1:GetComponent(typeof(Text))
	slot0_1.turnAwards = {
		slot0_1._tf:Find("AD/turn_awards/award_1"),
		slot0_1._tf:Find("AD/turn_awards/award_2"),
		slot0_1._tf:Find("AD/turn_awards/award_3")
	}
	slot0_1.turnGetBtn = slot0_1._tf:Find("AD/turn_awards/get_btn")
	slot0_1.turnGotBtn = slot0_1._tf:Find("AD/turn_awards/got_btn")
	slot0_1.progressImage = slot0_1._tf:Find("AD/turn_awards/progress/bar")
	slot0_1.title = slot0_1._tf:Find("AD/RapidSeasideTitle Variant/Main/title")
	slot0_1._paintingParticles = slot0_1._tf:Find("AD/RapidSeasideTitle Variant/Main/title/title_2/Particle System")
	slot4 = ParticleSystem
	slot0_1._paintingParticleSystem = slot0_1._paintingParticles:GetComponent(typeof(slot4))
	slot0_1.btnManual = slot0_1._tf:Find("TopPage/top/manual")
	slot0_1.Txtmanual = slot0_1.btnManual:Find("Text")
	slot0_1.redMalPoint = slot0_1.btnManual:Find("tip")

	for slot4, slot5 in ipairs(slot0_1.turnAwards) do
		setActive(slot5:Find("can_get_mask"), false)
	end

	onButton(slot0_1, slot0_1.startBtn, function ()
		if not slot0_1.activity or slot0_1.activity:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		setActive(slot0_1.title, false)
		slot0_1._paintingParticleSystem:Stop(true)
		slot0_1:emit(ActivityMediator.GO_MONOPOLY2026, slot0_1.activity.id, function ()
			setActive(slot0_1.title, true)
			slot0_1._paintingParticleSystem:Play()
			slot0_1:OnUpdateFlush()
		end)
	end, SFX_PANEL)

	slot0_1.taskGoBtn = slot0_1._tf:Find("AD/loop_progress/go_btn")
	slot0_1.taskGetBtn = slot0_1._tf:Find("AD/loop_progress/get_btn")
	slot0_1.taskGotBtn = slot0_1._tf:Find("AD/loop_progress/got_btn")
	slot0_1.taskDesc = slot0_1._tf:Find("AD/loop_progress/Text"):GetComponent(typeof(Text))
	slot0_1.taskAward = slot0_1._tf:Find("AD/loop_progress/award")
	slot0_1.taskProgress = slot0_1._tf:Find("AD/loop_progress/taskProgress")
end

slot0.OnDataSetting = function(slot0)
end

slot0.OnFirstFlush = function(slot0_1)
	for slot4, slot5 in ipairs(slot0_1.turnAwards) do
		setText(slot5:Find("bg_lock/Text"), i18n("RapidSeasideMonopolyPage_award_loop" .. slot4))
		setText(slot5:Find("bg_unlock/Text"), i18n("RapidSeasideMonopolyPage_award_loop" .. slot4))
	end

	onButton(slot0_1, slot0_1.btnManual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = RapidSeasideMedalAlbumView
		}))
	end, SFX_PANEL)
	setText(slot0_1.Txtmanual, i18n("anniversary_nine_main_page"))
	slot0_1:UpdateRed()
end

slot0.OnUpdateFlush = function(slot0)
	slot0:UpdateTurnAwards()
	slot0:UpdateTask()
	slot0:UpdateRed()
end

slot0.UpdateTurnAwards = function(slot0_1)
	local slot2, slot3, slot5, slot6, slot10, slot11, slot12, slot19, slot21, slot22, slot1_1, slot13_1
	slot1_1 = slot0_1.activity
	slot2 = "MONOPOLY_AWARD_LIST"
	slot3 = pg.gameset[slot2] and pg.gameset[slot2].description
	slot3 = slot3 or {
		3,
		6,
		9
	}
	slot5 = (slot1_1.data1_list[3] or 1) - 1
	slot6 = slot1_1.data1_list[6]
	slot6 = slot6 or 0
	slot0_1.turnTxt.text = i18n("RapidSeasideMonopolyPage_turn_cnt_tip")
	slot0_1.turnCntTxt.text = slot5 .. "/" .. slot3[3]

	if (math.max(slot1_1.data2, 1) - 1) / #(slot1_1:getDataConfig("map") or {}) == 0 and slot5 > 0 then
		slot10 = 1
	end

	slot0_1.progressTxt.text = i18n("RapidSeasideMonopolyPage_progress_tip")
	slot0_1.progressCntTxt.text = string.format("%.1f", slot10 * 100) .. "%"
	slot11 = slot1_1:getDataConfig("sum_lap_reward_show")
	slot12 = false
	slot13_1 = 0

	for slot17, slot18 in ipairs(slot0_1.turnAwards) do
		local slot20_1
		slot19 = slot11[slot17]
		slot20_1 = Drop.New({
			type = slot19[1],
			id = slot19[2],
			count = slot19[3]
		})
		slot21 = slot3[slot17]
		slot22 = slot21 <= slot5 and slot6 < slot21

		updateDrop(slot18:Find("mask"), slot20_1)
		onButton(slot0_1, slot18, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot20_1)
		end, SFX_PANEL)
		setActive(slot18:Find("got"), slot21 <= slot6)
		setActive(slot18:Find("bg_lock"), slot21 <= slot5)
		setActive(slot18:Find("bg_unlock"), slot5 < slot21)

		if slot13_1 == 0 and slot22 then
			slot13_1 = slot21
		end

		setActive(slot18:Find("can_get_mask"), slot22)

		slot12 = slot12 or slot22
	end

	setActive(slot0_1.turnGotBtn, not slot12)
	setActive(slot0_1.turnGetBtn, slot12)

	slot0_1.leftCountTxt.text = i18n("MonopolyCar2024Game_total_num_tip", math.ceil((pg.TimeMgr.GetInstance():GetServerTime() - slot1_1.data1) / 86400) * slot1_1:getDataConfig("daily_time") + (slot1_1.data1_list[1] or 0) - (slot1_1.data1_list[2] or 0))

	onButton(slot0_1, slot0_1.turnGetBtn, function ()
		pg.m02:sendNotification(GAME.MONOPOLY_OP, {
			activity_id = slot1_1.id,
			arg1 = slot13_1,
			cmd = ActivityConst.MONOPOLY_OP_ROUND_AWD
		})
	end, SFX_PANEL)
end

slot0.UpdateTask = function(slot0_1)
	local slot2, slot3, slot6, slot8, slot9, slot10, slot11, slot12, slot14, slot15, slot4_1, slot7_1
	slot2 = pg.activity_template[pg.activity_template[slot0_1.activity.id].config_data[1]].config_data[1]
	slot3 = getProxy(TaskProxy)
	slot4_1 = slot3:getTaskById(slot2)

	if not slot4_1 then
		slot4_1 = slot3:getFinishTaskById(slot2)
		slot4_1 = slot4_1 or Task.New({
			id = slot2
		})
	end

	slot6 = slot4_1:getConfig("award_display")[1]
	slot7_1 = Drop.New({
		type = slot6[1],
		id = slot6[2],
		count = slot6[3]
	})

	updateDrop(slot0_1.taskAward:Find("mask"), slot7_1)
	onButton(slot0_1, slot0_1.taskAward, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot4_1:getConfig("target_num")

	if slot3:getTaskById(slot2) ~= nil then
		slot9 = math.min(slot4_1:getProgress(), slot8)
		slot14 = slot9

		setSlider(slot0_1.taskProgress, 0, slot8, slot14)

		slot10 = slot4_1:getConfig("desc")

		for slot14, slot15 in ipairs({
			slot9
		}) do
			slot10 = string.gsub(slot10, "$" .. slot14, slot15)
		end

		slot0_1.taskDesc.text = slot10
		slot11 = slot4_1:isFinish()
		slot12 = slot4_1:isReceive()
		slot15 = not slot11 and not slot12

		setActive(slot0_1.taskGoBtn, slot15)
		setActive(slot0_1.taskGetBtn, slot11 and not slot12)
		setActive(slot0_1.taskGotBtn, slot12)
	else
		slot9 = slot8
		slot14 = slot9

		setSlider(slot0_1.taskProgress, 0, slot8, slot14)

		slot10 = slot4_1:getConfig("desc")

		for slot14, slot15 in ipairs({
			slot9
		}) do
			slot10 = string.gsub(slot10, "$" .. slot14, slot15)
		end

		slot0_1.taskDesc.text = slot10

		setActive(slot0_1.taskGoBtn, false)
		setActive(slot0_1.taskGetBtn, false)
		setActive(slot0_1.taskGotBtn, true)
	end

	onButton(slot0_1, slot0_1.taskGetBtn, function ()
		local slot0
		slot0 = slot0_1

		slot0:emit(ActivityMediator.ON_TASK_SUBMIT, slot4_1, function (slot0)
			if slot0 then
				slot0_1:OnUpdateFlush()
			end
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskGoBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0.UpdateRed = function(slot0)
	local slot1
	slot1 = pg.activity_template[slot0.activity.id].config_client

	if slot1.is_showMedal then
		setActive(slot0.redMalPoint, ActivityMedalGroup.showTip(slot1.medal_group_id))
	end
end

slot0.OnHideFlush = function(slot0)
end

slot0.OnDestroy = function(slot0)
end

return slot0
