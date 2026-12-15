local slot0_0
slot0_0 = class("VoteEntranceScene", import("view.base.BaseUI"))
slot0_0.MAIN_STAGE_CLOSE = 0
slot0_0.MAIN_STAGE_OPEN = 1
slot0_0.MAIN_STAGE_FINAL = 2
slot0_0.MAIN_STAGE_END = 3
slot0_0.SUB_STAGE_CLOSE = 0
slot0_0.SUB_STAGE_META = 1
slot0_0.SUB_STAGE_KID = 2
slot0_0.SUB_STAGE_SIREN = 3
slot0_0.EXCHANGE_STAGE_CLOSE = 0
slot0_0.EXCHANGE_STAGE_OPEN = 1
slot0_0.BILLBOARD_STAGE_NORMAL = 0
slot0_0.BILLBOARD_STAGE_FINAL = 1

slot0_0.getUIName = function(slot0)
	return "VoteEntranceUI"
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("frame/back")
	slot0.homeBtn = slot0._tf:Find("frame/home")
	slot0.helpBtn = slot0._tf:Find("frame/help")
	slot0.votesTr = slot0._tf:Find("frame/votes")
	slot0.votesTxt = slot0._tf:Find("frame/votes/Text"):GetComponent(typeof(Text))
	slot0.scheduleTr = slot0._tf:Find("frame/schedule")
	slot0.scheduleTxt = slot0.scheduleTr:Find("Text"):GetComponent(typeof(Text))
	slot0.scheduleImg = slot0.scheduleTr:GetComponent(typeof(Image))
	slot0.awardBtn = slot0._tf:Find("frame/award")
	slot0.mainTr = slot0._tf:Find("bg/main"):GetComponent(typeof(Image))
	slot0.mainTip = slot0.mainTr.gameObject.transform:Find("tip")
	slot0.mainTitle = slot0.mainTr.gameObject.transform:Find("title")
	slot0.awardItem = slot0._tf:Find("bg/main/item")
	slot0.dropTr = slot0.awardItem:Find("Award")
	slot0.dropGetTr = slot0.awardItem:Find("get")
	slot0.dropGotTr = slot0.awardItem:Find("got")
	slot0.subTr = slot0._tf:Find("bg/sub"):GetComponent(typeof(Image))
	slot0.subTip = slot0.subTr.gameObject.transform:Find("tip")
	slot0.subTitle = slot0.subTr.gameObject.transform:Find("title")
	slot0.exchangeTr = slot0._tf:Find("bg/exchange"):GetComponent(typeof(Image))
	slot0.exchangeTip = slot0.exchangeTr.gameObject.transform:Find("tip")
	slot0.exchangeTitle = slot0.exchangeTr.gameObject.transform:Find("title")
	slot0.billboardTr = slot0._tf:Find("bg/billboard"):GetComponent(typeof(Image))
	slot0.billboardTip = slot0.billboardTr.gameObject.transform:Find("tip")
	slot0.honorTr = slot0._tf:Find("bg/honor"):GetComponent(typeof(Image))
	slot0.honorTip = slot0.honorTr.gameObject.transform:Find("tip")
	slot0.awardWindowPage = VoteAwardWindowPage.New(slot0._tf, slot0.event)

	VoteStoryUtil.Notify(VoteStoryUtil.ENTER_SCENE)
	setActive(slot0.dropGetTr, false)
	setActive(slot0.dropGotTr, false)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.vote_help_2025.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1.awardWindowPage:ExecuteAction("Show")
	end, SFX_PANEL)

	slot0_1.voteActivity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_VOTE)

	slot0_1:FlushAll()
end

slot0_0.FlushAll = function(slot0)
	slot0.allPreheatStoriesPlayed = VoteStoryUtil.AllPreheatStoriesPlayed()

	slot0:UpdateSchedule()
	slot0:UpdateVotes()
	slot0:UpdateMainEntrance()
	slot0:UpdateSubEntrance()
	slot0:UpdateExchangeEntrance()
	slot0:UpdateBillboardEntrance()
	slot0:UpdateHonorEntrance()
