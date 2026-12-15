slot0 = class("TwoPointFiveKillPage", import("..CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.rtTask = slot0.bg:Find("task")
	slot0.step = slot0.rtTask:Find("step")
	slot0.nowday = slot0.step:Find("nowday")
	slot0.aimday = slot0.step:Find("aimday")
	slot0.progress = slot0.rtTask:Find("progress")
	slot0.slider = slot0.progress:Find("slider")
	slot0.awardTF = slot0.progress:Find("award")
	slot0.progressStep = slot0.progress:Find("step")
	slot0.progressRule = slot0.progress:Find("rule")
	slot0.BtnGroup = slot0.rtTask:Find("BtnGroup")
	slot0.displayBtn = slot0.BtnGroup:Find("Check_btn")
	slot0.battleBtn = slot0.BtnGroup:Find("battle_btn")
	slot0.getBtn = slot0.BtnGroup:Find("get_btn")
	slot0.gotBtn = slot0.BtnGroup:Find("got_btn")
end

slot0.OnDataSetting = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0.InitBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.displayBtn, function ()
		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
			blur = true,
			type = slot0_1.ptData.type,
			dropList = slot0_1.ptData.dropList,
			targets = slot0_1.ptData.targets,
			level = slot0_1.ptData.level,
			count = slot0_1.ptData.count,
			resId = slot0_1.ptData.resId,
			unlockStamps = slot0_1.ptData:GetDayUnlockStamps()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.GO_Activity_level)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot3, slot6, slot7_2
		slot0 = {}
		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
			{
				slot1.type,
				slot1.id,
				slot1.count
			}
		})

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
			local slot0, slot1
			slot0, slot1 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot1
			})
		end)
	end, SFX_PANEL)
end

slot0.OnFirstFlush = function(slot0)
	slot0:InitBtn()
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot12, slot10_1
	setText(slot0_1.progressRule, i18n("nier_core_task_desc"))

	slot1, slot2, slot3 = slot0_1.ptData:GetLevelProgress()

	setText(slot0_1.nowday, string.format("%s", slot1))
	setText(slot0_1.aimday, string.format("/%s", slot2))

	slot4, slot12, slot6 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progressStep, string.format("%s<color=#bdbad1>/%s</color>", slot6 >= 1 and setColorStr(slot4, COLOR_GREEN) or slot4, slot12))
	setSlider(slot0_1.slider, 0, 1, slot6)

	slot7 = slot0_1.ptData:CanGetAward()
	slot8 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot7 and slot8)
	setActive(slot0_1.getBtn, slot7)
	setActive(slot0_1.gotBtn, not slot8)

	slot10_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot10_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot10_1)
	end, SFX_PANEL)
	slot0_1:PlayStory()
end

slot0.PlayStory = function(slot0)
	local slot1, slot3, slot4
	slot1 = 3

	if slot0.ptData:GetLevel() < slot1 then
		return
	end

	slot3 = checkExist(slot0.activity:getConfig("config_client").story, {
		slot1
	}, {
		1
	})
	slot4 = pg.NewStoryMgr.GetInstance()

	if slot3 and not slot4:IsPlayed(slot3) then
		slot4:Play(slot3)
	end
end

slot0.OnDestroy = function(slot0)
end

slot0.GetWorldPtData = function(slot0, slot1)
	if slot1 <= pg.TimeMgr.GetInstance():GetServerTime() - (ActivityMainScene.Data2Time or 0) then
		ActivityMainScene.Data2Time = pg.TimeMgr.GetInstance():GetServerTime()

		slot0:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 2,
			activity_id = slot0.ptData:GetId()
		})
	end
end

return slot0
