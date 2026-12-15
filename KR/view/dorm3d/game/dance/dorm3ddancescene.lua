local slot0_0
slot0_0 = class("Dorm3dDanceScene", import("view.dorm3d.Game.Dorm3dGameTemplate"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dDanceUI"
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2, slot5
	slot2 = slot0_1.contextData.groupId
	slot0_1.gameConfig = pg.dorm3d_dance[slot2]
	slot5 = getProxy(ApartmentProxy)

	slot0_1:SetApartment(slot5:getApartment(slot2))

	slot0_1.sceneRootName = "publiccafe"
	slot0_1.sceneName = "map_publiccafe_01_blue"
	slot0_1.timelineSceneRootName = pg.dorm3d_dorm_template[slot2].asset_name
	slot0_1.timelineSceneName = slot0_1.gameConfig.timeline_scene
	slot0_1.sceneInfo = {
		{
			path = string.lower("dorm3d/scenesres/scenes/" .. slot0_1.sceneRootName .. "/" .. slot0_1.sceneName .. "_scene"),
			name = slot0_1.sceneName
		},
		{
			path = string.lower("dorm3d/character/" .. slot0_1.timelineSceneRootName .. "/timeline/" .. slot0_1.timelineSceneName .. "/" .. slot0_1.timelineSceneName .. "_scene"),
			name = slot0_1.timelineSceneName
		}
	}

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(slot0_1.sceneInfo[1].path, slot0_1.sceneInfo[1].name, LoadSceneMode.Additive, function (slot0, slot1)
				SceneManager.SetActiveScene(slot0)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(slot0_1.sceneInfo[2].path, slot0_1.sceneInfo[2].name, LoadSceneMode.Additive, function (slot0, slot1)
				slot0_2()
			end)
		end
	}, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot9, slot10
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = slot0.contextData.groupId
	slot3 = pg.dorm3d_dance[slot2]
	slot9 = "/timeline/"
	slot10 = slot3.timeline_scene

	for slot9, slot10 in ipairs({
		string.lower("dorm3d/scenesres/scenes/publiccafe/map_publiccafe_01_blue_scene"),
		string.lower("dorm3d/character/" .. pg.dorm3d_dorm_template[slot2].asset_name .. slot9 .. slot10 .. "/" .. slot3.timeline_scene .. "_scene")
	}) do
		if not table.contains(slot1, slot10) then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	slot0:InitScene()
	slot0:InitUI()

	slot0.gameState = Dorm3dDanceConst.GAME_STATE.NONE
	slot0.criatomPlayer = CriWareMgr.Inst:GetChannelData("C_TIMELINE").channelPlayer.player
	slot1 = GameObject.Find("OverlayCamera").transform
	slot0.overlayCamera = slot1:GetComponent(typeof(Camera))
	slot0.canvas = slot1:GetChild(0)

	pg.BgmMgr.GetInstance():StopPlay()

	slot2 = Dorm3dHxHelper.GetTimelineMainCharacter()

	Dorm3dHxHelper.ReplaceCharacterParts(slot2)
	Dorm3dHxHelper.HideCharacterPart(slot2, nil, true)
	Dorm3dHxHelper.ShowHolyLight({
		slot2
	}, slot0.holyLightRoot)
end

slot0_0.InitUI = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.basePanel = slot1:Find("Base")

	onButton(slot0_1, slot0_1._tf:Find("Base/BackBtn"), function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end, SFX_DORM_BACK)

	slot2 = slot0_1._tf:Find("Prepare")
	slot0_1.prepareView = Dorm3dDancePrepareSubView.New(slot2, slot0_1.event, setmetatable({}, {
		__index = slot0_1.contextData
	}))
	slot2 = slot0_1._tf:Find("Game")
	slot0_1.gameView = Dorm3dDanceGameSubView.New(slot2, slot0_1.event, setmetatable({
		onSwitchCamera = function (slot0)
			slot0_1:SwtichCamera(slot0)
		end,
		onTakePhoto = function ()
			slot0_1:TakePhoto()
		end,
		onEndGame = function ()
			slot0_1:EndGame()
		end,
		onShowOrHideBaseUI = function (slot0)
			setActive(slot0_1.basePanel, slot0)
		end,
		onShowRealImage = function (slot0, slot1, slot2)
			slot0_1:ShowRealImage(slot0, slot1, slot2)
		end,
		onShowPhotoWindow = function (slot0)
			slot0_1:GamePause()
			slot0_1.photoWindow:Show()
			slot0_1.photoWindow:Flush(slot0)
		end
	}, {
		__index = slot0_1.contextData
	}))
	slot2 = slot0_1._tf:Find("Result")
	slot0_1.resultView = Dorm3dDanceResultSubView.New(slot2, slot0_1.event, setmetatable({
		onAgain = function ()
			slot0_1:InitData()
			slot0_1:PrepareGame()
		end,
		onExit = function ()
			slot0_1:emit(BaseUI.ON_BACK)
		end,
		onShowRealImage = function (slot0, slot1, slot2)
			slot0_1:ShowRealImage(slot0, slot1, slot2)
		end
	}, {
		__index = slot0_1.contextData
	}))
	slot0_1.viewDic = {
		[Dorm3dDanceConst.VIEW_ENUM.PREPARE] = slot0_1.prepareView,
		[Dorm3dDanceConst.VIEW_ENUM.GAME] = slot0_1.gameView,
		[Dorm3dDanceConst.VIEW_ENUM.RESULT] = slot0_1.resultView
	}
	slot2 = slot0_1._tf:Find("Photo")
	slot0_1.photoWindow = Dorm3dDancePhotoWindow.New(slot2, slot0_1.event, setmetatable({
		onHide = function ()
			slot0_1:ShowOrHideUI(true)
			slot0_1:GameResume()
		end,
		onShowRealImage = function (slot0, slot1, slot2)
			slot0_1:ShowRealImage(slot0, slot1, slot2)
		end,
		onSaveImage = function (slot0)
			slot0_1:SaveImage(slot0)
		end
	}, {
		__index = slot0_1.contextData
	}))
	slot0_1.holyLightRoot = slot0_1._tf:Find("HolyLightRoot")
end

slot0_0.InitScene = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = SceneManager.GetSceneByName(slot0_1.sceneName)

	table.IpairsCArray(slot1:GetRootGameObjects(), function (slot0, slot1)
		if slot1.name == "MainCamera" then
			slot0_1.mainCamera = slot1.transform
		end
	end)

	slot2 = SceneManager.GetSceneByName(slot0_1.timelineSceneName)

	table.IpairsCArray(slot2:GetRootGameObjects(), function (slot0, slot1)
		if slot1.name == slot0_1.gameConfig.director_name then
			slot0_1.timelinePlayer = TimelinePlayer.New(slot1)
		elseif slot1.name == "all_con" then
			slot0_1.timelineCamera = slot1.transform:GetComponentInChildren(typeof(Camera))

			setActive(slot0_1.timelineCamera, false)
		end
	end)

	slot0_1.cmTracksDic = {}

	table.IpairsCArray(TimelineHelper.GetTimelineTracks(slot0_1.timelinePlayer.comDirector), function (slot0, slot1_2)
		if _.detect(slot0_1.gameConfig.camera_tracks, function (slot0)
			return slot0 == slot1_2.name
		end) then
			slot0_1.cmTracksDic[slot1_2.name] = slot1_2
		end
	end)

	slot3 = slot0_1.timelinePlayer

	slot3:Register(nil, function (slot0_2, slot1_2, slot2)
		switch(slot1_2.stringParameter, {
			StartGame = function ()
				if slot0_1.gameState == Dorm3dDanceConst.GAME_STATE.GAME then
					return
				end

				slot0_1:StartGame()
			end,
			TimelinePlayOnTime = function ()
				slot0_2:RawSetTime(slot1_2.floatParameter)
			end
		})
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:PrepareGame()
end

slot0_0.EnterView = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.viewDic) do
		if slot5 == slot1 then
			slot6:Show()
			slot6:Flush()

			slot0.currentView = slot6
		else
			slot6:Hide()
		end
	end
end

slot0_0.InitData = function(slot0)
	slot0.contextData.cucoloris = {}

	for slot4 = 1, Dorm3dDanceConst.CUCOLORIS_COUNT do
		table.insert(slot0.contextData.cucoloris, Dorm3dDanceCucoloris.New({
			configId = slot0.gameConfig.cucoloris_group[slot4][math.random(1, #slot0.gameConfig.cucoloris_group[slot4])]
		}))
	end

	if IsUnityEditor then
		warning("随机的剪影信息为：")

		for slot4 = 1, Dorm3dDanceConst.CUCOLORIS_COUNT do
			warning("ID" .. slot0.contextData.cucoloris[slot4].configId, "时间" .. slot0.contextData.cucoloris[slot4]:GetTime(), "相机" .. slot0.contextData.cucoloris[slot4]:GetCamera())
		end
	end

	slot0.contextData.photoData = {}
	slot0.contextData.curCamera = slot0.gameConfig.default_camera
end

slot0_0.PrepareGame = function(slot0)
	slot0.gameState = Dorm3dDanceConst.GAME_STATE.PREPARE

	slot0:InitData()
	slot0:EnterView(Dorm3dDanceConst.VIEW_ENUM.PREPARE)
	setActive(slot0.mainCamera, false)
	setActive(slot0.timelineCamera, true)
	slot0:SwtichCamera(slot0.gameConfig.default_camera)
	slot0.timelinePlayer:Play()
end

slot0_0.StartGame = function(slot0)
	slot0.gameView:ClearPhoto()

	slot0.gameState = Dorm3dDanceConst.GAME_STATE.GAME

	slot0:EnterView(Dorm3dDanceConst.VIEW_ENUM.GAME)
end

slot0_0.EndGame = function(slot0)
	slot0:CalcScore()
	setActive(slot0.mainCamera, true)
	setActive(slot0.timelineCamera, false)
	slot0.timelinePlayer:Stop()

	slot0.gameState = Dorm3dDanceConst.GAME_STATE.RESULT

	slot0:EnterView(Dorm3dDanceConst.VIEW_ENUM.RESULT)
end

slot0_0.CalcScore = function(slot0)
	local slot1, slot2
	slot0.contextData.match = {}

	if IsUnityEditor then
		warning("照片信息为：")

		for slot4 = 1, Dorm3dDanceConst.PHOTO_TIMES do
			slot5 = slot0.contextData.photoData[slot4]

			warning("ID " .. slot4 .. " 时间 " .. slot5.time .. " 相机 " .. slot5.camera)
		end
	end

	if IsUnityEditor then
		warning("二分图信息为")
	end

	slot1 = {}

	for slot5 = 1, Dorm3dDanceConst.CUCOLORIS_COUNT do
		slot6 = slot0.contextData.cucoloris[slot5]

		for slot10 = 1, Dorm3dDanceConst.PHOTO_TIMES do
			slot12, slot13, slot14 = slot6:CalcScore(slot0.contextData.photoData[slot10])

			table.insert(slot1, {
				slot5,
				slot10,
				slot12 + 1000 - slot14
			})

			if IsUnityEditor then
				warning("剪影ID " .. slot5 .. " 照片ID " .. slot10 .. " 分数 " .. slot12 .. " 时间差 " .. slot14)
			end
		end
	end

	slot2 = 0
	slot3, slot4 = AlgorithmHelper.KM(Dorm3dDanceConst.PHOTO_TIMES, slot1)

	for slot8 = 1, Dorm3dDanceConst.CUCOLORIS_COUNT do
		slot0.contextData.match[slot8] = slot4[slot8]
		slot9, slot10, slot11 = slot0.contextData.cucoloris[slot8]:CalcScore(slot0.contextData.photoData[slot4[slot8]])
		slot2 = slot2 + slot9

		if IsUnityEditor then
			warning("剪影ID " .. slot8 .. " 匹配照片ID " .. slot4[slot8])
		end
	end

	pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataDance(slot0.contextData.groupId, slot2))
end

slot0_0.TakePhoto = function(slot0_1)
	local slot2, slot3, slot4
	slot0_1:GamePause()
	slot0_1:ShowOrHideUI(false)

	slot2, slot3 = Dorm3dHxHelper.GetHolyLightScreenShotInfo(slot0_1.holyLightRoot)
	slot4 = GraphicsInterface.Instance

	slot4:TakePhotoWithPost(slot0_1.timelineCamera, slot2, slot3, function (slot0)
		table.insert(slot0_1.contextData.photoData, {
			camera = slot0_1.contextData.curCamera,
			time = slot0_1.timelinePlayer:GetTime(),
			texture = slot0
		})
		slot0_1.photoWindow:Show()
		slot0_1.photoWindow:Flush(#slot0_1.contextData.photoData, true)
		slot0_1.gameView:Flush()
	end)
end

slot0_0.GamePause = function(slot0)
	slot0.timelinePlayer:SetSpeed(0)
	slot0.criatomPlayer:SetVolume(0)
	slot0.criatomPlayer:UpdateAll()
end

slot0_0.GameResume = function(slot0)
	slot0.timelinePlayer:SetSpeed(1)
	slot0.criatomPlayer:SetVolume(1)
	slot0.criatomPlayer:UpdateAll()
end

slot0_0.ShowOrHideUI = function(slot0, slot1)
	if slot1 then
		slot0.currentView:Show()
	else
		slot0.currentView:Hide()
	end

	setActive(slot0.basePanel, slot1)
end

slot0_0.SwtichCamera = function(slot0, slot1)
	slot0.cmTracksDic[slot0.contextData.curCamera].muted = true
	slot0.cmTracksDic[slot1].muted = false

	slot0.timelinePlayer:SetTime(slot0.timelinePlayer:GetTime())

	slot0.contextData.curCamera = slot1
end

slot0_0.ShowRealImage = function(slot0, slot1, slot2, slot3)
	slot2:GetComponent(typeof(RawImage)).texture = slot0.contextData.photoData[slot1].texture
	slot2.sizeDelta = slot0.canvas.sizeDelta
	slot6 = math.max(slot3.sizeDelta.x / slot0.canvas.sizeDelta.x, slot3.sizeDelta.y / slot0.canvas.sizeDelta.y)
	slot2.localScale = Vector3(slot6, slot6, 1)
end

slot0_0.SaveImage = function(slot0_1, slot1_1)
	BLHX.Rendering.HotUpdate.ScreenShooterPass.TakePhoto(slot0_1.overlayCamera, function (slot0)
		local slot1, slot2, slot3
		slot1 = slot1_1.sizeDelta.x / slot0_1.canvas.sizeDelta.x * Screen.width
		slot2 = slot1_1.sizeDelta.y / slot0_1.canvas.sizeDelta.y * Screen.height
		slot3 = UnityEngine.Texture2D.New(slot1, slot2)

		slot3:SetPixels(slot0:GetPixels((Screen.width - slot1) / 2, (Screen.height - slot2) / 2, slot1, slot2))
		slot3:Apply()
		YSNormalTool.MediaTool.SaveImageWithBytes(Tex2DExtension.EncodeToJPG(slot3), function (slot0, slot1)
			if slot0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_save_ok"))
			end
		end)
	end)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.viewDic) do
		slot5:Dispose()
	end

	slot1 = slot0.photoWindow

	slot1:Dispose()

	slot1 = pg.BgmMgr.GetInstance()

	slot1:ContinuePlay()
	seriesAsync(underscore.map(slot0.sceneInfo, function (slot0_2)
		return function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(slot0_2.path, slot0_2.name, slot0)
		end
	end), function ()
	end)
end

return slot0_0
