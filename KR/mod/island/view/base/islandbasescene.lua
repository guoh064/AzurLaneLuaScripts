local slot0_0
slot0_0 = class("IslandBaseScene", import("view.base.BaseUI"))
slot0_0.ON_SCENE_LOADED = "IslandBaseScene:ON_SCENE_LOADED"
slot0_0.LINK_CORE_EVENT = "IslandBaseScene:LINK_CORE_EVENT"

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0.sceneMgr = IslandSceneMgr.New(slot0)
	slot0.__callbacks__ = {}
	slot0.showBalance = 1
	slot0.cacheAbList = {
		"ui/islandui_atlas",
		"ui/islandcommonui_atlas",
		"island/IslandInteractionBtns"
	}
end

slot0_0.getDefaultUI = function(slot0)
	return slot0._container
end

slot0_0.DontGC = function(slot0)
	return true
end

slot0_0.forceGC = function(slot0)
	return false
end

slot0_0.GCWhenAwake = function(slot0)
	return false
end

slot0_0.PlayBGM = function(slot0)
	pg.BgmMgr.GetInstance():StopPlay()
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot0_1:LoadUIContainer(slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1.poolMgr = IslandPoolMgr.New(slot0_1.poolContainer)

		slot0_1.poolMgr:Init(slot0)
	end)

	for slot6, slot7_1 in ipairs(slot0_1.cacheAbList) do
		table.insert(slot2, function (slot0_2)
			AssetBundleHelper.StoreAssetBundle(slot7_1, true, false, function (slot0)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = {
		"UI/UIIsland"
	}
	slot3 = ipairs
	slot4 = slot0.cacheAbList or {}

	for slot6, slot7 in slot3(slot4) do
		if not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	for slot6, slot7 in ipairs(slot2) do
		if noEmptyStr(slot7) and not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.LoadUIContainer = function(slot0_1, slot1_1)
	local slot2
	slot2 = ResourceMgr.Inst

	slot2:getAssetAsync("UI/UIIsland", "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		IslandHelper.InstantiateAsyncGameObject(slot0, function (slot0)
			slot0_1._container = slot0.transform
			slot0_1.canvasGroup = GetOrAddComponent(slot0_1._container, typeof(CanvasGroup))
			slot0_1.uiLayer1 = slot0_1._container:Find("layer1")
			slot0_1.uiLayer2 = slot0_1._container:Find("layer2")
			slot0_1.uiContainer = slot0_1._container:Find("layer1/ui")
			slot0_1.opContainer = slot0_1._container:Find("layer1/op")
			slot0_1.pageContainer = slot0_1._container:Find("layer1/page")
			slot0_1.poolContainer = slot0_1._container:Find("_pool_")
			slot0_1._container.name = "UIIsland"

			setParent(slot0_1._container, pg.UIMgr.GetInstance().UICanvas)
			slot1_1()
		end)
	end), true, true)
end

slot0_0.SetUIParent = function(slot0, slot1)
	slot1.transform:SetParent(slot0.uiContainer, false)
end

slot0_0.emit = function(slot0, slot1, ...)
	if slot1 == BaseUI.ON_HOME or slot1 == IslandMediator.CHANGE_SCENE then
		if ISLAND_PLAYER_TESTING then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_home_btn_cant_use"))

			return
		end

		slot0:ExitProcess(slot1, nil, ...)
	else
		slot0_0.super.emit(slot0, slot1, ...)
	end
end

slot0_0.emitCoreController = function(slot0, slot1, ...)
	slot0:emit(slot0_0.LINK_CORE_EVENT, slot1, ...)
end

slot0_0.emitCore = function(slot0, slot1, ...)
	slot0:emit(slot0_0.LINK_CORE_EVENT, IslandProxy.LINK_CORE, slot1, ...)
end