end

slot0_0.UpdateSchedule = function(slot0)
	local slot1
	if not slot0.allPreheatStoriesPlayed then
		setActive(slot0.scheduleTr, false)

		return
	end

	slot1 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup() or getProxy(VoteProxy):GetOpeningFunVoteGroup()

	setActive(slot0.scheduleTr, slot1 ~= nil)

	if slot1 then
		slot0.scheduleTxt.text = slot1:getConfig("name")
	end

	slot2 = "schedule_bg"

	if slot1 and slot1:isFinalsRace() then
		slot2 = "schedule_bg_finals"
	elseif slot1 and slot1:isResurrectionRace() then
		slot2 = "schedule_bg_resurrection"
	elseif slot1 and slot1:IsFunMetaRace() then
		slot2 = "schedule_bg_meta"
	elseif slot1 and slot1:IsFunSireRace() then
		slot2 = "schedule_bg_sire"
	elseif slot1 and slot1:IsFunKidRace() then
		slot2 = "schedule_bg_kid"
	end

	slot0.scheduleImg.sprite = GetSpriteFromAtlas("ui/Vote2023MainUI_atlas", slot2)
end

slot0_0.UpdateVotes = function(slot0)
	local slot1
	if not slot0.allPreheatStoriesPlayed then
		setActive(slot0.votesTr, false)
		setActive(slot0.awardBtn, false)

		return
	end

	setActive(slot0.awardBtn, not getProxy(VoteProxy):IsAllRaceEnd())

	slot1 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup() or getProxy(VoteProxy):GetOpeningFunVoteGroup()

	setActive(slot0.votesTr, slot1 ~= nil)

	if slot1 and slot1:IsFunRace() then
		slot0.votesTxt.text = slot0:GetSubVotes()
	else
		slot0.votesTxt.text = slot0:GetVotes()
	end
end

slot0_0.UpdateMainEntrance = function(slot0_1)
	local slot3
	slot0_1.mainTr.sprite = GetSpriteFromAtlas("ui/Vote2023MainUI_atlas", "icon_main_" .. slot0_1:GetMainStageState())

	onButton(slot0_1, slot0_1.mainTr.gameObject, function ()
		VoteStoryUtil.Notify(VoteStoryUtil.ENTER_MAIN_STAGE)

		if slot0_1:ShouldPlayMainStory() then
			return
		end

		if not slot0_1:CheckPreheatStories() then
			return
		end

		slot0_1:MarkMainRaceNonNew()

		if slot0_1:ExistMainStageAward() then
			slot0_1:emit(VoteEntranceMediator.SUBMIT_TASK)

			return
		end

		slot0_1:emit(VoteEntranceMediator.ON_VOTE)
	end, SFX_PANEL)
	slot0_1:UpdateMainAward()

	slot3 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()

	setGray(slot0_1.mainTitle, not (slot3 and slot3:IsOpening() or slot0_1:ExistMainStageAward() or slot0_1:ShouldPlayMainStory()), true)
	slot0_1:UpdateMainStageTip()
end

slot0_0.UpdateMainAward = function(slot0)
	local slot2, slot3, slot5, slot7, slot8, slot11
	slot2 = slot0:GetMainStageState() == slot0_0.MAIN_STAGE_END
	slot3 = false

	if slot2 then
		slot5 = getProxy(ActivityProxy):getActivityById(ActivityConst.VOTE_ENTRANCE_ACT_ID):getConfig("config_client")[2]
		slot5 = slot5 or -1
		slot7 = pg.task_data_template[slot5].award_display

		updateDrop(slot0.dropTr, {
			type = slot7[1][1],
			id = slot7[1][2],
			count = slot7[1][3]
		})

		slot8 = getProxy(TaskProxy):getTaskById(slot5)
		slot8 = slot8 or getProxy(TaskProxy):getFinishTaskById(slot5)
		slot3 = slot8 and slot8:isFinish()
		slot11 = slot8 and slot8:isFinish() and not slot8:isReceive()

		setActive(slot0.dropGetTr, slot11)
		setActive(slot0.dropGotTr, slot8 and slot8:isFinish() and slot8:isReceive())
	end

	setActive(slot0.awardItem, slot2 and slot3)
