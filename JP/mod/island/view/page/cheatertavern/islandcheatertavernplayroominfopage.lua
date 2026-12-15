local slot0_0
slot0_0 = class("IslandCheaterTavernPlayRoomInfoPage", import("...page.temp.IslandExternalBridgePage"))

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.PLAY_ROOM_ALL_LOAD_OVER, slot0.OnRoomAllLoadDone)
	slot0:AddListener(GAME.PLAY_ROOM_REDAY_ROOM_REFRESH, slot0.OnRefreshModel)
	slot0:AddListener(GAME.PLAY_ROOM_MATCH_REDAY_ROOM_REFRESH, slot0.OnRefreshModel)
	slot0:AddListener(GAME.ISLAND_CHEATER_CHANGE_VIEW_DRESSID, slot0.OnRefreshModel)
	slot0:AddListener(GAME.PLAY_ROOM_ENTER_LOAD, slot0.OnRefreshModel)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.PLAY_ROOM_ALL_LOAD_OVER, slot0.OnRoomAllLoadDone)
	slot0:RemoveListener(GAME.PLAY_ROOM_REDAY_ROOM_REFRESH, slot0.OnRefreshModel)
	slot0:RemoveListener(GAME.PLAY_ROOM_MATCH_REDAY_ROOM_REFRESH, slot0.OnRefreshModel)
	slot0:RemoveListener(GAME.ISLAND_CHEATER_CHANGE_VIEW_DRESSID, slot0.OnRefreshModel)
	slot0:RemoveListener(GAME.PLAY_ROOM_ENTER_LOAD, slot0.OnRefreshModel)
end

slot0_0.getUIName = function(slot0)
	return "IslandCheaterTavernPlayRoomInfoDisplayUI"
end

slot0_0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("adapt/playerList")
	slot0.playerCharTF = {}

	for slot5 = 1, 4 do
		slot0.playerCharTF[slot5] = slot1:Find("playerItem" .. slot5):Find("charPos")
	end
end

slot0_0.OnShow = function(slot0, slot1)
	slot0.sceneRoomType = slot1

	slot0:AddSubLayers(slot0:GetContext())

	slot0.isExit = false
	slot0.playerIndexDic = {}
	slot0.modelDataDic = {}

	slot0:LoadRoomPlayerModel()

	slot0.unReadyEffectList = {}
	slot0.readyEffectList = {}

	slot0:LoadLightEffect(slot0.playerSlotCount)
end

slot0_0.GetContext = function(slot0)
	return Context.New({
		mediator = PlayRoomInfoMediator,
		viewComponent = PlayRoomInfoScene
	})
end

slot0_0.AddSubLayers = function(slot0_1, slot1)
	local slot4
	slot4 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(IslandMediator)
	slot1.data = {
		container = slot0_1._tf,
		onClose = function ()
			pg.SceneAnimMgr.GetInstance():CommonSceneChange("Dorm3DLoading", function (slot0)
				slot0_1:Hide()
				slot0()
			end)
		end,
		sceneRoomType = slot0_1.sceneRoomType
	}

	pg.m02:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = slot4,
		context = slot1
	})
end

slot0_0.OnRoomAllLoadDone = function(slot0)
	IslandCheaterTavernRecordTools.StartGame()
end

slot0_0.OnRefreshModel = function(slot0)
	slot0:LoadRoomPlayerModel()
	slot0:RefreshLight()
end

slot0_0.RefreshLight = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(PlayRoomProxy)
	slot2 = slot0.playRoomProxy:GetGameLoadData()

	if slot2 == nil then
		if slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.CustomRoom then
			slot2 = slot1:GetRoomData()
		elseif slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.MatchInfoRoom then
			slot2 = slot1:GetMatchRoomData()
		end
	end

	if slot2 == nil then
		return
	end

	slot3 = slot2.teamPosList

	for slot7 = 1, slot0.playerSlotCount do
		if slot3[slot7] and slot3[slot7][1] then
			if slot0.playRoomProxy:GetGameLoadData() or table.keyof(slot2.readyList, slot3[slot7][1]) then
				setActive(slot0.unReadyEffectList[slot7], false)
				setActive(slot0.readyEffectList[slot7], true)
			else
				setActive(slot0.unReadyEffectList[slot7], true)
				setActive(slot0.readyEffectList[slot7], false)
			end
		else
			setActive(slot0.unReadyEffectList[slot7], false)
			setActive(slot0.readyEffectList[slot7], false)
		end
	end
