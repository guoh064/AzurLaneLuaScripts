local slot0_0
slot0_0 = class("DormIkShortTimelineSystem", import("view.dorm3d.Core.BaseSystem"))
slot0_0.PLAY = "DormIkShortTimelineSystem.PLAY"
slot0_0.STOP = "DormIkShortTimelineSystem.STOP"

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.PLAY, function (slot0, slot1, slot2)
		slot0_1:Play(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.STOP, function ()
		slot0_1:Stop()
	end)
end

slot0_0.Play = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1, slot4_1
	if slot0_1.playback then
		warning("[IKS] 短演出正在播放，跳过：" .. slot1_1)

		return slot2_1()
	end

	if not checkABExist(slot1_1) then
		warning("[IKS] 找不到演出 AB：" .. slot1_1)

		return slot2_1()
	end

	slot3_1 = {}
	slot0_1.playback = slot3_1

	slot4_1 = function()
		if slot0_1.playback ~= slot3_1 then
			return
		end

		slot0_1:Stop()
		slot2_1()
	end

	slot5 = slot0_1:GetLoader()
	slot3_1.request = slot5:LoadPrefabWithResult(slot1_1, function (slot0, slot1)
		local slot2, slot3, slot4
		slot3_1.request = slot1

		slot0_1:MoveObjectToBaseScene(slot0)
		slot0.transform:SetPositionAndRotation(Vector3.zero, Quaternion.identity)

		slot0.transform.localScale = Vector3.one
		slot2 = slot0:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
		slot3 = slot0_1:GetCurrentLadyEnv()
		slot4 = TimelineHelper.BindIkShortTimeline(slot2, slot3 and slot3.ladyAnimator, slot0_1:GetCamBrain())

		if slot4 ~= "" then
			warning("[IKS] " .. slot1_1 .. "：" .. slot4)

			return slot4_1()
		end

		slot0_1:Emit(RoomTouchSystem.SUSPEND_TOUCH_PANEL, function ()
			slot3_1.hidTouchPanel = true
		end)

		slot3_1.director = slot2
		slot3_1.onStopped = System.Action_UnityEngine_Playables_PlayableDirector(function ()
			onNextTick(slot4_1)
		end)
		slot2.stopped = slot2.stopped + slot3_1.onStopped
		slot2.extrapolationMode = UnityEngine.Playables.DirectorWrapMode.None
		slot2.time = 0

		slot2:Play()
	end, function ()
		warning("[IKS] 加载演出 Prefab 失败：" .. slot1_1)
		slot4_1()
	end)
end

slot0_0.Stop = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.playback

	if not slot2 then
		return
	end

	slot0.playback = nil
	slot3 = slot2.director

	if slot3 then
		slot3.stopped = slot3.stopped - slot2.onStopped

		slot3:Stop()
	end

	slot0:GetLoader():CancelRequest(slot2.request)

	if slot2.hidTouchPanel and not slot1 then
		slot0:Emit(RoomTouchSystem.RESUME_TOUCH_PANEL)
	end
end

slot0_0.OnDispose = function(slot0)
	slot0:Stop(true)
end

return slot0_0
