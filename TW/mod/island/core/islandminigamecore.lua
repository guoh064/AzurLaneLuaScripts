local slot0_0
slot0_0 = class("IslandMinigameCore", import(".IslandCore"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)

	slot0.showBalance = slot3
end

slot0_0.SetIslandViewCoponent = function(slot0, slot1)
	slot0.viewCoponent = slot1
end

slot0_0.SetIsReconected = function(slot0, slot1)
	slot0.isReconected = slot1
end

slot0_0.OnInit = function(slot0)
	slot0:LoadMiniGameMainPage()
end

slot0_0.GetSceneLoader = function(slot0)
	return IslandMiniGameSceneLoader.New()
end

slot0_0.Update = function(slot0_1)
	if not slot0_1:IsInit() then
		return
	end

	slot0_1.controller:Update()
	slot0_1.view:Update()

	if slot0_1.callback and slot0_1.view:IsLoaded() and slot0_1.miniGameUILoaded then
		Timer.New(function ()
			if slot0_1.isReconected then
				pg.m02:sendNotification(GAME.PLAY_ROOM_ALL_LOAD_OVER)
			else
				pg.m02:sendNotification(GAME.PLAY_ROOM_LOAD_SCENE_COMPLETE)
			end
		end, 2, 0):Start()
		slot0_1.callback()

		slot0_1.callback = nil
	end

	if slot0_1.initCallback and slot0_1.view:IsInit() then
		slot0_1.initCallback()

		slot0_1.initCallback = nil
	end
end

slot0_0.OnChangeMiniGameScene = function(slot0_1, slot1)
	local slot2
	if slot1 then
		setActive(slot0_1.miniGameUI, true)

		slot2 = slot0_1.viewCoponent

		slot2:OpenPage(IslandCheaterTavernMainPage, slot0_1.miniGameUI, isReConnected)
		onNextTick(function ()
			slot0_1.view:AfterCoreInit()

			if slot0_1.isReconected then
				pg.m02:sendNotification(GAME.ISLAND_CHEATER_RECONECTING)
			end
		end)
	else
		CheatTavernCameraMgr.instance._mainCamera.enabled = false

		slot0_1.viewCoponent:OpenPage(IslandCheaterTavernMainPage, slot0_1.miniGameUI, isReConnected)

		CheatTavernCameraMgr.instance._mainCamera.enabled = true
	end
end

slot0_0.LoadMiniGameMainPage = function(slot0_1)
	local slot1
	slot0_1.miniGameUI = nil
	slot0_1.miniGameUILoaded = false
	slot1 = slot0_1:GetLoader()
	slot0_1.requestUI = slot1:GetPrefab("ui/" .. slot0_1:GetMiniGameUI(), "", true, function (slot0)
		slot0_1.miniGameUILoaded = true
		slot0_1.miniGameUI = slot0

		slot0_1.viewCoponent:SetUIParent(slot0_1.miniGameUI)
		setActive(slot0_1.miniGameUI, false)
	end)
end

slot0_0.GetMiniGameUI = function(slot0)
	return "IslandCheaterTavernMainUI"
end

slot0_0.Dispose = function(slot0, slot1)
	slot0_0.super.Dispose(slot0, slot1)

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end
end

return slot0_0