end

slot0_0.LoadRoomPlayerModel = function(slot0)
	local slot1, slot2, slot3, slot8, slot9, slot10
	slot0.playRoomProxy = getProxy(PlayRoomProxy)
	slot1 = slot0.playRoomProxy
	slot2 = slot0.playRoomProxy:GetGameLoadData()

	if slot2 == nil then
		if slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.CustomRoom then
			slot2 = slot1:GetRoomData()
		elseif slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.MatchInfoRoom then
			slot2 = slot1:GetMatchRoomData()
		end
	end

	if slot2 == nil then
		return
	end

	slot3 = slot2.teamPosList
	slot0.playerSlotCount = PlayRoomTools.GetMaxTeamCnt(slot2.gameType)
	slot0.dressHelperDic = {}

	for slot7 = 1, slot0.playerSlotCount do
		if slot3[slot7] then
			slot8 = slot3[slot7][1]
			slot9 = slot2.playerDataList[slot8]

			if slot9 then
				slot0.playerIndexDic[slot7] = slot8
				slot10 = PlayRoomTools.GetGameViewID(slot9.user_view)

				if not slot0.dressHelperDic[slot7] then
					slot0.dressHelperDic[slot7] = IslandShipDressHelperMiniGameNew.New()

					slot0.dressHelperDic[slot7]:SetShipId(slot10.ship_id, slot10.dress_list or {})
				end

				slot0:LoadCharacter(slot7, CheaterTavernHelper.GetModelDataByViewData(slot10))
			else
				slot0:UnloadCharacter(slot7)
			end
		end
	end
end

slot0_0.Preload = function(slot0, slot1)
	slot0:PrepareCharacterScene(slot1)
end

slot0_0.PrepareCharacterScene = function(slot0_1, slot1)
	slot0_1.isLoadCharacterScene = true

	seriesAsync({
		function (slot0)
			slot0_1:CreateCharacterContainer()
			slot0_1:LoadCharacterScene(slot0)
		end,
		function (slot0)
			slot0_1:ModifyCameraMask()
			slot0_1:ActivityCharacterCamera()
			slot0_1:InitSceneTimeline()
			slot0()
		end
	}, slot1)
end

slot0_0.CreateCharacterContainer = function(slot0)
	slot0.roleContainer = GameObject.New("roleContainer").transform

	pg.ViewUtils.SetLayer(slot0.roleContainer, Layer.Character3D)
end

slot0_0.ModifyCameraMask = function(slot0)
	local slot1
	slot1 = IslandCameraMgr.instance

	if IsNil(slot1) then
		slot1 = CheatTavernCameraMgr.instance
	end

	slot2 = slot1._mainCamera
	slot0.defaultCullingMask = slot2.cullingMask

	LuaHelper.SetCamCullingMask(slot2, "Character3D")
end

slot0_0.ActivityCharacterCamera = function(slot0)
	local slot2
	slot1 = slot0:GetActiveCamName()
	slot2 = IslandCameraMgr.instance

	if IsNil(slot2) then
		slot2 = CheatTavernCameraMgr.instance
	end

	slot3 = slot2:GetVirtualCamera(slot1)
	slot3.Follow = slot0.roleContainer
	slot3.LookAt = slot0.roleContainer

	slot2:ActiveVirtualCamera(slot1)
end

slot0_0.InitSceneTimeline = function(slot0)
	local slot1
	slot1 = GameObject.Find("[sequence]")

	if slot1 then
		slot2 = slot1:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))

		TimelineSupport.DynamicBinding(slot2)
		slot2:Play()
	end
end