slot0_0.ExitProcess = function(slot0_1, slot1_1, slot2_1, ...)
	local slot3_1, slot4_1
	slot3_1 = packEx(...)
	slot4_1 = slot0_1:GetIsland()

	seriesAsync({
		function (slot0)
			slot0_1:emit(IslandBaseMediator.RECORD_PLAYER_POS)
			pg.m02:sendNotification(GAME.ISLAND_EXIT, {
				id = slot4_1.id,
				callback = slot0
			})
		end
	}, function ()
		slot0_0.super.emit(slot0_1, slot1_1, unpackEx(slot3_1))

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.GetIsland = function(slot0)
	assert(false, "overwrite me !!!!")
end

slot0_0.onUILoaded = function(slot0, slot1)
	local slot5, slot6
	slot0_0.super.onUILoaded(slot0, slot1)

	slot6 = slot0.event
	slot0.subViews = {
		IslandMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, slot0.event),
		IslandToast.New(pg.UIMgr.GetInstance().OverlayToast, slot0.event),
		IslandStoryMgr.New(pg.UIMgr.GetInstance().OverlayToast, slot0.event),
		IslandAwardDisplayPage.New(pg.UIMgr.GetInstance().OverlayToast, slot0.event),
		IslandQueueUpMsgBox.New(pg.UIMgr.GetInstance().OverlayToast, slot0.event),
		IslandTimelineMgr.New(slot0:GetPoolMgr(), pg.UIMgr.GetInstance().OverlayToast, slot6),
		Island3dTaskAcceptPage.New(pg.UIMgr.GetInstance().OverlayToast, slot0.event),
		IslandSystemUnlockPage.New(pg.UIMgr.GetInstance().OverlayToast, slot0.event)
	}
	slot5 = slot0
	slot0.monitors = {
		IslandPlayerDataMonitor.New(slot0:GetIsland()),
		IslandSyncDataMonitor.New(slot0:GetIsland()),
		IslandCheaterTavernMonitor.New(slot0.GetIsland(slot5))
	}
	slot0.poppingQueue = IslandPoppingQueue.New(slot0)

	slot0:AddCommonListeners()
	slot0:AddListeners()

	for slot5, slot6 in pairs(slot0.subViews) do
		slot6:RegisterView(slot0)
	end
end

slot0_0.AddCommonListeners = function(slot0)
	slot0:AddListener(ISLAND_EX_EVT.EMIT, slot0.OnEmit)
	slot0:AddListener(ISLAND_EX_EVT.INIT_FINISH, slot0.OnSceneLoaded)
	slot0:AddListener(ISLAND_EX_EVT.SHOW_MSG, slot0.OnShowMsgBox)
	slot0:AddListener(ISLAND_EX_EVT.OPEN_PAGE, slot0.OnOpenPage)
	slot0:AddListener(ISLAND_EX_EVT.PLAY_TIMELINE, slot0.OnPlayTimeline)
	slot0:AddListener(slot0_0.LINK_CORE_EVENT, slot0.OnLinkCoreEvent)
	slot0:AddListener(ISLAND_EX_EVT.OPEN_ANIMATION_OP, slot0.OnOpenAnimatonOpPage)
	slot0:AddListener(ISLAND_EX_EVT.CLOSE_ANIMATION_OP, slot0.OnCloseAnimatonOpPage)
end

slot0_0.GetSubView = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.subViews) do
		if isa(slot6, slot1) then
			return slot6
		end
	end

	return nil
end

slot0_0.GetPoolMgr = function(slot0)
	return slot0.poolMgr
end

slot0_0.OnOpenAnimatonOpPage = function(slot0)
end

slot0_0.OnCloseAnimatonOpPage = function(slot0)
end

slot0_0.OnLinkCoreEvent = function(slot0, slot1, ...)
	slot0:GetIsland():DispatchEvent(slot1, ...)
end

slot0_0.OnSetUpCore = function(slot0, slot1, slot2)
end

slot0_0.OnOpenPage = function(slot0, slot1, ...)
	slot0:OpenPage(slot1, ...)
end

slot0_0.OnShowMsgBox = function(slot0, slot1)
	slot0:ShowMsgbox(slot1)
end

slot0_0.OnPlayTimeline = function(slot0, slot1, slot2, slot3)
	slot0:PlayTimeline(slot1, slot2, slot3)
end

