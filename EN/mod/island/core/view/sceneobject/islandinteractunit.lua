local slot0_0
slot0_0 = class("IslandInteractUnit", import(".IslandSceneUnit"))

slot0_0.OnAttach = function(slot0_1, slot1)
	local slot2
	slot2 = slot1 or slot0_1._go
	slot0_1.signalReceiver = GetOrAddComponent(slot2, "DftCommonSignalReceiver")

	slot0_1.signalReceiver:SetCommonEvent(function (slot0)
		if slot0_1.ignoreSignal then
			return
		end

		switch(slot0.stringParameter, {
			TimelineEnd = function ()
				slot0_1:Op("WorldObjectInterActionEnd", slot0_1.id, slot0_1.view.player.id)
			end
		})
	end)

	slot0_1.director = GetOrAddComponent(slot2, typeof(UnityEngine.Playables.PlayableDirector))
	slot0_1.cachePlayerTransformInfoDic = {}
end

slot0_0.SetTimelineDic = function(slot0, slot1)
	slot0.timelineDic = slot1
end

slot0_0.GetTargetRoot = function(slot0)
	return slot0._go.transform
end

slot0_0.GetPlayerParent = function(slot0, slot1)
	return slot0:GetTargetRoot()
end

slot0_0.StartInteract = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7
	slot6 = slot0.data:GetTimeline()[slot3]
	slot7 = slot0.data:GetBlackboardParam()[slot3]

	if slot4 then
		slot0.director:Stop()
	end

	slot1:ActiveOrDisactive(false)

	if slot5 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("inProgress", true)

		slot0.ignoreSignal = false
	else
		slot0.ignoreSignal = true
	end

	slot0:SetPlayerTransform(slot1, slot0:GetPlayerParent(slot2))

	if slot7 and #slot7 > 1 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue(slot7[1], slot7[2])
	end

	slot0.director.playableAsset = slot0.timelineDic[slot3]
	slot0.director.extrapolationMode = slot6.is_loop == 1 and UnityEngine.Playables.DirectorWrapMode.Loop or UnityEngine.Playables.DirectorWrapMode.None

	slot0:BindPlayer(slot2, slot1)
	slot0:BindSelf(slot6)

	slot0.director.enabled = true

	slot0.director:Play()
end

slot0_0.EndInteract = function(slot0, slot1, slot2, slot3, slot4)
	if slot3 then
		slot0.director.time = slot0.director.extrapolationMode == UnityEngine.Playables.DirectorWrapMode.None and slot0.director.duration or 0

		slot0.director:Evaluate()
		slot0.director:Stop()

		slot0.director.enabled = false
	end

	slot0:BindPlayer(slot2, nil)

	if slot1 then
		slot1:ActiveOrDisactive(true)
	end

	if slot4 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("inProgress", false)
	end

	slot0:RevertPlayerTransform(slot1)
end

slot0_0.InitStatus = function(slot0, slot1, slot2, slot3)
	if slot3 and #slot3 > 1 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue(slot3[1], slot3[2])
	end

	slot0.director.playableAsset = slot0.timelineDic[slot1]

	slot0:BindSelf(slot2)

	slot0.ignoreSignal = true
	slot0.director.enabled = true

	slot0.director:Play()

	slot0.director.time = slot0.director.duration

	slot0.director:Evaluate()
	slot0.director:Stop()
end