slot0_0.ClearCharacterScene = function(slot0_1, slot1_1)
	slot0_1.isExit = true

	if slot0_1.isLoadCharacterScene then
		slot0_1:UnLoadLightEffect()
		slot0_1:ClearCharacterContainer()
		slot0_1:UnLoadCharacterScene(function ()
			slot0_1:ActivityPlayerCamera()
			existCall(slot1_1)
		end)
		slot0_1:ResetCameraMask()
		slot0_1:emitCore(ISLAND_EVT.REFRESH_WEATHER_SYSTEM)
	end

	slot0_1.playerIndexDic = {}
	slot0_1.modelDataDic = {}
	slot0_1.isLoadCharacterScene = false
end

slot0_0.OnHome = function(slot0_1)
	slot0_1:ClearCharacterScene(function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end)
end

slot0_0.LoadCharacter = function(slot0_1, slot1_1, slot2_1)
	slot0_1:UnloadCharacter(slot1_1)

	slot0_1.modelDataDic[slot1_1] = slot0_1.modelDataDic[slot1_1] or {}
	slot0_1.modelDataDic[slot1_1].modelData = slot2_1

	slot0_1:_LoadModel(slot2_1, function (slot0)
		local slot1, slot2, slot5, slot6, slot7
		slot1 = slot0_1.modelDataDic[slot1_1]

		if slot1 == nil or slot1.modelData.model ~= slot2_1.model then
			slot0_1:GetPoolMgr():ReturnCharacter(slot2_1.model, slot2_1.animator, slot0)

			return
		end

		slot2 = slot0

		GetOrAddComponent(slot2, typeof(CharacterHandleController))

		slot0_1.modelDataDic[slot1_1].role = slot2

		pg.ViewUtils.SetLayer(slot2.transform, Layer.Character3D)
		setParent(slot2, slot0_1.roleContainer)

		slot2.transform.eulerAngles = Vector3(0, 180, 0)
		slot5 = GameObject.Find("UICamera"):GetComponent(typeof(Camera)):WorldToScreenPoint(slot0_1.playerCharTF[slot1_1].position)
		slot6 = IslandCameraMgr.instance

		if IsNil(slot6) then
			slot6 = CheatTavernCameraMgr.instance
		end

		slot7 = slot6._mainCamera:ScreenToWorldPoint(Vector3(slot5.x, slot5.y, 10))
		slot2.transform.localPosition = Vector3(slot7.x, slot7.y + 0.4, slot7.z)

		slot0_1:OnCharLoaded(slot1_1, slot2_1)
	end)
end

slot0_0._LoadModel = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()

	slot3 = slot0:GetPoolMgr()

	slot3:GetCharacter(slot1.model, slot1.animator, function (slot0)
		slot2_1(slot0)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.UnloadCharacter = function(slot0, slot1)
	local slot2
	slot2 = slot0.modelDataDic[slot1]

	if slot2 and slot2.role then
		slot3 = slot2.modelData

		pg.ViewUtils.SetLayer(slot2.role.transform, Layer.Default)
		slot0:GetPoolMgr():ReturnCharacter(slot3.model, slot3.animator, slot2.role)
	end

	slot0.modelDataDic[slot1] = nil
	slot0.playerIndexDic[slot1] = nil
end

slot0_0.LoadLightEffect = function(slot0_1, slot1)
	local slot4, slot11, slot12, slot13, slot2_1, slot3_1
	slot1 = slot1 or 0
	slot2_1, slot3_1 = slot0_1:GetLigthEffectPath()
	slot4 = {}

	for slot8_1 = 1, slot1 do
		local slot14_1
		slot11 = GameObject.Find("UICamera"):GetComponent(typeof(Camera)):WorldToScreenPoint(slot0_1.playerCharTF[slot8_1].position)
		slot12 = IslandCameraMgr.instance

		if IsNil(slot12) then
			slot12 = CheatTavernCameraMgr.instance
		end

		slot13 = slot12._mainCamera
		slot13 = slot13:ScreenToWorldPoint(Vector3(slot11.x, slot11.y, 10))
		slot14_1 = Vector3(slot13.x, slot13.y + 0.4, slot13.z)

		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:GetPoolMgr()

			slot1:GetSceneProductEffect(slot2_1, function (slot0)
				if slot0_1.isExit then
					slot0_1:GetPoolMgr():ReturnSceneProductEffect(slot2_1, slot0)
				else
					setActive(slot0, false)

					slot0.transform.localPosition = slot14_1

					setParent(slot0, slot0_1.roleContainer)

					slot0_1.unReadyEffectList[slot8_1] = slot0
				end

				slot0_2()
			end)
		end)
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1
			slot1 = slot1:GetPoolMgr()

			slot1:GetSceneProductEffect(slot3_1, function (slot0)
				if slot0_1.isExit then
					slot0_1:GetPoolMgr():ReturnSceneProductEffect(slot3_1, slot0)
				else
					setActive(slot0, false)
					setParent(slot0, slot0_1.roleContainer)

					slot0.transform.localPosition = slot14_1
					slot0_1.readyEffectList[slot8_1] = slot0
				end

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot4, function ()
		slot0_1:RefreshLight()
	end)
