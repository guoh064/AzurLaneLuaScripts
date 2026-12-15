local slot9, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
slot0_0 = class("Dorm3dVolleyballScene", import("view.dorm3d.Game.Dorm3dGameTemplate"))
slot1_0 = "ui-dorm_countdown"
slot2_0 = "ui-dorm_qte_appear"
slot3_0 = "ui-dorm_qte_hit"
slot4_0 = "ui-dorm_qte_citical"
slot5_0 = "ui-dorm_qte_miss"
slot6_0 = "ui-dorm_scoring"
slot7_0 = "ui-dorm_victory"
slot8_0 = "ui-dorm_pop_up"
slot0_0.QTE_RESULT = {
	MISS = "Miss",
	PERFECT = "Critical",
	HIT = "Hit"
}
slot0_0.ROUND_RESULT = {
	OUR_WIN = 1,
	OTHER_WIN = 2
}
slot0_0.GAME_RESULT = {
	DEFEAT = 2,
	VICTORY = 1
}
slot0_0.hitRadiusMax = 231
slot0_0.hitRadiusMin = 50
slot0_0.perfectRadiusMax = 139
slot0_0.perfectRadiusMin = 85
slot0_0.perfectScaleRandoms = {
	0.7,
	1.7
}
slot0_0.triggerRadius = 255
slot0_0.endScore = 6
slot0_0.BallInitPos = Vector3(22, 4.5, -22.4)
slot0_0.BallSpeed = 0.1
slot0_0.BallQTESpeed = 0.01
slot0_0.BallRandomDelat = {
	Top = 300,
	Left = 300,
	Bottom = 300,
	Right = 300
}

slot0_0.getUIName = function(slot0)
	return "Dorm3dVolleyballUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot7
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = slot0.contextData.groupId
	slot7 = pg.dorm3d_volleyball[slot2].scene_name

	table.insert(slot1, string.lower("dorm3d/scenesres/scenes/" .. "beach" .. "/" .. "map_beach_01" .. "_scene"))
	table.insert(slot1, string.lower("dorm3d/character/" .. pg.dorm3d_dorm_template[slot2].asset_name .. "/timeline/" .. slot7 .. "/" .. slot7 .. "_scene"))

	return slot1
end

slot9 = nil

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.loader = AutoLoader.New()
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2, slot5
	slot2 = slot0_1.contextData.groupId
	slot5 = getProxy(ApartmentProxy)

	slot0_1:SetApartment(slot5:getApartment(slot2))

	slot0_1.volleyballCfg = pg.dorm3d_volleyball[slot2]
	slot0_1.sceneRootName = "beach"
	slot0_1.sceneName = "map_beach_01"
	slot0_1.timelineSceneRootName = pg.dorm3d_dorm_template[slot2].asset_name
	slot0_1.timelineSceneName = slot0_1.volleyballCfg.scene_name

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = SceneOpMgr.Inst

			slot1:LoadSceneAsync(string.lower("dorm3d/scenesres/scenes/" .. slot0_1.sceneRootName .. "/" .. slot0_1.sceneName .. "_scene"), slot0_1.sceneName, LoadSceneMode.Additive, function (slot0, slot1)
				slot0_1:InitGameParam()
				SceneManager.SetActiveScene(slot0)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot2, slot3
			slot2 = slot0_1.timelineSceneName
			slot3 = SceneOpMgr.Inst

			slot3:LoadSceneAsync(string.lower("dorm3d/character/" .. slot0_1.timelineSceneRootName .. "/timeline/" .. slot2 .. "/" .. slot2 .. "_scene"), slot2, LoadSceneMode.Additive, function (slot0, slot1)
				slot0_2()
			end)
		end
	}, slot1)
end

slot0_0.InitGameParam = function(slot0)
	slot0_0.BallSpeed = slot0.volleyballCfg.BallSpeedParam[1]
	slot0_0.BallQTESpeed = slot0.volleyballCfg.BallSpeedParam[2]
	slot0_0.endScore = slot0.volleyballCfg.endScore
end

slot0_0.init = function(slot0)
	slot0:initUI()
	slot0:initScene()
	slot0:BindEvent()

	slot1 = Dorm3dHxHelper.GetTimelineMainCharacter()

	Dorm3dHxHelper.ReplaceCharacterParts(slot1)
	Dorm3dHxHelper.HideCharacterPart(slot1, nil, true)
	Dorm3dHxHelper.ShowHolyLight({
		slot1
	}, slot0.holyLightRoot)
