local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("IslandTimelineMgr", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.getUIName = function(slot0)
	return "IslandTimelineUI"
end

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0.poolMgr = slot1

	slot0_0.super.Ctor(slot0, slot2, slot3, slot4)
end

slot0_0.OnLoaded = function(slot0)
	slot0.skipBtn = slot0._tf:Find("adapt/skip_button")
	slot0.maskCG = slot0._tf:Find("mask"):GetComponent(typeof(CanvasGroup))
	slot0.state = slot1_0
end

slot0_0.GetPoolMgr = function(slot0)
	return slot0.poolMgr
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.skipBtn, function ()
		if not slot0_1:IsPlaying() then
			return
		end

		slot0_1:Stop()
	end, SFX_PANEL)
end

slot0_0.IsPlaying = function(slot0)
	return slot0.state == slot2_0
end

slot0_0.Show = function(slot0_1, slot1, slot2, slot3)
	if slot0_1:IsPlaying() then
		return
	end

	slot0_0.super.Show(slot0_1)

	slot0_1.state = slot2_0
	slot0_1.callback = slot3
	slot0_1.loadCharacterList = {}

	slot0_1:PlaySceneTimeline(slot1, slot2, function ()
		slot0_1:Stop()
	end)
end

slot0_0.PlaySceneTimeline = function(slot0_1, slot1, slot2_1, slot3)
	local slot4_1, slot5_1
	setActive(slot0_1.skipBtn, false)

	slot4_1 = pg.island_scene_timeline[slot1]

	assert(slot4_1, "island_scene_timeline >>>>" .. slot1)

	slot5_1 = IslandSceneSwitcher.New()

	slot0_1:Mask()
	seriesAsync({
		function (slot0_2)
			slot5_1:Load(slot4_1.name, nil, {
				function (slot0)
					slot0()
					slot0_2()
				end
			}, 2)
		end,
		function (slot0)
			slot0_1:ApplyReplace(slot4_1, slot2_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			setActive(slot0_1.skipBtn, true)
			slot0_1:PlayTimeline(slot4_1.sequence, slot0)
		end,
		function (slot0)
			if not slot0_1:IsPlaying() then
				slot0()

				return
			end

			slot0_1:UnloadCharacter()
			slot0_1:RevertReplace()
			slot5_1:UnLoad()
			_IslandCore:GetView().weatherSystem:Play()
			gcAll(false)
			SceneOpMgr.Inst:SetActiveSceneByIndex(1)
			slot0()
		end
	}, slot3)

	slot0_1.sceneLoader = slot5_1
end

slot0_0.RevertReplace = function(slot0)
	local slot6
	slot1 = ipairs
	slot2 = slot0.revertGo or {}

	for slot4, slot5 in slot1(slot2) do
		setParent(slot5.go, slot5.container)

		slot5.go.transform.localPosition = slot5.position
		slot5.go.transform.localEulerAngles = slot5.rotation
		slot5.go.transform.localScale = slot5.scale

		if _IslandCore and slot5.unitId >= 0 then
			slot6 = slot5.unitId == 0 and _IslandCore:GetView().player
			slot6 = slot6 or _IslandCore:GetView():GetUnitModule(slot5.unitId)

			if slot6 then
				slot6:Enable()
			end
		end
	end

	slot0.revertGo = {}
end

slot0_0.ApplyReplace = function(slot0_1, slot1, slot2_1, slot3)
	local slot4
	slot0_1:ReplcaeCamTracks(slot1.sequence)

	if #slot1.obj <= 0 then
		slot3()

		return
	end

	slot4 = {}
	slot0_1.revertGo = {}

	for slot8, slot9_1 in ipairs(slot1.obj) do
		local slot10_1
		slot10_1 = slot1.tracks[slot8]

		table.insert(slot4, function (slot0)
			slot0_1:ReplaceTimelineRes(slot9_1, slot10_1, slot2_1, slot0)
		end)
	end

	parallelAsync(slot4, slot3)
end

slot0_0.ReplaceTimelineRes = function(slot0_1, slot1, slot2_1, slot3_1, slot4)
	local slot8, slot10, slot12, slot13, slot14, slot5_1, slot6_1, slot7_1, slot9_1, slot11_1
	slot5_1 = slot1[1]
	slot6_1 = BuildVector3(slot1[2])
	slot7_1 = BuildVector3(slot1[3])
	slot8 = slot1[4][1]
	slot9_1 = slot1[4][2]
	slot10 = {}
	slot11_1 = nil
	slot12 = false
	slot13 = -1

	if slot8 == IslandConst.TIMELINE_REPLACE_TYPE_CREATE then
		table.insert(slot10, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadCharacter(slot9_1, function (slot0)
				slot11_1 = slot0

				slot0_2()
			end)
		end)
	elseif slot8 == IslandConst.TIMELINE_REPLACE_TYPE_PLAYER then
		if _IslandCore then
			slot14 = _IslandCore:GetView().player

			if slot14 then
				slot13 = 0

				slot14:Disable()

				slot11_1 = slot14._go
			end
		end

		slot12 = true
	elseif slot8 == IslandConst.TIMELINE_REPLACE_TYPE_GEN_OBJ then
		if _IslandCore then
			slot14 = _IslandCore:GetView():GetUnitModule(slot9_1)

			if slot14 then
				slot13 = slot14.id

				slot14:Disable()

				slot11_1 = slot14._go
			end
		end

		slot12 = true
	elseif slot8 == IslandConst.TIMELINE_REPLACE_TYPE_STATIC_OBJ then
		slot11_1 = GameObject.Find(slot9_1)
		slot12 = true
	elseif slot8 == IslandConst.TIMELINE_REPLACE_TYPE_CODE_OBJ then
		table.insert(slot10, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadCharacter(slot3_1[1], function (slot0)
				slot11_1 = slot0

				slot0_2()
			end)
		end)
	end

	if slot12 and slot11_1 then
		table.insert(slot0_1.revertGo, {
			go = slot11_1,
			container = slot11_1.transform.parent,
			position = slot11_1.transform.localPosition,
			rotation = slot11_1.transform.localEulerAngles,
			scale = slot11_1.transform.localScale,
			unitId = slot13
		})
	end

	table.insert(slot10, function (slot0)
		if not slot11_1 then
			slot0()

			return
		end

		setActive(slot11_1, true)
		setParent(slot11_1, GameObject.Find(slot5_1))

		slot11_1.transform.localPosition = slot6_1
		slot11_1.transform.localEulerAngles = slot7_1

		slot0_1:ReplaceTracks(slot11_1, slot2_1, slot0)
	end)
	seriesAsync(slot10, slot4)
end

slot4_0 = function(slot0, slot1)
	local slot3
	if slot1 == "Animator" then
		slot3 = slot0.transform:GetChild(0):GetComponent(typeof(Animator))

		if slot3 then
			return slot3
		end

		return GetOrAddComponent(slot0, typeof(Animator))
	elseif slot1 == "Transform" then
		return slot0.transform
	else
		return slot0
	end
end

slot0_0.ReplaceTracks = function(slot0, slot1, slot2, slot3)
	local slot4, slot10, slot11, slot12, slot13, slot19, slot20
	slot4 = {}

	for slot8, slot9 in ipairs(slot2) do
		slot10 = slot9[1]
		slot11 = slot9[2]
		slot12 = slot9[3]

		if not slot4[slot10] then
			slot4[slot10] = {}
		end

		table.insert(slot4[slot10], {
			slot11,
			slot12
		})
	end

	for slot8, slot9 in pairs(slot4) do
		slot11 = GameObject.Find(slot8):GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
		slot12 = TimelineHelper.GetTimelineTracks(slot11):ToTable()
		slot13 = {}

		for slot17, slot18 in ipairs(slot12) do
			slot13[slot18.name] = slot18
		end

		for slot17, slot18 in ipairs(slot9) do
			slot19 = tonumber(slot18[1])
			slot20 = slot19 and slot12[slot19 + 1]
			slot20 = slot20 or slot13[slot18[1]]

			if slot20 then
				TimelineHelper.SetSceneBinding(slot11, slot20, slot4_0(slot1, slot18[2]))
			end
		end
	end

	slot3()
end

slot0_0.ReplcaeCamTracks = function(slot0, slot1)
	local slot2
	slot2 = GameObject.Find(slot1)

	if not slot2 then
		return
	end

	for slot7, slot8 in ipairs(slot2.transform:GetComponentsInChildren(typeof(UnityEngine.Playables.PlayableDirector), true):ToTable()) do
		for slot13, slot14 in ipairs(TimelineHelper.GetTimelineTracks(slot8):ToTable()) do
			if slot14:GetType():ToString() == "CinemachineTrack" then
				TimelineHelper.SetSceneBinding(slot8, slot14, IslandCameraMgr.instance.cinemachineBrain)
			end
		end
	end
end

slot0_0.LoadCharacter = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = pg.island_unit_character[slot1]
	slot4 = slot0_1:GetPoolMgr()

	slot4:GetCharacter(slot3_1.model, slot3_1.animator, function (slot0)
		table.insert(slot0_1.loadCharacterList, {
			data = slot3_1,
			go = slot0
		})
		slot2_1(slot0)
	end)
end

slot0_0.UnloadCharacter = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.loadCharacterList) do
		slot0:GetPoolMgr():ReturnCharacter(slot6.data.model, slot6.data.animator, slot6.go)
	end

	slot0.loadCharacterList = {}
