local slot0_0
slot0_0 = class("CarWashTimelineSystem", import("view.dorm3d.Game.CarWash.CarWashBaseSystem"))
slot0_0.PLAY_TRANSITION = "CarWashTimelineSystem.PLAY_TRANSITION"
slot0_0.PLAY_ART_TIMELINE = "CarWashTimelineSystem.PLAY_ART_TIMELINE"
slot0_0.EXIT_ART_TIMELINE = "CarWashTimelineSystem.EXIT_ART_TIMELINE"
slot0_0.TRANSITION_BEGIN = "CarWashTimelineSystem.TRANSITION_BEGIN"
slot0_0.TRANSITION_HOLD = "CarWashTimelineSystem.TRANSITION_HOLD"
slot0_0.TRANSITION_END = "CarWashTimelineSystem.TRANSITION_END"
slot0_0.TIMELINE_SEQUENCE_BEGIN = "CarWashTimelineSystem.TIMELINE_SEQUENCE_BEGIN"
slot0_0.TIMELINE_SEQUENCE_END = "CarWashTimelineSystem.TIMELINE_SEQUENCE_END"
slot0_0.ART_TIMELINE_SIGNAL = "CarWashTimelineSystem.ART_TIMELINE_SIGNAL"
slot0_0.TRANSITION = {
	WHITE = "white",
	BLACK = "black"
}
slot0_0.SIGNAL = {
	EXIT_TRANSITION = "ExitTransition",
	TRANSITION_HOLD = "TransitionHold",
	TIMELINE_END = "TimelineEnd"
}
slot0_0.DEFAULT_SEQUENCE_PATH = "[sequence]"
slot0_0.DEFAULT_TRANSITION_ASSETS = {
	black = "dorm3d/scenesres/scenes/carwash/gameplayasset/pla_fade-in-out_blacktimeline",
	white = "dorm3d/scenesres/scenes/carwash/gameplayasset/pla_fade-in-out_whitetimeline"
}

