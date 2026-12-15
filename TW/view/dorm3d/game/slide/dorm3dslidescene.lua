local slot0_0
slot0_0 = class("Dorm3dSlideScene", import("view.dorm3d.Game.Dorm3dGameTemplate"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dSlideUI"
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2, slot5
	slot2 = slot0_1.contextData.groupId
	slot0_1.gameConfig = pg.dorm3d_minigame_slide[slot2]
	slot5 = getProxy(ApartmentProxy)

	slot0_1:SetApartment(slot5:getApartment(slot2))

	slot0_1.sceneInfo = {
		{
			path = slot0_1.gameConfig.peform_scene_info[1],
			name = slot0_1.gameConfig.peform_scene_info[2]
		},
		{
			path = slot0_1.gameConfig.perform_timeline_info[1],
			name = slot0_1.gameConfig.perform_timeline_info[2]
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
	local slot1
	slot1 = slot0_0.super.getResource(slot0)
	slot0.gameConfig = pg.dorm3d_minigame_slide[slot0.contextData.groupId]

	for slot7, slot8 in ipairs({
		slot0.gameConfig.peform_scene_info[1],
		slot0.gameConfig.peform_scene_info[2]
	}) do
		if not table.contains(slot1, slot8) then
			table.insert(slot1, slot8)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	slot0:InitScene()
	slot0:InitUI()

	slot1 = Dorm3dHxHelper.GetTimelineMainCharacter()

	Dorm3dHxHelper.ReplaceCharacterParts(slot1)
	Dorm3dHxHelper.HideCharacterPart(slot1, nil, true)
	Dorm3dHxHelper.ShowHolyLight({
		slot1
	}, slot0.holyLightRoot)
end

slot0_0.InitUI = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("GameUI/Title/BackBtn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_DORM_CLICK)

	slot0_1.qteTF = slot0_1._tf:Find("GameUI/QTE")

	setActive(slot0_1.qteTF, false)

	slot0_1.countTF = slot0_1._tf:Find("GameUI/Count")

	setActive(slot0_1.countTF, false)
	slot0_1.countTF:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		setActive(slot0_1.countTF, false)
	end)

	slot0_1.endUI = slot0_1._tf:Find("EndUI")

	setText(slot0_1._tf:Find("GameUI/Title/Text"), i18n("3ddorm_beach_slide_tip7"))

	slot0_1.ltList = {}
	slot0_1.timerList = {}
	slot0_1.holyLightRoot = slot0_1._tf:Find("HolyLightRoot")
end

slot0_0.InitScene = function(slot0_1)
	local slot1, slot2
	slot1 = SceneManager.GetSceneByName(slot0_1.sceneInfo[1].name)

	table.IpairsCArray(slot1:GetRootGameObjects(), function (slot0, slot1)
	end)

	slot0_1.timelineDic = {}
	slot2 = SceneManager.GetSceneByName(slot0_1.sceneInfo[2].name)

	table.IpairsCArray(slot2:GetRootGameObjects(), function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1.transform:Find("[sequence]")

		if slot2 then
			slot3 = slot2:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
			slot0_1.timelineDic[slot1.name] = {
				obj = slot1,
				seq = slot2,
				director = slot3
			}

			TimelineSupport.DisablePlayOnAwake(slot3)
			setActive(slot1, true)
		end
	end)

	slot0_1.speedComp = GetOrAddComponent(slot0_1.timelineDic[slot0_1.gameConfig.perform_catch].seq, typeof(TimelineSpeed))
end

slot0_0.didEnter = function(slot0)
	slot0:StartGame()
end

slot0_0.ShowCountDown = function(slot0)
	setActive(slot0.countTF, true)
end

slot0_0.StartQTE = function(slot0_1)
	local slot1
	slot1 = {}
	slot0_1.resultList = {}

	for slot5_1 = 1, SlideConst.QTE_COUNT do
		table.insert(slot1, function (slot0)
			local slot3, slot5, slot8, slot1_2, slot6_2, slot7_2
			slot1_2 = cloneTplTo(slot0_1.qteTF, slot0_1._tf:Find("GameUI"))
			slot3 = (SlideConst.QTE_TIME - SlideConst.QTE_SUCCESS_RANGE[1]) / SlideConst.QTE_TIME

			setLocalScale(slot1_2:Find("animroot/Perfect"), Vector3(slot3, slot3, slot3))

			slot5 = (SlideConst.QTE_TIME - SlideConst.QTE_SUCCESS_RANGE[2]) / SlideConst.QTE_TIME

			setLocalScale(slot1_2:Find("animroot/Centres"), Vector3(slot5, slot5, slot5))
			setAnchoredPosition(slot1_2, {
				x = slot0_1.gameConfig.qte_position[slot5_1][1],
				y = slot0_1.gameConfig.qte_position[slot5_1][2]
			})
			setActive(slot1_2, true)

			slot6_2 = slot1_2:Find("animroot/Trigger")
			slot7_2 = 0
			slot8 = Timer.New(function ()
				if SlideConst.QTE_TIME <= slot7_2 then
					slot0_1.timerList[slot5_1]:Stop()
					setActive(slot1_2, false)

					return
				end

				slot7_2 = slot7_2 + 0.016666666666666666
				slot6_2.localScale = Vector3.Lerp(Vector3(1, 1, 1), Vector3(0, 0, 0), slot7_2 / SlideConst.QTE_TIME)
			end, 0.016666666666666666, -1)

			slot8:Start()

			slot0_1.timerList[slot5_1] = slot8

			onButton(slot0_1, slot1_2, function ()
				slot0_1.timerList[slot5_1]:Stop()

				if SlideConst.QTE_SUCCESS_RANGE[1] <= slot7_2 and slot7_2 <= SlideConst.QTE_SUCCESS_RANGE[2] then
					slot0_1.resultList[slot5_1] = true

					setActive(slot1_2:Find("animroot/Result/Hit"), true)
				else
					slot0_1.resultList[slot5_1] = false

					setActive(slot1_2:Find("animroot/Result/Miss"), true)
				end
			end)
			table.insert(slot0_1.ltList, LeanTween.delayedCall(slot5_1 == SlideConst.QTE_COUNT and SlideConst.QTE_TIME or SlideConst.QTE_INTERVAL, System.Action(slot0)).uniqueId)
		end)
	end

	seriesAsync(slot1, function ()
		slot0_1:EndQTE()
	end)
	slot0_1.speedComp:SetTimelineSpeed(SlideConst.QTE_SLOW_SPEED)
end

slot0_0.EndQTE = function(slot0_1)
	local slot2
	slot0_1.speedComp:SetTimelineSpeed(1)

	slot0_1.catchSuccess = true

	for slot4 = 1, SlideConst.QTE_COUNT do
		if not slot0_1.resultList[slot4] then
			slot0_1.catchSuccess = false

			break
		end
	end

	setActive(slot0_1.endUI, true)

	slot2 = slot0_1.endUI

	setActive(slot2:Find("Title/Victory"), slot0_1.catchSuccess)

	slot2 = slot0_1.endUI

	setActive(slot2:Find("Title/Defeat"), not slot0_1.catchSuccess)
	onDelayTick(function ()
		quickPlayAnimation(slot0_1.endUI, "Anim_Dorm3d_volleyball_end_out")
		onDelayTick(function ()
			setActive(slot0_1.endUI, false)
		end, 0.1)
	end, 1.167)
end

slot0_0.StartGame = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:PlayTimeline(slot0_1.gameConfig.perform_ready, slot0)
		end,
		function (slot0)
			slot0_1:PlayTimeline(slot0_1.gameConfig.perform_down, slot0)
		end,
		function (slot0)
			slot0_1:PlayTimeline(slot0_1.gameConfig.perform_catch, slot0)
		end,
		function (slot0)
			if slot0_1.catchSuccess then
				slot0_1:PlayTimeline(slot0_1.gameConfig.perform_success, slot0)
			else
				slot0_1:PlayTimeline(slot0_1.gameConfig.perform_fail, slot0)
			end
		end
	}, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
end

slot0_0.PlayTimeline = function(slot0_1, slot1, slot2_1)
	local slot4_1
	slot4_1 = slot0_1.timelineDic[slot1].director

	GetOrAddComponent(slot0_1.timelineDic[slot1].seq, "DftCommonSignalReceiver"):SetCommonEvent(function (slot0_2)
		switch(slot0_2.stringParameter, {
			PrepareQTE = function ()
				slot0_1:ShowCountDown()
			end,
			StartQTE = function ()
				slot0_1:StartQTE()
			end,
			TimelineEnd = function ()
				slot4_1:Stop()
				existCall(slot2_1)
			end,
			Vibrate = function ()
			end
		}, function ()
			warning("other event trigger:" .. slot0_2.stringParameter)
		end)
	end)
	slot4_1:Play()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.ltList) do
		if LeanTween.isTweening(slot5) then
			LeanTween.cancel(slot5)
		end
	end

	for slot4, slot5 in pairs(slot0.timerList) do
		slot5:Stop()
	end

	seriesAsync(underscore.map(slot0.sceneInfo, function (slot0_2)
		return function (slot0)
			SceneOpMgr.Inst:UnloadSceneAsync(slot0_2.path, slot0_2.name, slot0)
		end
	end), function ()
	end)
end

return slot0_0