end

slot0_0.initUI = function(slot0_1)
	local slot1
	slot0_1.skipUI = slot0_1._tf:Find("SkipUI")

	setActive(slot0_1.skipUI, false)

	slot0_1.gameUI = slot0_1._tf:Find("GameUI")

	setText(slot0_1.gameUI:Find("Title/Text"), i18n("dorm3d_volleyball_title"))

	slot0_1.ourScoreTF = slot0_1.gameUI:Find("Score/Content/Left")
	slot0_1.otherScoreTF = slot0_1.gameUI:Find("Score/Content/Right")
	slot0_1.qteTF = slot0_1.gameUI:Find("QTE")
	slot0_1.qteTriggerTF = slot0_1.gameUI:Find("QTE/animroot/Trigger")

	setActive(slot0_1.qteTF, false)
	setActive(slot0_1.gameUI, false)
	slot0_1.gameUI:Find("Count"):GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		if not slot0_1.isStartGame then
			return
		end

		slot0_1.isStartGame = false

		setActive(slot0_1.gameUI:Find("Count"), false)
		slot0_1:StartOneRound()
		setActive(slot0_1.gameUI:Find("Score"), true)
	end)

	slot0_1.scoreUI = slot0_1._tf:Find("ScoreUI")

	setActive(slot0_1.scoreUI, false)

	slot0_1.endUI = slot0_1._tf:Find("EndUI")

	setActive(slot0_1.endUI, false)

	slot0_1.resultUI = slot0_1._tf:Find("ResultUI")

	setActive(slot0_1.resultUI, false)
	setText(slot0_1.resultUI:Find("AgainBtn/Text"), i18n("dorm3d_minigame_again"))
	setText(slot0_1.resultUI:Find("CloseBtn/Text"), i18n("dorm3d_minigame_close"))
	slot0_1.scoreUI:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		if not slot0_1.isEndOneRound then
			return
		end

		slot0_1.isEndOneRound = false

		quickPlayAnimation(slot0_1.scoreUI, "Anim_Dorm3d_volleyball_score_out")
		onDelayTick(function ()
			setActive(slot0_1.scoreUI, false)
		end, 0.1)

		if slot0_1:CheckEndGame() then
			slot0_1:EndGame()
		else
			setActive(slot0_1.gameUI, true)
			slot0_1:StartOneRound()
		end
	end)

	slot1 = slot0_1._tf:Find("Debug")

	setActive(slot1, false)

	slot0_1.debugTimelineName = slot1:Find("Timeline"):GetComponent(typeof(Text))
	slot0_1.debugTrackName = slot1:Find("Track"):GetComponent(typeof(Text))
	slot0_1.holyLightRoot = slot0_1._tf:Find("HolyLightRoot")
end