end

slot0_0.UnLoadLightEffect = function(slot0)
	slot1, slot2 = slot0:GetLigthEffectPath()

	for slot6, slot7 in ipairs(slot0.readyEffectList) do
		slot0:GetPoolMgr():ReturnSceneProductEffect(slot2, slot7)
	end

	slot0.readyEffectList = {}

	for slot6, slot7 in ipairs(slot0.unReadyEffectList) do
		slot0:GetPoolMgr():ReturnSceneProductEffect(slot1, slot7)
	end

	slot0.unReadyEffectList = {}
end

slot0_0.ClearCharacterContainer = function(slot0)
	slot1 = ipairs
	slot2 = slot0.dressHelperDic or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Destroy()
	end

	slot1 = 1
	slot2 = slot0.playerSlotCount or 0

	for slot4 = slot1, slot2 do
		slot0:UnloadCharacter(slot4)
	end

	if not IsNil(slot0.roleContainer) then
		Object.Destroy(slot0.roleContainer.gameObject)

		slot0.roleContainer = nil
	end
end

slot0_0.ResetCameraMask = function(slot0)
	local slot1
	slot1 = IslandCameraMgr.instance

	if IsNil(slot1) then
		slot1 = CheatTavernCameraMgr.instance
	end

	if slot0.defaultCullingMask and slot1 then
		LuaHelper.ResetCamCullingMask(slot1._mainCamera, slot0.defaultCullingMask)
	end
end

slot0_0.ActivityPlayerCamera = function(slot0)
	if not IslandCameraMgr.instance then
		return
	end

	IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOLLOW_CAMERA_NAME)
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)
	slot0:ClearCharacterScene()
end

slot0_0.OnDisable = function(slot0)
	slot0:RemoveSubLayers(slot0:GetContext())
	slot0:ClearCharacterScene()
end

slot0_0.OnDestroy = function(slot0)
	slot0:ClearCharacterScene()

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

slot0_0.GetActiveCamName = function(slot0)
	return IslandConst.CHARA_CAMERA_NAME
end

slot0_0.OnCharLoaded = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.dressHelperDic[slot1]

	if slot3 then
		slot3:OnRoleLoaded(slot0.modelDataDic[slot1].role.transform, slot2)
	end
end

slot0_0.LoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:LoadSceneAsyncWithProgress("island/scenesres/scenes/bar/map_xyd_bar_character01_scene", "map_xyd_bar_character01", LoadSceneMode.Additive, function (slot0)
		if slot0 == 1 then
			slot1_1()
		end
	end)
end

slot0_0.UnLoadCharacterScene = function(slot0, slot1_1)
	local slot3
	slot3 = SceneOpMgr.Inst

	slot3:UnloadSceneAsync("island/scenesres/scenes/character/map_xyd_bar_character01_scene", "map_xyd_bar_character01", function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.GetLigthEffectPath = function(slot0)
	return "island/effect/prefab/game/bar/vfx_bar_quan_y", "island/effect/prefab/game/bar/vfx_bar_quan_b"
end

slot0_0.OnInit = function(slot0)
end

slot0_0.closeView = function(slot0)
	slot0.contextData.onClose()
end

return slot0_0
