local slot0_0
slot0_0 = class("AuctionGameMainScene", import("view.base.BaseUI"))
slot0_0.SHOW_FILTER_EVENT = "AuctionGameMainScene::SHOW_FILTER_EVENT"

slot0_0.getUIName = function(slot0)
	return "AuctionGameMainUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.leftPanelView = AuctionGameMainLeftView.New(slot0_1.uiLeftPanel, slot0_1)

	slot0_1:InitRightView()
	setText(slot0_1.uiCdText, "--")
	slot0_1:RefreshRoundText(1)
	setText(slot0_1.uiCollectionText, i18n("auction_main_handbook"))
	setText(slot0_1.uiBoardText, i18n("auction_main_public_notice"))
	onButton(slot0_1, slot0_1.uiCollectionBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameCollectionListLayer,
			mediator = AuctionGameCollectionListMediator
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBoardBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameMainNoticeBoardLayer,
			mediator = AuctionGameMainNoticeBoardMediator
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiHideBtn, function ()
		slot0_1:HideFilterEventPanel()
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	local slot1
	Screen.sleepTimeout = SleepTimeout.NeverSleep

	slot0.leftPanelView:didEnter()
	slot0.rightPanelView:didEnter()

	slot1 = getProxy(AuctionGameProxy)

	if slot1:GetRound() < 1 then
		if table.keyof(slot1:GetLeaverList(), getProxy(PlayerProxy):getPlayerId()) then
			slot0:OnKick()
		else
			slot0:RefreshReadyPanel()
		end
	else
		slot0:RefreshRound()
	end

	slot0.eventList = {
		slot0:bind(slot0_0.SHOW_FILTER_EVENT, handler(slot0, slot0.OnShowFilterEventPanel))
	}
end

slot0_0.InitRightView = function(slot0)
	slot0.rightPanelView = AuctionGameMainRightView.New(slot0.uiRightPanel, slot0)
end

slot0_0.OnStartBid = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips(i18n("auction_game_bid_phase"))
	slot0.rightPanelView:StartBid()
	slot0:AddTimer()
end

slot0_0.OnBidDone = function(slot0, slot1)
	slot0.rightPanelView:RefreshBidDone(slot1)
end

slot0_0.OnStartRoundOver = function(slot0)
	slot0:HideFilterEventPanel()
	slot0:AddTimer()

	if getProxy(AuctionGameProxy):GetTimestamp() - pg.TimeMgr.GetInstance():GetServerTime() > 0 then
		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameMainRoundOverLayer,
			mediator = AuctionGameMainRoundOverMediator
		}))
	end
end

slot0_0.OnKick = function(slot0_1)
	local slot1
	slot1 = getProxy(AuctionGameProxy)

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildAuctionExit(slot1:GetAuctionID(), slot1:GetRound()))
	slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
		viewComponent = AuctionGameMainMsgLayer,
		mediator = AuctionGameMainMsgMediator,
		data = {
			content = i18n("auction_game_kick"),
			comformCallback = function ()
				slot0_1:closeView()
			end,
			cancelCallback = function ()
				slot0_1:closeView()
			end
		}
	}))
end

slot0_0.OnReconnection = function(slot0_1)
	slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
		viewComponent = AuctionGameMainMsgLayer,
		mediator = AuctionGameMainMsgMediator,
		data = {
			content = i18n("auction_network_timeout"),
			comformCallback = function ()
				slot0_1:closeView()
			end,
			cancelCallback = function ()
				slot0_1:closeView()
			end
		}
	}))
end

slot0_0.OnNoBid = function(slot0_1)
	local slot1
	slot1 = getProxy(AuctionGameProxy)

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildAuctionFinish(slot1:GetAuctionID(), slot1:GetRound(), 1))
	slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
		viewComponent = AuctionGameMainMsgLayer,
		mediator = AuctionGameMainMsgMediator,
		data = {
			content = i18n("auction_game_nobid_tip"),
			comformCallback = function ()
				slot0_1:emit(AuctionGameMainMediator.EXIT)
			end,
			cancelCallback = function ()
				slot0_1:emit(AuctionGameMainMediator.EXIT)
			end
		}
	}))
end

slot0_0.RefreshReadyPanel = function(slot0)
	slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
		viewComponent = AuctionGameMainReadyLayer,
		mediator = AuctionGameMainReadyMediator
	}))
end

slot0_0.RefreshRound = function(slot0)
	local slot2
	slot2 = getProxy(AuctionGameProxy):GetRound()

	if slot2 == 1 then
		SetParent(slot0.uiTopPanel, pg.UIMgr.GetInstance().OverlayMain)
	end

	slot0:RefreshRoundText(slot2)
	slot0.leftPanelView:RefreshRound()
	slot0.rightPanelView:RefreshRound()
	slot0:AddTimer()
end

slot0_0.RefreshRoundText = function(slot0_1, slot1)
	local slot2
	slot2 = pg.auction_round[slot1]

	LoadSpriteAtlasAsync("ui/auctiongameui_atlas", string.format("main_round_%s", slot1), function (slot0)
		if not IsNil(slot0_1.uiRoundImage) then
			slot0_1.uiRoundImage.sprite = slot0
		end
	end)
end

slot0_0.AddTimer = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.timer = Timer.New(function ()
		local slot1
		slot1 = getProxy(AuctionGameProxy):GetTimestamp() - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 < 0 then
			slot1 = 0

			if getProxy(AuctionGameProxy):GetAuctionState() == AuctionGameConst.AUCTION_PHASE.ROUND_OVER and AuctionGameTools.IsNoBid() then
				slot0_1:StopTimer()
				slot0_1:OnNoBid()
			end
		end

		if slot1 < 10 then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(AuctionGameConst.SOUND_EFFECT.COUNTDOWN)
		end

		setText(slot0_1.uiCdText, slot1 .. "<size=30>s</size>")
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnShowFilterEventPanel = function(slot0, slot1, slot2)
	setActive(slot0.uiHideBtn, true)
	setParent(slot2, slot0.uiHideBtn, true)
	setParent(slot0.uiHideBtn, pg.UIMgr.GetInstance().OverlayMain)
end

slot0_0.HideFilterEventPanel = function(slot0)
	setActive(slot0.uiHideBtn, false)
end

slot0_0.willExit = function(slot0)
	setParent(slot0.uiHideBtn, slot0._tf)

	for slot4, slot5 in ipairs(slot0.eventList) do
		slot0:disconnect(slot5)
	end

	slot0.eventList = nil
	Screen.sleepTimeout = getProxy(SettingsProxy):GetMainSceneScreenSleepTime()

	slot0:StopTimer()
	SetParent(slot0.uiTopPanel, slot0._tf)
	slot0.leftPanelView:willExit()

	slot0.leftPanelView = nil

	slot0.rightPanelView:willExit()

	slot0.rightPanelView = nil
end

slot0_0.onBackPressed = function(slot0)
	if getProxy(AuctionGameProxy):GetForfeit() then
		slot0:emit(PlayRoomCommonMediator.PLAY_ROOM_MATCH_STOP)
		slot0:emit(AuctionGameMainMediator.EXIT)
	end
end

return slot0_0