end

slot0_0.UpdateMainStageTip = function(slot0)
	setActive(slot0.mainTip, slot0:ShouldTipMainStage())
end

slot0_0.UpdateSubEntrance = function(slot0_1)
	local slot3
	slot0_1.subTr.sprite = GetSpriteFromAtlas("ui/Vote2023MainUI_atlas", "icon_sub_" .. slot0_1:GetSubStageState())

	slot0_1:UpdateSubStageTip()
	onButton(slot0_1, slot0_1.subTr.gameObject, function ()
		VoteStoryUtil.Notify(VoteStoryUtil.ENTER_SUB_STAGE)

		if slot0_1:ShouldPlaySubStory() then
			return
		end

		if not slot0_1:CheckPreheatStories() then
			return
		end

		slot0_1:MarkSubRaceNonNew()
		slot0_1:emit(VoteEntranceMediator.ON_FUN_VOTE)
	end, SFX_PANEL)

	slot3 = getProxy(VoteProxy):GetOpeningFunVoteGroup()

	setGray(slot0_1.subTitle, not (slot3 and slot3:IsOpening() or slot0_1:ShouldPlaySubStory()), true)
end

slot0_0.UpdateSubStageTip = function(slot0)
	setActive(slot0.subTip, slot0:ShouldTipSubStage())
end

slot0_0.UpdateExchangeEntrance = function(slot0_1)
	local slot3
	slot0_1.exchangeTr.sprite = GetSpriteFromAtlas("ui/Vote2023MainUI_atlas", "icon_exchange_" .. slot0_1:GetExchangeState())

	slot0_1:UpdateExchangeTip()
	onButton(slot0_1, slot0_1.exchangeTr.gameObject, function ()
		VoteStoryUtil.Notify(VoteStoryUtil.ENTER_EXCHANGE)

		if slot0_1:ShouldPlayExchangeStory() then
			return
		end

		if not slot0_1:CheckPreheatStories() then
			return
		end

		if getProxy(PlayerProxy):getRawData().level < 25 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("vote_tip_level_limit"))

			return
		end

		slot0_1:emit(VoteEntranceMediator.ON_EXCHANGE)
	end, SFX_PANEL)

	slot3 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()

	setGray(slot0_1.exchangeTitle, not (slot3 and slot3:IsOpening() or slot0_1:ShouldPlayExchangeStory()), true)
end

slot0_0.UpdateExchangeTip = function(slot0)
	setActive(slot0.exchangeTip, slot0:ShouldTipExchange())
end

slot0_0.UpdateBillboardEntrance = function(slot0_1)
	slot0_1.billboardTr.sprite = GetSpriteFromAtlas("ui/Vote2023MainUI_atlas", "icon_billboard_" .. slot0_1:GetBillboardState())

	slot0_1:UpdateBillboardTip()
	onButton(slot0_1, slot0_1.billboardTr.gameObject, function ()
		VoteStoryUtil.Notify(VoteStoryUtil.ENTER_SCHEDULE)

		if slot0_1:ShouldPlayBillboardStory() then
			return
		end

		if not slot0_1:CheckPreheatStories() then
			return
		end

		slot0_1:emit(VoteEntranceMediator.ON_SCHEDULE)
	end, SFX_PANEL)
end

slot0_0.UpdateBillboardTip = function(slot0)
	setActive(slot0.billboardTip, slot0:ShouldTipBillboard())
end

