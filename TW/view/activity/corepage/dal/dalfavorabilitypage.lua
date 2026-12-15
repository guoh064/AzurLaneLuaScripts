slot0 = class("DALFavorabilityPage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.progres = slot0.bg:Find("progres")
	slot0.awardTF = slot0.bg:Find("award")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot0.displayBtn = slot0.bg:Find("display_btn")
	slot0.vx_get = slot0.bg:Find("vx_get")
end

slot0.OnDataSetting = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0.OnFirstFlush = function(slot0_1)
	SetActive(slot0_1.vx_get, false)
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
end

slot0.GetAllAward = function(slot0_1)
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
	SetActive(slot0_1.vx_get, true)
end

slot0.OnUpdateFlush = function(slot0)
	local slot5, slot6
	updateDrop(slot0.awardTF:Find("IconTpl"), slot0.ptData:GetAward())

	slot2, slot3, slot4 = slot0.ptData:GetResProgress()

	setText(slot0.progres, setColorStr(slot2, "#ffffff") .. setColorStr("/" .. slot3, "#DD9D9D"))

	slot5 = slot0.ptData:CanGetAward()
	slot6 = slot0.ptData:CanGetNextAward()

	setActive(slot0.battleBtn, slot0.ptData:CanGetMorePt() and not slot5 and slot6)
	setActive(slot0.getBtn, slot5)
	setActive(slot0.gotBtn, not slot6)

	for slot11 = 1, 10 do
		if slot11 <= slot0.ptData:GetLevel() then
			SetActive(slot0.bg:Find("schedule/" .. slot11 .. "/on"), true)
			SetActive(slot0.bg:Find("schedule/" .. slot11 .. "/not"), false)
		else
			SetActive(slot0.bg:Find("schedule/" .. slot11 .. "/on"), false)
			SetActive(slot0.bg:Find("schedule/" .. slot11 .. "/not"), true)
		end
	end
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
