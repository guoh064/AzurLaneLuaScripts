local slot0_0
slot0_0 = class("IslandSceneSwitcher", import(".IslandSceneLoader"))

slot0_0.LoadProgressUI = function(slot0_1, slot1, slot2)
	seriesAsync({
		function (slot0_2)
			local slot2
			slot2 = IslandAssetLoadDispatcher.Instance
			slot0_1.progressLoadingId = slot2:Enqueue("ui/IslandSceneLoader", "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				local slot2
				slot2 = FrameAsyncInstantiateManager.Instance
				slot0_1.loadingInstID = slot2:EnqueueInstantiate(slot0, function (slot0)
					setParent(slot0, pg.UIMgr.GetInstance().UIMain)

					slot0_1.progressUI = slot0
					slot0_1.curtain = slot0_1.progressUI.transform:Find("curtain")

					setActive(slot0_1.progressUI, true)
					slot0_2()
				end)
			end), true, true)
		end,
		function (slot0)
			slot0_1:PlayFadeIn(slot0)
		end
	}, slot2)
end

slot0_0.PlayFadeIn = function(slot0, slot1)
	local slot2_1
	setActive(slot0.curtain, true)

	slot2_1 = GetOrAddComponent(slot0.curtain, typeof(CanvasGroup))
	slot2_1.alpha = 0

	LeanTween.value(go(slot0.curtain), 0, 1, 0.5):setOnUpdate(System.Action_float(function (slot0)
		slot2_1.alpha = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot0_0.PlayFadeOut = function(slot0, slot1)
	local slot2_1
	slot2_1 = GetOrAddComponent(slot0.curtain, typeof(CanvasGroup))
	slot2_1.alpha = 1

	LeanTween.value(go(slot0.curtain), 1, 0, 0.5):setOnUpdate(System.Action_float(function (slot0)
		slot2_1.alpha = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot0_0.LoadScene = function(slot0_1, slot1, slot2_1)
	slot0_1:LoadSceneWithProgress(slot1, function (slot0)
		if slot0 == 1 then
			slot0_1:PlayFadeOut(slot2_1)
		end
	end)
end

slot0_0.UnloadProgressUI = function(slot0)
	if not slot0.canUnloadProgressUI then
		return
	end

	if slot0.progressUI then
		Object.Destroy(slot0.progressUI)

		slot0.progressUI = nil
	end
end

slot0_0.UnLoad = function(slot0_1, slot1)
	if slot1 then
		slot0_0.super.UnLoad(slot0_1)
		slot0_1:Clear()

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1:PlayFadeIn(slot0)
		end,
		function (slot0)
			slot0_0.super.UnLoad(slot0_1)
			slot0()
		end,
		function (slot0)
			slot0_1:PlayFadeOut(slot0)
		end
	}, function ()
		slot0_1:Clear()
	end)
end

slot0_0.Clear = function(slot0)
	slot0.canUnloadProgressUI = true

	if LeanTween.isTweening(go(slot0.curtain)) then
		LeanTween.cancel(go(slot0.curtain))
	end

	slot0:UnloadProgressUI()

	if slot0.loadingInstID then
		FrameAsyncInstantiateManager.Instance:Cancel(slot0.loadingInstID)

		slot0.loadingInstID = nil
	end

	if slot0.progressLoadingId then
		IslandAssetLoadDispatcher.Instance:Cancel(slot0.progressLoadingId)

		slot0.progressLoadingId = nil
	end
end

return slot0_0