slot0_0.UpdateHonorEntrance = function(slot0_1)
	slot0_1:UpdateHonorTip()
	onButton(slot0_1, slot0_1.honorTr.gameObject, function ()
		VoteStoryUtil.Notify(VoteStoryUtil.ENTER_HALL)

		if slot0_1:ShouldPlayHonorStory() then
			return
		end

		if not slot0_1:CheckPreheatStories() then
			return
		end

		slot0_1:emit(VoteEntranceMediator.GO_HALL)
	end, SFX_PANEL)
end

slot0_0.UpdateHonorTip = function(slot0)
	setActive(slot0.honorTip, slot0:ShouldTipHonor())
end

slot0_0.onBackPressed = function(slot0)
	if slot0.awardWindowPage and slot0.awardWindowPage:GetLoaded() and slot0.awardWindowPage:isShowing() then
		slot0.awardWindowPage:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.awardWindowPage then
		slot0.awardWindowPage:Destroy()

		slot0.awardWindowPage = nil
	end
end

slot0_0.ExistMainStageAward = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = getProxy(TaskProxy)
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.VOTE_ENTRANCE_ACT_ID)

	if not slot2 or slot2:isEnd() then
		return false
	end

	slot3 = slot2:getConfig("config_client")[2]
	slot3 = slot3 or -1
	slot5 = slot1
	slot4 = slot1.getTaskById(slot5, slot3)

	if not slot4 then
		slot5 = slot1
		slot4 = slot1.getFinishTaskById(slot5, slot3)
	end

	return slot4 and slot4:isFinish() and not slot4:isReceive()
end

slot0_0.GetMainStageState = function(slot0)
	local slot1, slot2
	if not slot0.allPreheatStoriesPlayed then
		return slot0_0.MAIN_STAGE_CLOSE
	end

	slot1 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()
	slot2 = not slot1

	if getProxy(VoteProxy):IsAllRaceEnd() then
		return slot0_0.MAIN_STAGE_END
	elseif slot1 then
		if slot1:isFinalsRace() then
			return slot0_0.MAIN_STAGE_FINAL
		else
			return slot0_0.MAIN_STAGE_OPEN
		end
	else
		return slot0_0.MAIN_STAGE_CLOSE
	end
end

slot0_0.ShouldTipMainStage = function(slot0)
	if not slot0.allPreheatStoriesPlayed then
		return slot0:ShouldPlayMainStory()
	else
		slot1 = slot0:GetVotes() > 0 or slot0:IsNewMainRace() or slot0:ShouldPlayMainStory() or isActive(slot0.dropGetTr)

		return slot1
	end
end

slot0_0.ShouldPlayMainStory = function(slot0)
	local slot1
	slot1 = VoteStoryUtil.GetStoryNameByType(VoteStoryUtil.ENTER_MAIN_STAGE)

	return slot0.voteActivity and not slot0.voteActivity:isEnd() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1)
end

slot0_0.IsNewMainRace = function(slot0)
	return getProxy(VoteProxy):IsNewRace(getProxy(VoteProxy):GetOpeningNonFunVoteGroup())
end

slot0_0.MarkMainRaceNonNew = function(slot0)
	getProxy(VoteProxy):MarkRaceNonNew(getProxy(VoteProxy):GetOpeningNonFunVoteGroup())
end

slot0_0.GetSubStageState = function(slot0)
	local slot1
	if not slot0.allPreheatStoriesPlayed then
		return slot0_0.SUB_STAGE_CLOSE
	end

	slot1 = getProxy(VoteProxy):GetOpeningFunVoteGroup()

	if slot1 then
		if slot1:IsFunSireRace() then
			return slot0_0.SUB_STAGE_SIREN
		elseif slot1:IsFunMetaRace() then
			return slot0_0.SUB_STAGE_META
		elseif slot1:IsFunKidRace() then
			return slot0_0.SUB_STAGE_KID
		else
			assert(false)
		end
	else
		return slot0_0.SUB_STAGE_CLOSE
	end
end

slot0_0.ShouldTipSubStage = function(slot0)
	if not slot0.allPreheatStoriesPlayed then
		return slot0:ShouldPlaySubStory()
	else
		slot1 = slot0:GetSubVotes() > 0 or slot0:IsNewSubRace() or slot0:ShouldPlaySubStory()

		return slot1
	end