slot0_0.OnSceneLoaded = function(slot0)
	slot0:emit(slot0_0.ON_SCENE_LOADED)
end

slot0_0.OnEmit = function(slot0, slot1, ...)
	slot0:emit(slot1, ...)
end

slot0_0.StartCore = function(slot0)
	slot0:emit(IslandBaseMediator.SET_UP)
end

slot0_0.setVisible = function(slot0, slot1)
	slot2 = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot2.alpha = slot1 and 1 or 0
	slot2.blocksRaycasts = slot1

	if slot1 then
		slot0:OnVisible()
	else
		slot0:OnDisVisible()
	end
end

slot0_0.TryVisible = function(slot0)
	slot0.showBalance = slot0.showBalance + 1

	if slot0.showBalance == 1 then
		slot0:setVisible(true)
	end
end

slot0_0.TryDisVisible = function(slot0)
	slot0.showBalance = slot0.showBalance - 1

	if slot0.showBalance == 0 then
		slot0:setVisible(false)
	end
end

slot0_0.OpenPage = function(slot0, slot1, ...)
	IslandGuideChecker.CheckOnOpenPage(slot1.__cname)

	return slot0.sceneMgr:OpenPage(slot0, slot1, ...)
end

slot0_0.ClosePage = function(slot0, slot1)
	slot0.sceneMgr:ClosePage(slot1)
end

slot0_0.GetPage = function(slot0, slot1)
	return slot0.sceneMgr:GetPage(slot1)
end

slot0_0.GetSubPage = function(slot0, slot1)
	return slot0.sceneMgr:GetSubPage(slot1)
end

slot0_0.ShowToast = function(slot0, slot1)
	slot0:GetSubView(IslandToast):ExecuteAction("Show", slot1)
end

slot0_0.DisplayAward = function(slot0, slot1)
	slot0:GetSubView(IslandAwardDisplayPage):ExecuteAction("Show", slot1)
end

slot0_0.PlayTimeline = function(slot0, slot1, slot2, slot3)
	slot0:GetSubView(IslandTimelineMgr):ExecuteAction("Show", slot1, slot2, slot3)
end

slot0_0.PlayGetShipTimeline = function(slot0, slot1, slot2)
	slot0:PlayTimeline(2, {
		slot1
	}, slot2)
end

slot0_0.PlayStory = function(slot0, slot1)
	slot0.poppingQueue:Enqueue(IslandPoppingQueue.STORY, slot1)
end

slot0_0.ShowMsgbox = function(slot0, slot1)
	slot0.poppingQueue:Enqueue(IslandPoppingQueue.MSGBOX, slot1)
end

slot0_0.PlayPerformance = function(slot0, slot1)
	slot0.poppingQueue:Enqueue(IslandPoppingQueue.PERFORMANCE, slot1)
end

slot0_0.DisplaySystemUnlock = function(slot0_1, slot1, slot2)
	local slot3, slot4
	if not slot1 or #slot1 <= 0 then
		slot2()

		return
	end

	slot3 = _.select(slot1, function (slot0)
		return pg.island_ability_template[slot0.id].show_pop == 1
	end)

	if #slot3 <= 0 then
		slot2()

		return
	end

	slot4 = {}

	for slot8, slot9_1 in ipairs(slot3) do
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:GetSubView(IslandSystemUnlockPage)

			slot1:ExecuteAction("Show", slot9_1.id, function ()
				onNextTick(slot0_2)
			end)
		end)
	end

	seriesAsync(slot4, slot2)
end

slot0_0.HandleAwardDisplay = function(slot0, slot1, slot2, slot3)
	slot0.poppingQueue:Enqueue(IslandPoppingQueue.DISPLAY_AWARD, {
		dropData = slot1,
		callback = slot2,
		displayType = slot3
	})
end

slot0_0.ShowTaskAcceptPage = function(slot0, slot1)
	slot0.poppingQueue:Enqueue(IslandPoppingQueue.TASK_ACCEPT_PAGE, slot1)
end

slot0_0.ShowQueueUpMsgBox = function(slot0, slot1, slot2)
	slot0:GetSubView(IslandQueueUpMsgBox):ExecuteAction("Show", slot1, slot2)