slot0_0.BindEvent = function(slot0_1)
	local slot3
	slot3 = slot0_1.gameUI

	onButton(slot0_1, slot3:Find("Title/BackBtn"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.gameUI, function ()
		if not slot0_1.startQTEUI then
			return
		end

		slot0_1:EndQTE()
	end)

	slot3 = slot0_1.skipUI

	onButton(slot0_1, slot3:Find("SkipBtn"), function ()
		setActive(slot0_1.skipUI, false)
		slot0_1:StopPlayingTimeline()
		slot0_1:StartGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endUI, function ()
		slot0_1:emit(Dorm3dGameMediatorTemplate.TRIGGER_FAVOR, slot0_1.apartment.configId)
	end, SFX_PANEL)

	slot3 = slot0_1.resultUI

	onButton(slot0_1, slot3:Find("AgainBtn"), function ()
		setActive(slot0_1.resultUI, false)
		slot0_1:StartGame()
	end, SFX_PANEL)

	slot3 = slot0_1.resultUI

	onButton(slot0_1, slot3:Find("CloseBtn"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
end

slot0_0.initScene = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = SceneManager.GetSceneByName(slot0_1.sceneName)

	table.IpairsCArray(slot1:GetRootGameObjects(), function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7
		if slot1.name == "[MainBlock]" then
			slot0_1.modelRoot = tf(slot1):Find("[Model]/scene_root")
			slot0_1.ballTF = slot0_1.modelRoot:Find("fbx/litmap05/pre_db_sportinggoods03")
			slot0_1.ballTF.position = slot0_0.BallInitPos

			setActive(slot0_1.ballTF, false)
		elseif slot1.name == "MainCamera" then
			slot0_1.mainCamera = slot1.transform

			setActive(slot0_1.mainCamera, false)
		elseif slot1.name == "PlayerCamera" then
			slot0_1.ballCamera = slot1.transform
			slot0_1.ballCameraComp = slot0_1.ballCamera:GetComponent(typeof(Camera))

			setActive(slot0_1.ballCamera, false)
		elseif slot1.name == "TriggerPlane" then
			setActive(slot1, false)

			slot2 = tf(slot1):Find("BallCreate")
			slot3 = slot2:GetComponent(typeof(UnityEngine.MeshCollider)).sharedMesh
			slot0_1.ballCreatePlane = Plane.New(slot3.normals[0], -Vector3.Dot(slot2.position, slot3.normals[0]))
			slot4 = tf(slot1):Find("BallQte")

			setLocalPosition(slot4, Vector3(slot0_1.volleyballCfg.BallQtePlane[1][1], slot0_1.volleyballCfg.BallQtePlane[1][2], slot0_1.volleyballCfg.BallQtePlane[1][3]))
			setLocalEulerAngles(slot4, Vector3(slot0_1.volleyballCfg.BallQtePlane[2][1], slot0_1.volleyballCfg.BallQtePlane[2][2], slot0_1.volleyballCfg.BallQtePlane[2][3]))

			slot5 = slot4:GetComponent(typeof(UnityEngine.MeshCollider)).sharedMesh
			slot0_1.ballQtePlane = Plane.New(slot5.normals[0], -Vector3.Dot(slot4.position, slot5.normals[0]))
			slot6 = tf(slot1):Find("BallMiss")

			setLocalPosition(slot6, Vector3(slot0_1.volleyballCfg.BallMissPlane[1][1], slot0_1.volleyballCfg.BallMissPlane[1][2], slot0_1.volleyballCfg.BallMissPlane[1][3]))
			setLocalEulerAngles(slot6, Vector3(slot0_1.volleyballCfg.BallMissPlane[2][1], slot0_1.volleyballCfg.BallMissPlane[2][2], slot0_1.volleyballCfg.BallMissPlane[2][3]))

			slot7 = slot6:GetComponent(typeof(UnityEngine.MeshCollider)).sharedMesh
			slot0_1.ballMissPlane = Plane.New(slot7.normals[0], -Vector3.Dot(slot6.position, slot7.normals[0]))
		end
	end)
	slot0_1:InitLightSettings()

	slot2 = SceneManager.GetSceneByName(slot0_1.timelineSceneName)
	slot3 = slot2:GetRootGameObjects()
	slot0_1.totalDirectorList = {}

	table.IpairsCArray(slot3, function (slot0, slot1)
		local slot2, slot3
		slot2 = tf(slot1):Find("[sequence]")

		if IsNil(slot2) then
			return
		end

		slot3 = slot2:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
		slot3.playOnAwake = false

		slot3:Stop()

		for slot8, slot9 in ipairs(slot2:GetComponentsInChildren(typeof(UnityEngine.Playables.PlayableDirector)):ToTable()) do
			slot9.playOnAwake = false

			slot9:Stop()
		end

		table.insert(slot0_1.totalDirectorList, {
			name = slot1.name,
			director = slot3
		})
		setActive(slot1, false)
	end)
end

slot0_0.InitLightSettings = function(slot0)
	slot0.globalVolume = GameObject.Find("GlobalVolume")
	slot0.characterLight = GameObject.Find("CharacterLight")
	slot1 = GameObject.Find("[Lighting]").transform

	table.IpairsCArray(slot1:GetComponentsInChildren(typeof(Light)), function (slot0, slot1)
		slot1.shadows = UnityEngine.LightShadows.None
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	setActive(slot0_1.skipUI, true)
	slot0_1:PlayTimeline({
		name = slot0_1:GetWeightTimeline("jinchang")
	}, function ()
		if not slot0_1.playingFlag then
			setActive(slot0_1.skipUI, false)
			slot0_1:StartGame()
		end
	end)
end

slot0_0.InitData = function(slot0)
end

slot0_0.PlayTimeline = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot6, slot3_1, slot5_1, slot7_1
	slot3_1 = slot1_1.name
	slot4 = slot1_1.track
	slot5_1 = _.detect(slot0_1.totalDirectorList, function (slot0)
		return slot0.name == slot3_1
	end)

	assert(slot5_1, "Missing director " .. slot3_1)
	slot0_1:StopPlayingTimeline(tobool(slot5_1))

	if not slot5_1 then
		existCall(slot2_1)

		return
	end

	slot6 = {}
	slot0_1.playingDirector = slot5_1.director
	slot7_1 = slot0_1.playingDirector.transform
	slot0_1.debugTimelineName.text = slot7_1.parent.name

	table.insert(slot6, function (slot0_2)
		local slot1_2
		if slot1_1.time then
			slot0_1.playingDirector.time = math.clamp(slot1_1.time, 0, slot0_1.playingDirector.duration)
		end

		TimelineSupport.InitTimeline(slot0_1.playingDirector)

		slot1_2 = {}

		GetOrAddComponent(slot7_1, "DftCommonSignalReceiver"):SetCommonEvent(function (slot0_3)
			switch(slot0_3.stringParameter, {
				TimelineRandomTrack = function ()
					slot0_1:DoTimelineRandomTrack(slot0_1.playingDirector)
				end,
				TimelineLoop = function ()
					slot0_1.playingDirector.time = slot0_3.floatParameter
				end,
				TimelineEnd = function ()
					slot1_2.finish = true

					slot0_1.playingDirector:Stop()
					setActive(tf(slot0_1.playingDirector).parent, false)
				end
			}, function ()
				warning("other event trigger:" .. slot0_3.stringParameter)
			end)

			if slot1_2.finish then
				slot0_1.timelineMark = slot1_2
				slot0_1.debugTimelineName.text = ""
				slot0_1.debugTrackName.text = ""

				slot0_2()
			end
		end)
		slot0_1.playingDirector:Evaluate()
		slot0_1:DoTimelineRandomTrack(slot0_1.playingDirector)
		setActive(tf(slot0_1.playingDirector).parent, true)
		slot0_1.playingDirector:Play()
		setActive(slot0_1.mainCamera, false)

		if slot0_1.activeDirectorInfo then
			slot0_1.lastDirectorInfo = slot0_1.activeDirectorInfo
		end

		slot0_1.activeDirectorInfo = slot5_1
	end)
	seriesAsync(slot6, function ()
		setActive(slot0_1.mainCamera, true)

		slot0_1.playingDirector = nil
		slot0_1.timelineMark = nil

		existCall(slot2_1, slot0_1.timelineMark)
	end)
end

slot0_0.StopPlayingTimeline = function(slot0, slot1)
	if slot0.playingDirector then
		slot0.playingDirector:Stop()
		setActive(tf(slot0.playingDirector).parent, false)

		slot0.debugTimelineName.text = ""
		slot0.debugTrackName.text = ""
		slot0.playingDirector = nil

		if not slot1 then
			setActive(slot0.mainCamera, true)
		end
	end
end

slot0_0.StartGame = function(slot0)
	setActive(slot0.mainCamera, true)

	slot0.playingFlag = true
	slot0.gameResult = nil
	slot0.otherScore = 0
	slot0.ourScore = 0

	setActive(slot0.gameUI, true)
	setActive(slot0.gameUI:Find("Score"), false)
	setActive(slot0.gameUI:Find("Count"), true)

	slot0.isStartGame = true

	pg.CriMgr.GetInstance():PlaySE_V3(slot1_0)
end

slot0_0.UpdateGameScore = function(slot0)
	setText(slot0.ourScoreTF, slot0.ourScore)
	setText(slot0.otherScoreTF, slot0.otherScore)
end

slot0_0.UpdateScoreTpl = function(slot0, slot1)
	setText(slot1:Find("Left/Tens/Text"), 0)
	setText(slot1:Find("Left/Units/Text"), slot0.ourScore % 10)
	setText(slot1:Find("Right/Tens/Text"), 0)
	setText(slot1:Find("Right/Units/Text"), slot0.otherScore % 10)
end

slot0_0.StartOneRound = function(slot0_1)
	slot0_1:UpdateGameScore()

	slot0_1.roundEndFlag = false
	slot0_1.roundResult = nil

	seriesAsync({
		function (slot0)
			slot0_1:FaQiuOP(slot0)
		end,
		function (slot0)
			slot0_1:OneQTE()
		end
	})
end

slot0_0.OneQTE = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:StartQTE(slot0)
		end,
		function (slot0_2)
			switch(slot0_1.qteResult, {
				[slot0_0.QTE_RESULT.MISS] = function ()
					local slot0
					slot0 = slot0_1

					slot0:QteMissOP(function ()
						slot0_1.roundEndFlag = true
						slot0_1.roundResult = slot0_0.ROUND_RESULT.OTHER_WIN

						slot0_2()
					end)
				end,
				[slot0_0.QTE_RESULT.HIT] = function ()
					slot0_1:QteHitOP(slot0_2)
				end,
				[slot0_0.QTE_RESULT.PERFECT] = function ()
					local slot0
					slot0 = slot0_1

					slot0:QtePerfectOP(function ()
						slot0_1.roundEndFlag = true
						slot0_1.roundResult = slot0_0.ROUND_RESULT.OUR_WIN

						slot0_2()
					end)
				end
			}, function ()
				assert(false, "unknow qte result" .. slot0_1.qteResult)
			end)
		end
	}, function ()
		if not slot0_1.roundEndFlag then
			slot0_1:OneQTE()
		else
			slot0_1:EndOneRound()
		end
	end)
end

slot0_0.EndOneRound = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = pg.CriMgr.GetInstance()

	slot1:PlaySE_V3(slot6_0)

	slot0_1.isEndOneRound = true

	setActive(slot0_1.gameUI, false)

	slot3 = slot0_1.scoreUI

	slot0_1:UpdateScoreTpl(slot3:Find("ScoreTpl"))

	slot2 = slot0_1.scoreUI

	setText(slot2:Find("ScoreTpl/Left/Units/new/newText"), slot0_1.ourScore % 10)

	slot2 = slot0_1.scoreUI

	setText(slot2:Find("ScoreTpl/Right/Units/new/newText"), slot0_1.otherScore % 10)
	switch(slot0_1.roundResult, {
		[slot0_0.ROUND_RESULT.OUR_WIN] = function ()
			slot0_1.ourScore = slot0_1.ourScore + 1

			setText(slot0_1.scoreUI:Find("ScoreTpl/Left/Units/new/newText"), slot0_1.ourScore % 10)
			setActive(slot0_1.scoreUI, true)
			quickPlayAnimation(slot0_1.scoreUI, "Anim_Dorm3d_volleyball_score_leftin")
		end,
		[slot0_0.ROUND_RESULT.OTHER_WIN] = function ()
			slot0_1.otherScore = slot0_1.otherScore + 1

			setText(slot0_1.scoreUI:Find("ScoreTpl/Right/Units/new/newText"), slot0_1.otherScore % 10)
			setActive(slot0_1.scoreUI, true)
			quickPlayAnimation(slot0_1.scoreUI, "Anim_Dorm3d_volleyball_score_rightin")
		end
	}, function ()
		assert(false, "unknow round result" .. slot0_1.roundResult)
	end)
end

slot0_0.CheckEndGame = function(slot0)
	if slot0_0.endScore <= slot0.ourScore then
		slot0.gameResult = slot0_0.GAME_RESULT.VICTORY

		return true
	end

	if slot0_0.endScore <= slot0.otherScore then
		slot0.gameResult = slot0_0.GAME_RESULT.DEFEAT

		return true
	end

	return false
end

slot0_0.EndGame = function(slot0_1)
	if slot0_1.gameResult == slot0_0.GAME_RESULT.VICTORY then
		pg.CriMgr.GetInstance():PlaySE_V3(slot7_0)
	end

	seriesAsync({
		function (slot0)
			slot0_1:PlayTimeline({
				name = slot0_1:GetWeightTimeline(slot0_1.gameResult == slot0_0.GAME_RESULT.VICTORY and "shibai" or "shengli")
			}, slot0)
		end
	}, function ()
		slot0_1:PlayTimeline({
			name = slot0_1:GetWeightTimeline("daiji")
		}, function ()
		end)
		setActive(slot0_1.endUI, true)
		setActive(slot0_1.endUI:Find("Title/Victory"), slot0_1.gameResult == slot0_0.GAME_RESULT.VICTORY)
		setActive(slot0_1.endUI:Find("Title/Defeat"), slot0_1.gameResult == slot0_0.GAME_RESULT.DEFEAT)
		slot0_1:UpdateScoreTpl(slot0_1.endUI:Find("ScoreTpl"))
	end)
end

slot0_0.ShowResultUI = function(slot0_1, slot1_1)
	local slot3
	(function ()
		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataRoom(slot0_1.contextData.roomId, 8, table.concat(slot0_1.contextData.groupIds or {
			slot0_1.contextData.groupId
		}, ","), slot0_1.ourScore .. ":" .. slot0_1.otherScore))
	end)()

	slot3 = pg.CriMgr.GetInstance()

	slot3:PlaySE_V3(slot8_0)
	seriesAsync({
		function (slot0)
			quickPlayAnimation(slot0_1.endUI, "Anim_Dorm3d_volleyball_end_out")
			onDelayTick(function ()
				setActive(slot0_1.endUI, false)
			end, 0.1)

			if slot0_1.gameResult == slot0_0.GAME_RESULT.VICTORY then
				slot0_1:PlayTimeline({
					name = slot0_1:GetWeightTimeline("jiangli")
				}, slot0)
			else
				slot0_1:StopPlayingTimeline()
				slot0()
			end
		end
	}, function ()
		local slot0
		setActive(slot0_1.resultUI, true)

		slot0 = slot0_1.gameResult == slot0_0.GAME_RESULT.VICTORY and "Victory" or "Defeat"

		setText(slot0_1.resultUI:Find("Panel/Text"), i18n("volleyball_end_tip", slot0_1.apartment:getConfig("name")))

		if slot1_1 and slot1_1.cost > 0 then
			setActive(slot0_1.resultUI:Find("Panel/Award"), true)
			setText(slot0_1.resultUI:Find("Panel/Award/Text"), i18n("volleyball_end_award", slot0_1.apartment:getConfig("name")))
		else
			setActive(slot0_1.resultUI:Find("Panel/Award"), false)
		end

		gcAll()
	end)
end

slot0_0.FaQiuOP = function(slot0, slot1)
	slot0:PlayTimeline({
		name = slot0:GetWeightTimeline("faqiu")
	}, slot1)
end

slot0_0.StartQTE = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot10, slot12, slot13, slot9_1, slot11_1, slot14_1, slot16_1
	slot0_1.qteCallback = slot1

	setActive(slot0_1.ballCamera, true)
	setActive(slot0_1.mainCamera, false)

	slot0_1.randomScreenPos = Vector2(math.random(slot0_0.BallRandomDelat.Left, Screen.width - slot0_0.BallRandomDelat.Right), math.random(slot0_0.BallRandomDelat.Bottom, Screen.height - slot0_0.BallRandomDelat.Top))
	slot2 = slot0_1.ballCameraComp:ScreenPointToRay(slot0_1.randomScreenPos)
	slot0_1.randomScale = math.random(slot0_0.perfectScaleRandoms[1] * 10, slot0_1.perfectScaleRandoms[2] * 10) / 10
	slot6, slot7 = Plane.New(slot0_1.ballQtePlane.normal, slot0_1.ballQtePlane.distance + (slot0_1.ballMissPlane.distance - slot0_1.ballQtePlane.distance) * (1 - (slot0_0.perfectRadiusMax + slot0_0.perfectRadiusMin) / 2 * slot0_1.randomScale / slot0_0.triggerRadius)):Raycast(slot2)

	assert(slot6, "retPerfect plane not in view")

	slot0_1.ballDir = (slot2:GetPoint(slot7) - slot0_0.BallInitPos):Normalize()
	slot9_1 = Ray.New(slot0_1.ballDir, slot0_0.BallInitPos)
	slot10, slot11_1 = slot0_1.ballQtePlane:Raycast(slot9_1)

	assert(slot10, "qte plane not in view")

	slot12 = slot9_1:GetPoint(slot11_1)
	slot13, slot14_1 = slot0_1.ballMissPlane:Raycast(slot9_1)

	assert(slot13, "miss plane not in view")

	slot16_1 = 0
	slot0_1.qteUITime = (slot12 - slot9_1:GetPoint(slot14_1)):Magnitude() / slot0_0.BallQTESpeed
	slot0_1.ballTimer = Timer.New(function ()
		if slot14_1 <= slot16_1 then
			slot0_1.ballTimer:Stop()

			slot0_1.ballTimer = nil

			setActive(slot0_1.ballTF, false)

			slot0_1.ballTF.position = slot0_0.BallInitPos

			if slot0_1.startQTEUI then
				setLocalScale(slot0_1.qteTriggerTF, {
					x = 0,
					y = 0
				})
				slot0_1:EndQTE(slot0_0.QTE_RESULT.MISS)
			end
		elseif slot11_1 <= slot16_1 then
			slot16_1 = slot16_1 + slot0_0.BallQTESpeed
			slot0_1.ballTF.position = slot9_1:GetPoint(slot16_1)

			if not slot0_1.startQTEUI then
				slot0_1:StartQTEUI()
			end

			slot0_1.curScale = slot0_1.curScale - 1 / slot0_1.qteUITime

			setLocalScale(slot0_1.qteTriggerTF, {
				x = slot0_1.curScale,
				y = slot0_1.curScale
			})

			slot0_1.curRadius = slot0_0.triggerRadius * slot0_1.curScale

			if slot0_1.curScale < 0 then
				slot0_1:EndQTE()
			end
		else
			slot16_1 = slot16_1 + slot0_0.BallSpeed
			slot0_1.ballTF.position = slot9_1:GetPoint(slot16_1)
		end
	end, 0.016666666666666666, -1)

	setActive(slot0_1.ballTF, true)
	slot0_1.ballTimer:Start()
end

slot0_0.StartQTEUI = function(slot0)
	local slot2
	pg.CriMgr.GetInstance():PlaySE_V3(slot2_0)
	setLocalScale(slot0.qteTriggerTF, {
		x = 1,
		y = 1
	})
	eachChild(slot0.qteTF:Find("animroot/Result"), function (slot0)
		setActive(slot0, false)
	end)

	slot0.qteResult = nil
	slot0.curRadius = slot0_0.triggerRadius
	slot0.curPerfectRadiusMax = slot0_0.perfectRadiusMax * slot0.randomScale
	slot0.curPerfectRadiusMin = slot0_0.perfectRadiusMin * slot0.randomScale
	slot2 = slot0.qteTF:Find("animroot/Perfect")

	setLocalScale(slot2, {
		x = slot0.randomScale,
		y = slot0.randomScale
	})

	slot0.curScale = 1

	setLocalPosition(slot0.qteTF, LuaHelper.ScreenToLocal(slot0.qteTF.parent, slot0.randomScreenPos, pg.UIMgr.GetInstance().uiCameraComp))
	setActive(slot0.qteTF, true)

	slot0.startQTEUI = true
end

slot0_0.EndQTE = function(slot0_1, slot1)
	local slot3
	slot0_1.startQTEUI = nil

	setActive(slot0_1.mainCamera, true)
	setActive(slot0_1.ballCamera, false)

	if slot1 then
		slot0_1.qteResult = slot1
	elseif slot0_1.curRadius < slot0_0.hitRadiusMin or slot0_0.hitRadiusMax < slot0_1.curRadius then
		slot0_1.qteResult = slot0_0.QTE_RESULT.MISS
	elseif slot0_1.curRadius <= slot0_1.curPerfectRadiusMax and slot0_1.curPerfectRadiusMin <= slot0_1.curRadius then
		slot0_1.qteResult = slot0_0.QTE_RESULT.PERFECT
	else
		slot0_1.qteResult = slot0_0.QTE_RESULT.HIT
	end

	slot3 = slot0_1.qteTF

	eachChild(slot3:Find("animroot/Result"), function (slot0)
		setActive(slot0, slot0.name == slot0_1.qteResult)
	end)

	if slot0_1.ballTimer then
		slot0_1.ballTimer:Stop()

		slot0_1.ballTimer = nil

		setActive(slot0_1.ballTF, false)

		slot0_1.ballTF.position = slot0_0.BallInitPos
	end

	if slot0_1.qteCallback then
		slot0_1.qteCallback()

		slot0_1.qteCallback = nil
	end

	onDelayTick(function ()
		setActive(slot0_1.qteTF, false)
	end, 1)
end

slot0_0.QteMissOP = function(slot0, slot1)
	pg.CriMgr.GetInstance():PlaySE_V3(slot5_0)
	slot0:PlayTimeline({
		name = slot0:GetWeightTimeline("shiqiu")
	}, slot1)
end

slot0_0.QteHitOP = function(slot0_1, slot1)
	local slot2
	slot2 = pg.CriMgr.GetInstance()

	slot2:PlaySE_V3(slot3_0)
	seriesAsync({
		function (slot0)
			slot0_1:PlayTimeline({
				name = slot0_1:GetWeightTimeline("fly")
			}, slot0)
		end,
		function (slot0)
			slot0_1:PlayTimeline({
				name = slot0_1:GetWeightTimeline("jieqiu")
			}, slot0)
		end
	}, slot1)
end

slot0_0.QtePerfectOP = function(slot0_1, slot1)
	local slot2
	slot2 = pg.CriMgr.GetInstance()

	slot2:PlaySE_V3(slot4_0)
	seriesAsync({
		function (slot0)
			slot0_1:PlayTimeline({
				name = slot0_1:GetWeightTimeline("max_fly")
			}, slot0)
		end,
		function (slot0)
			slot0_1:PlayTimeline({
				name = slot0_1:GetWeightTimeline("shouji")
			}, slot0)
		end
	}, slot1)
end

slot0_0.GetWeightTimeline = function(slot0, slot1)
	local slot2
	slot2 = slot0.volleyballCfg[slot1]

	assert(slot2 ~= "", "volleyball cfg is empty string" .. slot1)
	assert(#slot2 ~= 0, "volleyball cfg is empty table:" .. slot1)

	slot4 = math.random() * underscore.reduce(slot2, 0, function (slot0, slot1)
		return slot0 + slot1[2]
	end)
	slot5 = 0

	for slot9, slot10 in ipairs(slot2) do
		if slot4 <= slot5 + slot10[2] then
			return slot10[1]
		end
	end
end

slot0_0.DoTimelineRandomTrack = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(TimelineHelper.GetTimelineTracks(slot1):ToTable()) do
		if slot7.name ~= "Markers" then
			slot7.muted = true

			table.insert(slot2, slot7)
		end
	end

	if #slot2 > 0 then
		local slot3_1
		slot3_1 = slot2[math.random(#slot2)]

		underscore.each(slot2, function (slot0)
			if slot0.name == slot3_1.name then
				slot0.muted = false
			end
		end)

		slot0.debugTrackName.text = slot3_1.name

		return
	end

	slot0.debugTrackName.text = "track cnt 0"
end

slot0_0.OnPause = function(slot0)
	if slot0.ballTimer then
		slot0.ballTimer:Stop()
	end

	if slot0.playingDirector then
		slot0.playingDirector:Pause()
	end
end

slot0_0.OnResume = function(slot0)
	if slot0.ballTimer then
		slot0.ballTimer:Start()
	end

	if slot0.playingDirector then
		slot0.playingDirector:Play()
	end
end

slot0_0.onBackPressed = function(slot0_1)
	local slot1
	if not slot0_1.playingFlag or isActive(slot0_1.gameUI:Find("Count")) or isActive(slot0_1.endUI) then
		return
	end

	slot0_1:OnPause()

	slot1 = pg.NewStyleMsgboxMgr.GetInstance()

	slot1:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
		contentText = i18n("sure_exit_volleyball"),
		onConfirm = function ()
			slot0_1:emit(slot0_0.ON_BACK)
		end,
		onClose = function ()
			slot0_1:OnResume()
		end
	})
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()

	if slot0.ballTimer then
		slot0.ballTimer:Stop()

		slot0.ballTimer = nil
	end

	seriesAsync(underscore.map({
		{
			path = string.lower("dorm3d/character/" .. slot0.timelineSceneRootName .. "/timeline/" .. slot0.timelineSceneName .. "/" .. slot0.timelineSceneName .. "_scene"),
			name = slot0.timelineSceneName
		},
		{
			path = string.lower("dorm3d/scenesres/scenes/common/" .. slot0.sceneRootName .. "/" .. slot0.sceneName .. "_scene"),
			name = slot0.sceneName
		}
	}, function (slot0_2)
		return function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(slot0_2.path, slot0_2.name, slot0)
		end
	end), function ()
		ReflectionHelp.RefSetProperty(typeof("UnityEngine.LightmapSettings"), "lightmaps", nil, nil)
	end)
end

return slot0_0