slot0_0.BindSelf = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot9, slot10, slot11, slot12, slot13
	slot2 = TimelineHelper.GetGroupTracks(slot0.director):ToTable()

	if #slot2 > 0 then
		slot3 = TimelineHelper.GetChildTracks(slot2[1]):ToTable()

		for slot7_1, slot8 in ipairs(slot3) do
			slot9, slot10 = table.Find(slot1.binding_track, function (slot0, slot1)
				return slot1 == slot7_1
			end)

			if slot10 ~= nil then
				slot11 = slot1.binding_path[slot10]
				slot12 = slot11 == "" and slot0:GetTargetRoot()
				slot12 = slot12 or slot0:GetTargetRoot():Find(slot11)

				if slot12 then
					TimelineHelper.SetAutoBinding(slot0.director, slot8, go(slot12))
				end
			end
		end

		slot4 = ipairs
		slot5 = slot1.control_binding or {}

		for slot7, slot8 in slot4(slot5) do
			slot10 = slot8[2]
			slot11 = slot8[3]
			slot11 = slot11 or ""
			slot12 = slot3[slot8[1]]

			if slot12 and slot10 and slot10 > 0 then
				slot13 = slot11 == "" and slot0:GetTargetRoot()
				slot13 = slot13 or slot0:GetTargetRoot():Find(slot11)

				if slot13 then
					TimelineHelper.SetControlBinding(slot0.director, slot12, slot10 - 1, go(slot13))
				end
			end
		end
	end
end

slot0_0.BindPlayer = function(slot0, slot1, slot2)
	slot0:BindCharacterTracks(slot0:GetRootGroup(slot0_0.ROOT_GROUP_COMMANDER), slot1, slot2)
end

slot0_0.ROOT_GROUP_ITEM = 1
slot0_0.ROOT_GROUP_COMMANDER = 2
slot0_0.ROOT_GROUP_EXTROVERT = 3
slot0_0.ROOT_GROUP_INTROVERT = 4

slot0_0.GetRootGroup = function(slot0, slot1)
	local slot3
	slot3 = TimelineHelper.GetGroupTracks(slot0.director):ToTable()[slot1]

	if not slot3 then
		warning(string.format("timeline missing root group index=%d (unit=%s)", slot1, tostring(slot0.id)))
	end

	return slot3
end

slot0_0.BindCharacterTracks = function(slot0, slot1, slot2, slot3)
	local slot5, slot7
	if not slot1 then
		return
	end

	slot5 = TimelineHelper.GetChildTracks(slot1):ToTable()[slot2]

	if not slot5 then
		return
	end

	slot6 = TimelineHelper.GetChildTracks(slot5)
	slot7 = slot6
	slot6 = slot6.ToTable(slot7)
	slot7 = slot3 and slot3._go
	slot8 = slot3 and go(slot3._go.transform:GetChild(0))

	for slot12, slot13 in ipairs(slot6) do
		if slot12 == 1 then
			TimelineHelper.SetAutoBinding(slot0.director, slot13, slot7)
		else
			TimelineHelper.SetAutoBinding(slot0.director, slot13, slot8)
		end
	end
end

slot0_0.SetShipTransform = function(slot0, slot1, slot2)
	slot0.cacheShipTransformInfoDic = slot0.cacheShipTransformInfoDic or {}
	slot0.cacheShipTransformInfoDic[slot1.id] = {
		position = slot1._tf.position,
		rotation = slot1._tf.rotation
	}

	setParent(slot1._tf, slot0:GetPlayerParent(slot2))

	slot1._tf.localPosition = Vector3.zero
	slot1._tf.localRotation = Quaternion.identity
end

slot0_0.RevertShipTransform = function(slot0, slot1)
	local slot2
	if not slot0.view or not slot1 or not slot1._tf then
		return
	end

	slot2 = slot0.cacheShipTransformInfoDic
	slot2 = slot2 and slot0.cacheShipTransformInfoDic[slot1.id]

	if not slot2 then
		return
	end

	setParent(slot1._tf, slot0.view.root)

	slot1._tf.position = slot2.position
	slot1._tf.rotation = slot2.rotation
	slot0.cacheShipTransformInfoDic[slot1.id] = nil
end

