local slot0_0
slot0_0 = class("HelenaPTPage", import("view.activity.CorePage.CoreActivityPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.task_bg = slot0.bg:Find("task_bg")
	slot0.slider = slot0.task_bg:Find("slider")
	slot0.step = slot0.task_bg:Find("step")
	slot0.progres = slot0.task_bg:Find("progres")
	slot0.displayBtn = slot0.task_bg:Find("display_btn")
	slot0.awardTF = slot0.task_bg:Find("award")
	slot0.battleBtn = slot0.task_bg:Find("battle_btn")
	slot0.getBtn = slot0.task_bg:Find("get_btn")
	slot0.gotBtn = slot0.task_bg:Find("got_btn")
	slot0.skinBtn = slot0.bg:Find("skinbtn")
	slot0.scenario = HelenaScenarioPage.New(slot0._tf, slot0.event)

	slot0.scenario:SetCoreStoryPage(slot0)
	slot0.scenario:RegisterView(slot0.coreActivityUI)

	slot0.loader = AutoLoader.New()
	slot0.mapGroup = {}
	slot0.currentBG = nil

	setText(slot0.task_bg:Find("Text"), i18n("Outpost_20250904_Progress"))
	setText(slot0.task_bg:Find("display_btn/Text"), i18n("other_world_temple_award"))
end

slot0_0.OnDataSetting = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0_0.OnShowFlush = function(slot0)
	slot0_0.super.OnShowFlush(slot0)

	if slot0.contextData.activeScenario then
		triggerButton(slot0.skinBtn)
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.displayBtn, function ()
		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
			blur = true,
			type = slot0_1.ptData.type,
			dropList = slot0_1.ptData.dropList,
			targets = slot0_1.ptData.targets,
			level = slot0_1.ptData.level,
			count = slot0_1.ptData.count,
			resDrop = slot0_1.ptData:GetRes(),
			unlockStamps = slot0_1.ptData:GetDayUnlockStamps()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:GetAllAward()
	end, SFX_PANEL)
	slot0_1:OnAddUI()
	slot0_1:OnUpdateFlush()
end

slot0_0.OnAddUI = function(slot0_1)
	onButton(slot0_1, slot0_1.skinBtn, function ()
		slot0_1.scenario:Load()
		slot0_1.scenario:SetActivity(slot0_1.activity)
		slot0_1.scenario:UpdateStoryTask()
		slot0_1.scenario:ActionInvoke("UpdateView")
		slot0_1:ShowScenarioLayer(true)
	end, SFX_PANEL)
	setActive(slot0_1.skinBtn:Find("red"), slot0_1.scenario:IsShowRed(slot0_1.activity))
end

slot0_0.SwitchBG = function(slot0_1, slot1, slot2, slot3)
	local slot4
	if not slot1 or #slot1 <= 0 then
		existCall(slot2)

		return
	elseif slot3 then
		-- Nothing
	elseif table.equal(slot0_1.currentBG, slot1) then
		return
	end

	slot0_1.currentBG = slot1

	for slot7, slot8 in ipairs(slot0_1.mapGroup) do
		slot0_1.loader:ClearRequest(slot8)
	end

	table.clear(slot0_1.mapGroup)

	slot4 = slot0_1.loader

	table.insert(slot0_1.mapGroup, slot4:GetSpriteDirect("bg/" .. slot1[1].BG, "", function (slot0)
		setImageSprite(slot0_1.bg, slot0)
		SetActive(slot0_1.bg, true)
	end))
end

slot0_0.ShowScenarioLayer = function(slot0, slot1)
	if slot1 then
		slot0.coreActivityUI:ActiveScenarioLayer(true)
		slot0.scenario:ActionInvoke("Show")
	else
		slot0.scenario:Hide()
		setActive(slot0.skinBtn:Find("red"), slot0.scenario:IsShowRed(slot0.activity))
		slot0.coreActivityUI:ActiveScenarioLayer(false)
	end
end

slot0_0.IsShowingPopWindow = function(slot0)
	return slot0.scenario:isShowing()
end

slot0_0.ClosePopWindow = function(slot0)
	slot0.scenario:Hide()
	slot0:ShowScenarioLayer(false)
end

slot0_0.GetAllAward = function(slot0_1)
	local slot1, slot2, slot4, slot7, slot8_1
	slot1 = {}
	slot2 = slot0_1.ptData:GetAward()
	slot4 = getProxy(PlayerProxy):getRawData()
	slot7, slot8_1 = Task.StaticJudgeOverflow(slot4.gold, slot4.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
		{
			slot2.type,
			slot2.id,
			slot2.count
		}
	})

	if slot7 then
		table.insert(slot1, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("award_max_warning"),
				items = slot8_1,
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot1, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1.ptData:GetResProgress()

		slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.ptData:GetId(),
			arg1 = slot1
		})
	end)
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11_1
	slot1, slot2, slot3 = slot0_1.ptData:GetLevelProgress()

	if slot0_1.step then
		setText(slot0_1.step, slot1 .. "/" .. slot2)
	end

	slot4 = slot0_1.activity:getConfig("config_client").story

	if checkExist(slot4, {
		slot1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot4[slot1][1])
	end

	slot5, slot6, slot7 = slot0_1.ptData:GetResProgress()

	if slot6 < slot5 then
		slot5 = slot6
	end

	setText(slot0_1.progres, setColorStr(slot5, "#3f93d4") .. setColorStr("/" .. slot6, "#747c88"))
	setSlider(slot0_1.slider, 0, 1, slot7)

	slot8 = slot0_1.ptData:CanGetAward()
	slot9 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot8 and slot9)
	setActive(slot0_1.getBtn, slot8)
	setActive(slot0_1.gotBtn, not slot9)

	slot11_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot11_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot11_1)
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.scenario:isShowing() then
		slot0.scenario:Hide()
	end

	slot0.scenario:Destroy()
end

slot0_0.GetWorldPtData = function(slot0, slot1)
	if slot1 <= pg.TimeMgr.GetInstance():GetServerTime() - (ActivityMainScene.Data2Time or 0) then
		ActivityMainScene.Data2Time = pg.TimeMgr.GetInstance():GetServerTime()

		slot0:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 2,
			activity_id = slot0.ptData:GetId()
		})
	end
end

return slot0_0