end

slot0_0.ShouldPlaySubStory = function(slot0)
	local slot1
	slot1 = VoteStoryUtil.GetStoryNameByType(VoteStoryUtil.ENTER_SUB_STAGE)

	return slot0.voteActivity and not slot0.voteActivity:isEnd() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1)
end

slot0_0.IsNewSubRace = function(slot0)
	return getProxy(VoteProxy):IsNewRace(getProxy(VoteProxy):GetOpeningFunVoteGroup())
end

slot0_0.MarkSubRaceNonNew = function(slot0)
	getProxy(VoteProxy):MarkRaceNonNew(getProxy(VoteProxy):GetOpeningFunVoteGroup())
end

slot0_0.GetExchangeState = function(slot0)
	if not slot0.allPreheatStoriesPlayed then
		return slot0_0.EXCHANGE_STAGE_CLOSE
	end

	if getProxy(VoteProxy):GetOpeningNonFunVoteGroup() then
		return slot0_0.EXCHANGE_STAGE_OPEN
	else
		return slot0_0.EXCHANGE_STAGE_CLOSE
	end
end

slot0_0.ShouldTipExchange = function(slot0)
	return slot0:ShouldPlayExchangeStory()
end

slot0_0.ShouldPlayExchangeStory = function(slot0)
	local slot1
	slot1 = VoteStoryUtil.GetStoryNameByType(VoteStoryUtil.ENTER_EXCHANGE)

	return slot0.voteActivity and not slot0.voteActivity:isEnd() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1)
end

slot0_0.GetBillboardState = function(slot0)
	local slot1
	if not slot0.allPreheatStoriesPlayed then
		return slot0_0.BILLBOARD_STAGE_NORMAL
	end

	slot1 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()

	if slot1 and slot1:isFinalsRace() then
		return slot0_0.BILLBOARD_STAGE_FINAL
	else
		return slot0_0.BILLBOARD_STAGE_NORMAL
	end
end

slot0_0.ShouldTipBillboard = function(slot0)
	return slot0:ShouldPlayBillboardStory()
end

slot0_0.ShouldPlayBillboardStory = function(slot0)
	local slot1
	slot1 = VoteStoryUtil.GetStoryNameByType(VoteStoryUtil.ENTER_SCHEDULE)

	return slot0.voteActivity and not slot0.voteActivity:isEnd() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1)
end

slot0_0.ShouldTipHonor = function(slot0)
	if not slot0.allPreheatStoriesPlayed then
		return slot0:ShouldPlayHonorStory()
	else
		return getProxy(VoteProxy):ExistPastVoteAward() or slot0:ShouldPlayHonorStory()
	end
end

slot0_0.ShouldPlayHonorStory = function(slot0)
	local slot1
	slot1 = VoteStoryUtil.GetStoryNameByType(VoteStoryUtil.ENTER_HALL)

	return slot0.voteActivity and not slot0.voteActivity:isEnd() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1)
end

slot0_0.GetVotes = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetMainStageState()

	if slot1 == slot0_0.MAIN_STAGE_OPEN or slot1 == slot0_0.MAIN_STAGE_FINAL then
		slot2 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()

		return slot2 and getProxy(VoteProxy):GetVotesByConfigId(slot2.configId) or 0
	end

	return 0
end

slot0_0.GetSubVotes = function(slot0)
	local slot1
	if slot0_0.SUB_STAGE_CLOSE ~= slot0:GetSubStageState() then
		slot1 = getProxy(VoteProxy):GetOpeningFunVoteGroup()

		return slot1 and getProxy(VoteProxy):GetVotesByConfigId(slot1.configId) or 0
	else
		return 0
	end
end

slot0_0.CheckPreheatStories = function(slot0)
	if not slot0.allPreheatStoriesPlayed then
		pg.NewGuideMgr.GetInstance():Play("NG0043")

		return false
	end

	return true
end

return slot0_0