end

slot0_0.Mask = function(slot0)
	slot0.maskCG.alpha = 1
	slot0.maskCG.blocksRaycasts = true
end

slot0_0.UnMask = function(slot0)
	slot0.maskCG.alpha = 0
	slot0.maskCG.blocksRaycasts = false
end

slot0_0.PlayTimeline = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1, slot5_1
	if not slot0_1:IsPlaying() then
		slot2_1()

		return
	end

	slot0_1:UnMask()

	slot3 = GameObject.Find(slot1)

	assert(slot3, slot1)

	if not slot3 then
		return
	end

	slot4_1 = slot3:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
	slot5_1 = GetOrAddComponent(slot3, "DftCommonSignalReceiver")

	slot5_1:SetCommonEvent(function (slot0)
		if slot0.stringParameter == "TimelineEnd" then
			slot4_1:Stop()
			slot5_1:SetCommonEvent(nil)

			slot0_1.dftCommonSignalReceiver = nil
			slot0_1.playableDirector = nil

			slot2_1()
		end
	end)
	slot4_1:Play()

	slot0_1.playableDirector = slot4_1
	slot0_1.dftCommonSignalReceiver = slot5_1
end

slot0_0.Stop = function(slot0)
	slot0:UnloadCharacter()
	slot0:RevertReplace()

	if slot0.playableDirector then
		slot0.playableDirector:Stop()

		slot0.playableDirector = nil
	end

	if slot0.dftCommonSignalReceiver then
		slot0.dftCommonSignalReceiver:SetCommonEvent(nil)

		slot0.dftCommonSignalReceiver = nil
	end

	if slot0.sceneLoader then
		slot0.sceneLoader:UnLoad()
		SceneOpMgr.Inst:SetActiveSceneByIndex(1)

		slot0.sceneLoader = nil
	end

	if slot0.callback then
		slot0.callback()
	end

	slot0.callback = nil
	slot0.state = slot3_0

	slot0:Hide()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:UnMask()
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Stop()
	end
end

return slot0_0