slot0_0.OnInit = function(slot0)
	slot0.transitionAssets = {}
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.PLAY_TRANSITION, function (slot0, slot1)
		slot0_1:PlayTransition(slot1)
	end)
	slot0_1:Bind(slot0_0.PLAY_ART_TIMELINE, function (slot0, slot1)
		slot0_1:PlayArtTimeline(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_ART_TIMELINE, function (slot0, slot1)
		slot0_1:StartArtExitTransition(slot1)
	end)
end

slot0_0.OnDispose = function(slot0)
	slot0.exited = true

	slot0:StopTransition()
	slot0:DisposeArtPlayer()

	if slot0.artSceneInfo then
		SceneOpMgr.Inst:UnloadSceneAsync(slot0.artSceneInfo.path, slot0.artSceneInfo.name)

		slot0.artSceneInfo = nil
	end

	if slot0.transitionPlayer and slot0.transitionPlayer.signalReceiver then
		slot0.transitionPlayer.signalReceiver:SetCommonEvent(nil)
	end

	if slot0.transitionGO then
		Destroy(slot0.transitionGO)
	end

	slot0.transitionPlayer = nil
	slot0.transitionDirector = nil
	slot0.transitionGO = nil
	slot0.transitionContext = nil
	slot0.transitionAssets = nil
	slot0.artContext = nil
end

slot0_0.GetOrCreateTransitionDirector = function(slot0)
	if slot0.transitionDirector then
		return slot0.transitionDirector
	end

	slot0.transitionGO = GameObject.New("[CarWashTransitionDirector]")
	slot0.transitionDirector = GetOrAddComponent(slot0.transitionGO, typeof(UnityEngine.Playables.PlayableDirector))
	slot0.transitionDirector.playOnAwake = false

	return slot0.transitionDirector
end

slot0_0.SetTransitionAsset = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1:GetOrCreateTransitionDirector()

	slot2:Stop()

	slot2.playableAsset = slot1

	if not slot0_1.transitionPlayer then
		slot0_1.transitionPlayer = TimelinePlayer.New(slot2.transform, UnityEngine.Playables.DirectorWrapMode.None)
	end

	slot3 = slot0_1.transitionPlayer

	slot3:Register(nil, function (slot0, slot1, slot2)
		slot0_1:OnTransitionSignal(slot1)
	end)

	return slot0_1.transitionPlayer
end

slot0_0.PlayTransition = function(slot0_1, slot1_1)
	assert(slot1_1, "CarWash transition data is nil")
	assert(slot1_1.type, "CarWash transition type is nil")
	assert(slot0_0.DEFAULT_TRANSITION_ASSETS[slot1_1.type], "CarWash transition asset config not found: " .. tostring(slot1_1.type))
	assert(not slot0_1.isTransitionPlaying, "CarWash transition is already playing: " .. tostring(slot1_1.type))

	slot0_1.isTransitionPlaying = true

	slot0_1:Emit(slot0_0.TRANSITION_BEGIN, {
		type = slot1_1.type,
		data = slot1_1
	})
	slot0_1:LoadTransitionAsset(slot1_1, function (slot0)
		local slot1
		assert(not slot0_1.exited, "CarWash transition asset loaded after system disposed")

		slot1 = slot0_1:SetTransitionAsset(slot0)
		slot0_1.transitionContext = {
			holdResumed = false,
			type = slot1_1.type,
			data = slot1_1
		}

		slot1:SetTime(0)
		slot1:Start()
	end)
end

slot0_0.LoadTransitionAsset = function(slot0_1, slot1, slot2_1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = slot1.type

	if slot0_1.transitionAssets[slot3_1] then
		existCall(slot2_1, slot0_1.transitionAssets[slot3_1])

		return
	end

	slot4_1 = slot0_0.DEFAULT_TRANSITION_ASSETS[slot1.type]

	assert(slot4_1, "CarWash transition asset path is nil: " .. tostring(slot1.type))

	slot5_1 = false
	slot6 = slot0_1:GetLoader()
	slot6 = slot6:GetAsset(slot4_1, "", typeof(UnityEngine.Playables.PlayableAsset), true, function (slot0)
		slot5_1 = true
		slot0_1.transitionLoad = nil

		assert(slot0, "CarWash transition asset load failed: " .. tostring(slot4_1))

		slot0_1.transitionAssets[slot3_1] = slot0

		existCall(slot2_1, slot0)
	end)

	if not slot5_1 then
		slot0_1.transitionLoad = slot6
	end
end

slot0_0.OnTransitionSignal = function(slot0, slot1)
	local slot2
	slot2 = slot1.stringParameter

	if slot2 == slot0_0.SIGNAL.TRANSITION_HOLD then
		slot0:OnTransitionHold(slot1)
	elseif slot2 == slot0_0.SIGNAL.TIMELINE_END then
		slot0:OnTransitionEnd(slot1)
	else
		assert(false, "Unknown CarWash transition signal: " .. tostring(slot2))
	end
end

slot0_0.OnTransitionHold = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot3_1
	slot2 = slot0_1.transitionContext

	assert(slot2, "CarWash transition context is nil")
	assert(not slot2.holdResumed, "CarWash transition hold signal triggered more than once")
	assert(slot0_1.transitionPlayer, "CarWash transition player is nil")

	slot2.holdResumed = true

	slot0_1.transitionPlayer:SetSpeed(0)

	slot3_1 = false

	slot4 = function()
		assert(not slot3_1, "CarWash transition resumed more than once")
		assert(slot0_1.transitionPlayer, "CarWash transition player is nil")

		slot3_1 = true

		slot0_1.transitionPlayer:SetSpeed(1)
	end

	slot5 = slot2.data

	slot0_1:Emit(slot0_0.TRANSITION_HOLD, {
		type = slot2.type,
		data = slot5,
		event = slot1,
		resume = slot4
	})

	if slot5.onHold then
		slot5.onHold(slot4, slot1)
	elseif not slot5.waitHold then
		slot4()
	end
end

slot0_0.OnTransitionEnd = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.transitionContext

	assert(slot2, "CarWash transition context is nil")

	slot3 = slot2.data
	slot0.isTransitionPlaying = false
	slot0.transitionContext = nil

	slot0:Emit(slot0_0.TRANSITION_END, {
		type = slot2.type,
		data = slot3,
		event = slot1
	})

	if slot3 and slot3.onFinish then
		slot3.onFinish(slot1)
	end
end

slot0_0.StopTransition = function(slot0)
	if slot0.transitionLoad then
		slot0:GetLoader():CancelRequest(slot0.transitionLoad)

		slot0.transitionLoad = nil
	end

	if slot0.transitionPlayer then
		slot0.transitionPlayer:SetSpeed(1)
		slot0.transitionPlayer:Stop()
	end

	slot0.isTransitionPlaying = false
	slot0.transitionContext = nil
end

slot0_0.PlayArtTimeline = function(slot0_1, slot1_1)
	assert(slot1_1, "CarWash art timeline data is nil")
	assert(not slot0_1.artContext, "CarWash art timeline is already playing")

	slot0_1.artContext = {
		exitTransitionStarted = false,
		data = slot1_1
	}

	slot0_1:PlayTransition({
		waitHold = true,
		type = slot0_1.artContext.data.enter,
		onHold = function (slot0_2)
			slot0_1:LoadArtScene(slot1_1, function ()
				slot0_1:InitArtHX(slot1_1.sceneName)
				slot0_1:Emit(slot0_0.TIMELINE_SEQUENCE_BEGIN, {
					data = slot1_1
				})
				slot0_1:StartArtPlayer(slot1_1)
				slot0_2()
			end)
		end
	})
end

slot0_0.LoadArtScene = function(slot0_1, slot1, slot2_1)
	local slot3
	assert(slot1.sceneAB, "CarWash art timeline sceneAB is nil")
	assert(slot1.sceneName, "CarWash art timeline sceneName is nil")

	slot0_1.artSceneInfo = {
		path = slot1.sceneAB,
		name = slot1.sceneName
	}
	slot3 = SceneOpMgr.Inst

	slot3:LoadSceneAsync(slot1.sceneAB, slot1.sceneName, LoadSceneMode.Additive, function (slot0, slot1)
		assert(not slot0_1.exited, "CarWash art timeline scene loaded after system disposed")
		existCall(slot2_1, slot0, slot1)
	end)
end

slot0_0.InitArtHX = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = {}

	table.IpairsCArray(SceneManager.GetSceneByName(slot1):GetRootGameObjects(), function (slot0, slot1)
		table.IpairsCArray(slot1:GetComponentsInChildren(typeof("BLHXCharacterPropertiesController"), true), function (slot0, slot1)
			local slot2
			slot2 = slot1.transform

			if not Dorm3dHxHelper.GetSkinIdByModelName(slot2.name) then
				return
			end

			slot0_1:GetHxHelper():Apply(slot2)
			Dorm3dHxHelper.HideCharacterPart(slot2, nil, true)
			table.insert(slot2_1, slot2)
		end)
	end)
	Dorm3dHxHelper.ShowHolyLight(slot2_1, slot0_1:GetHolyLightRoot())
end

slot0_0.StartArtPlayer = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1:FindArtDirector(slot1)

	assert(slot2, "CarWash art timeline director not found")

	slot0_1.artDirector = slot2
	slot0_1.artDirector.playOnAwake = false

	TimelineSupport.DisablePlayOnAwake(slot0_1.artDirector)

	slot0_1.artPlayer = TimelinePlayer.New(slot0_1.artDirector.transform, UnityEngine.Playables.DirectorWrapMode.Loop)

	slot0_1.artPlayer:Register(nil, function (slot0, slot1, slot2)
		slot0_1:OnArtTimelineSignal(slot1)
	end)
	slot0_1.artPlayer:SetTime(slot1.time or 0)
	slot0_1.artPlayer.comDirector:Evaluate()
	slot0_1.artPlayer:Start()
end

slot0_0.FindArtDirector = function(slot0, slot1)
	local slot3_1, slot6_1
	slot3_1 = slot1.sequencePath
	slot3_1 = slot3_1 or slot0_0.DEFAULT_SEQUENCE_PATH
	slot6_1 = nil

	table.IpairsCArray(SceneManager.GetSceneByName(slot1.sceneName):GetRootGameObjects(), function (slot0, slot1)
		local slot2, slot3
		if slot6_1 then
			return
		end

		slot2 = tf(slot1)
		slot3 = slot2.name
		slot3 = slot3 == slot3_1 and slot2 or slot2:Find(slot3_1)

		if slot3 then
			slot6_1 = slot3:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
		end
	end)

	return slot6_1
end

slot0_0.OnArtTimelineSignal = function(slot0, slot1)
	local slot3
	assert(slot0.artContext, "CarWash art timeline context is nil")

	slot3 = slot1.stringParameter

	slot0:Emit(slot0_0.ART_TIMELINE_SIGNAL, {
		data = slot0.artContext.data,
		event = slot1,
		signal = slot3
	})

	if slot3 == slot0_0.SIGNAL.EXIT_TRANSITION then
		slot0:StartArtExitTransition()
	else
		assert(false, "Unknown CarWash art timeline signal: " .. tostring(slot3))
	end
end

slot0_0.StartArtExitTransition = function(slot0_1, slot1_1)
	local slot2_1
	if not slot0_1.artContext then
		if slot1_1 and slot1_1.onHold then
			slot1_1.onHold(function ()
				if slot1_1.onFinish then
					slot1_1.onFinish()
				end
			end)
		elseif slot1_1 and slot1_1.onFinish then
			slot1_1.onFinish()
		end

		return
	end

	assert(slot0_1.artContext, "CarWash art timeline context is nil")
	assert(not slot0_1.artContext.exitTransitionStarted, "CarWash ExitTransition signal triggered more than once")

	slot0_1.artContext.exitTransitionStarted = true
	slot2_1 = slot0_1.artContext.data

	slot0_1:PlayTransition({
		waitHold = true,
		type = slot0_1.artContext.data.exit,
		onHold = function (slot0_2, slot1_2)
			slot0_1:UnloadArtScene(function ()
				slot0_1:Emit(slot0_0.TIMELINE_SEQUENCE_END, {
					data = slot2_1
				})

				if slot1_1 and slot1_1.onHold then
					slot1_1.onHold(slot0_2, slot1_2)
				else
					slot0_2()
				end
			end)
		end,
		onFinish = function (slot0)
			if slot1_1 and slot1_1.onFinish then
				slot1_1.onFinish(slot0)
			end

			slot0_1:FinishArtTimeline(slot0)
		end
	})
end

slot0_0.UnloadArtScene = function(slot0_1, slot1_1)
	local slot2, slot3
	slot0_1:DisposeArtPlayer()
	assert(slot0_1.artSceneInfo, "CarWash art timeline scene info is nil")

	slot2 = slot0_1.artSceneInfo
	slot0_1.artSceneInfo = nil
	slot3 = SceneOpMgr.Inst

	slot3:UnloadSceneAsync(slot2.path, slot2.name, function ()
		Dorm3dHxHelper.ShowHolyLight({
			slot0_1:GetLadyGO().transform
		}, slot0_1:GetHolyLightRoot(), true)
		existCall(slot1_1)
	end)
end

slot0_0.DisposeArtPlayer = function(slot0)
	if slot0.artPlayer then
		if slot0.artPlayer.signalReceiver then
			slot0.artPlayer.signalReceiver:SetCommonEvent(nil)
		end

		slot0.artPlayer:Stop()
		slot0.artPlayer:Dispose()

		slot0.artPlayer = nil
	end

	slot0.artDirector = nil
end

slot0_0.FinishArtTimeline = function(slot0, slot1)
	local slot3
	slot2 = slot0.artContext

	assert(slot2, "CarWash art timeline context is nil")

	slot3 = slot2.data
	slot0.artContext = nil

	if slot3.onFinish then
		slot3.onFinish(slot1)
	end
end

return slot0_0
