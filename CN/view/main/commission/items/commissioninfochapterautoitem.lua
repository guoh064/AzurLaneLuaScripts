local slot0_0
slot0_0 = class("CommissionInfoChapterAutoItem", import(".CommissionInfoItem"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.timeContainer = slot0._tf:Find("frame/counter/time")
	slot0.timeText = slot0.timeContainer:Find("Text"):GetComponent(typeof(Text))
	slot0.expireContainer = slot0._tf:Find("frame/expire")
	slot0.expireText = slot0.expireContainer:Find("Text"):GetComponent(typeof(Text))
	slot0.lockTF = slot0._tf:Find("lock")

	setActive(slot0.lockTF, false)
	setText(slot0.lockTF:Find("Text"), i18n("commission_label_unlock_auto_tip"))
end

slot0_0.CanOpen = function(slot0)
	return ChapterAutoProxy.IsSystemOpen()
end

slot0_0.Init = function(slot0)
	setActive(slot0.foldFlag, false)
	slot0_0.super.Init(slot0)
	setActive(slot0.lockTF, not slot0:CanOpen())

	slot0.detailPanel = ChapterAutoDetailPanel.New(slot0._tf, slot0.view.event)
	slot0.detailTypeBossPanel = ChapterAutoDetailPanelTypeBoss.New(slot0._tf, slot0.view.event)
	slot0.detailTypeRushPanel = ChapterAutoDetailPanelTypeRush.New(slot0._tf, slot0.view.event)
end

slot0_0.OnFlush = function(slot0)
	local slot1
	slot0.list = {}
	slot1 = getProxy(ChapterAutoProxy)
	slot2 = getProxy(ChapterAutoProxy):GetWillExpireTicketCnt()
	slot0.expireText.text = i18n("auto_battle_book_expire_warning", slot2)

	setActive(slot0.expireContainer, slot2 > 0)

	slot0.finishedTime = slot1:GetFinishAllCommissionTime()

	slot0:OnUpdateTime()

	if slot0.isShowTime then
		slot0:AddTimer()
	else
		slot0:RemoveTimer()
	end
end

slot0_0.OnUpdateTime = function(slot0)
	local slot4, slot5
	slot2, slot3 = getProxy(ChapterAutoProxy):GetCntInfo()
	slot0.isLeisure = slot3 == 0
	slot0.isFinishedAll = not slot0.isLeisure and slot2 == slot3
	slot0.isShowTime = not slot0.isLeisure and not slot0.isFinishedAll
	slot0.finishedCounter.text = slot2 .. "/" .. slot3
	slot0.ongoingCounter.text = ""
	slot0.leisureCounter.text = ""

	setActive(slot0.ongoingCounterContainer, false)
	setActive(slot0.finishedCounterContainer, not slot0.isLeisure)
	setActive(slot0.leisureCounterContainer, slot0.isLeisure)
	setActive(slot0.goBtn, slot0.isLeisure or slot2 < slot3)
	setActive(slot0.finishedBtn, slot0.isFinishedAll)

	if slot0.isShowTime then
		slot4 = pg.TimeMgr.GetInstance()
		slot5 = slot0.finishedTime - slot4:GetServerTime()
		slot0.timeText.text = slot5 > 0 and slot4:DescCDTime(slot5) or "00:00:00"
	end

	if slot0.isFinishedAll then
		slot0:RemoveTimer()
	end
end

slot0_0.UpdateListItem = function(slot0, slot1, slot2, slot3)
end

slot0_0.AddTimer = function(slot0_1)
	slot0_1:RemoveTimer()
	setActive(slot0_1.timeContainer, true)

	slot0_1.timer = Timer.New(function ()
		slot0_1:OnUpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.RemoveTimer = function(slot0)
	setActive(slot0.timeContainer, false)

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.GetList = function(slot0)
	return getProxy(ChapterAutoProxy):GetCommissionList()
end

slot0_0.OnSkip = function(slot0_1)
	local slot1, slot3
	slot1 = getProxy(ChapterAutoProxy)
	slot3 = slot1:GetCommissionDoingType()

	switch(slot3, {
		[ChapterAutoProxy.TYPE.SLG] = function ()
			local slot0
			slot0 = getProxy(ChapterProxy)

			if slot0_1.isLeisure then
				slot0_1:emit(CommissionInfoMediator.GO_BATTLE)
			else
				slot0_1.detailPanel:ExecuteAction("Enter", slot0:getChapterById(slot0:GetAutoChapterId()))
			end
		end,
		[ChapterAutoProxy.TYPE.WORLD] = function ()
			slot0_1:emit(CommissionInfoMediator.GO_WORLD)
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			if slot0_1.isLeisure then
				slot0_1:emit(CommissionInfoMediator.GO_BATTLE)
			else
				slot0_1.detailTypeBossPanel:ExecuteAction("Enter", slot0_1:GetList()[1]:GetID())
			end
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			if slot0_1.isLeisure then
				slot0_1:emit(CommissionInfoMediator.GO_BATTLE)
			else
				slot0_1.detailTypeRushPanel:ExecuteAction("Enter", slot0_1:GetList()[1]:GetID())
			end
		end
	}, function ()
		slot0_1:emit(CommissionInfoMediator.GO_BATTLE)
	end)
end

slot0_0.OnFinishAll = function(slot0)
	slot0:emit(CommissionInfoMediator.ON_END_CHAPTER_AUTO)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:RemoveTimer()

	if slot0.detailPanel then
		slot0.detailPanel:Destroy()

		slot0.detailPanel = nil
	end

	if slot0.detailTypeBossPanel then
		slot0.detailTypeBossPanel:Destroy()

		slot0.detailTypeBossPanel = nil
	end

	if slot0.detailTypeRushPanel then
		slot0.detailTypeRushPanel:Destroy()

		slot0.detailTypeRushPanel = nil
	end
end

return slot0_0