slot0_0.StartShipInteract = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot10, slot11, slot12, slot13
	slot5 = slot0.data:GetTimeline()[slot3]
	slot6 = slot0.data:GetBlackboardParam()[slot3]

	slot1:ActiveOrDisactive(false)

	if slot4 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("inProgress", true)

		slot0.ignoreSignal = false
	else
		slot0.ignoreSignal = true
	end

	slot11 = slot0
	slot10 = slot0.GetPlayerParent

	slot0:SetPlayerTransform(slot1, slot10(slot11, 1))

	for slot10, slot11 in ipairs(slot2) do
		slot11:ActiveOrDisactive(false)
		slot11:PauseBt()
		slot0:SetShipTransform(slot11, slot10 + 1)
	end

	if slot6 and #slot6 > 1 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue(slot6[1], slot6[2])
	end

	slot0.director.playableAsset = slot0.timelineDic[slot3]
	slot0.director.extrapolationMode = slot5.is_loop == 1 and UnityEngine.Playables.DirectorWrapMode.Loop or UnityEngine.Playables.DirectorWrapMode.None

	slot0:BindCharacterTracks(slot0:GetRootGroup(slot0_0.ROOT_GROUP_COMMANDER), 1, slot1)

	for slot10, slot11 in ipairs(slot2) do
		slot12 = slot11.data:GetPersonality()
		slot13 = slot12 == 1 and slot0_0.ROOT_GROUP_EXTROVERT
		slot13 = slot13 or slot12 == 2 and slot0_0.ROOT_GROUP_INTROVERT

		assert(slot13, "ship personality invalid: " .. tostring(slot12))
		slot0:BindCharacterTracks(slot0:GetRootGroup(slot13), slot10 + 1, slot11)
	end

	slot0:BindSelf(slot5)

	slot0.director.enabled = true

	slot0.director:Play()
end

slot0_0.EndShipInteract = function(slot0, slot1, slot2, slot3, slot4)
	local slot8, slot9, slot10, slot11
	if slot3 then
		slot0.director.time = slot0.director.extrapolationMode == UnityEngine.Playables.DirectorWrapMode.None and slot0.director.duration or 0

		slot0.director:Evaluate()
		slot0.director:Stop()

		slot0.director.enabled = false
	end

	slot8 = 1
	slot9 = nil

	slot0:BindCharacterTracks(slot0:GetRootGroup(slot0_0.ROOT_GROUP_COMMANDER), slot8, slot9)

	for slot8, slot9 in ipairs(slot2) do
		slot10 = slot9.data
		slot10 = slot10 and slot9.data.GetPersonality and slot9.data:GetPersonality()
		slot11 = slot10 == 1 and slot0_0.ROOT_GROUP_EXTROVERT
		slot11 = slot11 or slot10 == 2 and slot0_0.ROOT_GROUP_INTROVERT

		if slot11 then
			slot0:BindCharacterTracks(slot0:GetRootGroup(slot11), slot8 + 1, nil)
		end

		slot9:ActiveOrDisactive(true)
		slot9:RestartBt()
		slot0:RevertShipTransform(slot9)
	end

	slot1:ActiveOrDisactive(true)

	if slot4 then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("inProgress", false)
	end

	slot0:RevertPlayerTransform(slot1)
end

slot0_0.SetPlayerTransform = function(slot0, slot1, slot2)
	slot0.cachePlayerTransformInfoDic[slot1.id] = {
		position = slot1._tf.position,
		rotation = slot1._tf.rotation
	}

	setParent(slot1._tf, slot2)

	slot1._tf.localPosition = Vector3.zero
	slot1._tf.localRotation = Quaternion.identity
	GetOrAddComponent(slot1._go, typeof(UnityEngine.Animator)).enabled = true
end

slot0_0.RevertPlayerTransform = function(slot0, slot1)
	if not slot0.view or not slot1 or not slot1._tf or not slot0.cachePlayerTransformInfoDic[slot1.id] then
		return
	end

	setParent(slot1._tf, slot0.view.root)

	slot1._tf.position = slot0.cachePlayerTransformInfoDic[slot1.id].position
	slot1._tf.rotation = slot0.cachePlayerTransformInfoDic[slot1.id].rotation
	GetOrAddComponent(slot1._go, typeof(UnityEngine.Animator)).enabled = false
	slot0.cachePlayerTransformInfoDic[slot1.id] = nil
end

return slot0_0