end

slot0_0.AddListener = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = function(slot0, ...)
		slot2_1(slot0_1, ...)
	end

	slot0_1.__callbacks__[slot1] = slot0_1:bind(slot1, slot3)

	slot0_1:GetIsland():AddListener(slot1, slot3)
end

slot0_0.RemoveListener = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.__callbacks__[slot1]

	if slot3 then
		slot0:GetIsland():RemoveListener(slot1, slot0.eventStore[slot3].callback)
		slot0:disconnect(slot3)

		slot0.__callbacks__[slot1] = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	local slot1
	slot1 = slot0:GetSubView(IslandTimelineMgr)

	if slot1:GetLoaded() and slot1:isShowing() then
		return
	end

	if slot0:GetSubView(IslandStoryMgr):onBackPressed() then
		return
	end

	for slot6, slot7 in ipairs(slot0.subViews) do
		if slot7:GetLoaded() and slot7:isShowing() then
			if isa(slot7, IslandMsgBox) then
				slot7:HideWindow()
			else
				slot7:Hide()
			end

			return
		end
	end

	if slot0.sceneMgr:OnBackPressed() then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.RemoveCommonListeners = function(slot0)
	slot0:RemoveListener(ISLAND_EX_EVT.EMIT, slot0.OnEmit)
	slot0:RemoveListener(ISLAND_EX_EVT.INIT_FINISH, slot0.OnSceneLoaded)
	slot0:RemoveListener(ISLAND_EX_EVT.SHOW_MSG, slot0.OnShowMsgBox)
	slot0:RemoveListener(ISLAND_EX_EVT.OPEN_PAGE, slot0.OnOpenPage)
	slot0:RemoveListener(ISLAND_EX_EVT.PLAY_TIMELINE, slot0.OnPlayTimeline)
	slot0:RemoveListener(slot0_0.LINK_CORE_EVENT, slot0.OnLinkCoreEvent)
	slot0:RemoveListener(ISLAND_EX_EVT.OPEN_ANIMATION_OP, slot0.OnOpenAnimatonOpPage)
	slot0:RemoveListener(ISLAND_EX_EVT.CLOSE_ANIMATION_OP, slot0.OnCloseAnimatonOpPage)
end

slot0_0.exit = function(slot0)
	slot0:RemoveListeners()
	slot0:RemoveCommonListeners()

	for slot4, slot5 in ipairs(slot0.cacheAbList) do
		AssetBundleHelper.UnstoreAssetBundle(slot5, true)
	end

	for slot4, slot5 in ipairs(slot0.subViews) do
		if slot5:GetLoaded() then
			slot5:Destroy()
		end
	end

	for slot4, slot5 in ipairs(slot0.monitors) do
		slot5:Dispose()
	end

	slot0:GetIsland():ClearListeners()
	slot0.poolMgr:Dispose()
	slot0.poppingQueue:Dispose()
	slot0:disposeEvent()
	slot0.sceneMgr:Dispose()
	getProxy(IslandProxy):ClearAllPlayerDataCache()
	getProxy(IslandProxy):ClearAllGiftTagInfo()

	slot0.subViews = nil
	slot0.cacheAbList = nil
	slot0.poppingQueue = nil
	slot0.sceneMgr = nil
	slot0.poolMgr = nil
	slot0.monitors = nil
	slot0.uiContainer = nil
	slot0.opContainer = nil
	slot0.pageContainer = nil
	IslandSceneLoader.lastMapId = nil
	slot0.contextData = {}

	GraphicsInterface.Instance:ReleaseAsyncLoadedResources()
	slot0_0.super.exit(slot0)
end

slot0_0.detach = function(slot0, slot1)
	slot0_0.super.detach(slot0, slot1)

	if not IsNil(slot0._container) then
		Object.Destroy(slot0._container.gameObject)

		slot0._container = nil
	end
end

slot0_0.AddListeners = function(slot0)
end

slot0_0.RemoveListeners = function(slot0)
end

slot0_0.OnUnloadScene = function(slot0)
end

return slot0_0
