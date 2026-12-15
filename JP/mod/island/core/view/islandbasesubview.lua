local slot0_0
slot0_0 = class("IslandBaseSubView", import("Mod.Island.Core.View.IslandBaseUnit"))

slot0_0.Init = function(slot0_1, ...)
	local slot1_1
	slot1_1 = packEx(...)

	slot0_1:LoadUI(function (slot0)
		slot0_1:DoInit(slot0, slot1_1)
	end)
end

slot0_0.LoadUI = function(slot0_1, slot1_1)
	local slot2
	slot2 = IslandAssetLoadDispatcher.Instance
	slot0_1.loadingId = slot2:Enqueue("UI/" .. slot0_1:GetUIName(), "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot0_1.insId = FrameAsyncInstantiateManager.Instance:EnqueueInstantiateUI(slot0, slot0_1:GetUIParent(), Vector3.zero, slot1_1)
	end), true, true)
end

slot0_0.DoInit = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._tf = slot1.transform

	slot0_0.super.Init(slot0, slot1)

	slot0._tf.localPosition = Vector3.zero

	slot1.transform:SetAsFirstSibling()
	slot0:OnBeforeLoaded()
	slot0:FirstFlush()
	slot0:Flush(unpackEx(slot2))
	slot0:OnLoaded()
end

slot0_0.OnDispose = function(slot0)
	slot0:UnloadUI()

	slot0._go = nil
	slot0._tf = nil
end

slot0_0.UnloadUI = function(slot0)
	if not IsNil(slot0._go) then
		Object.Destroy(slot0._go)
	end

	if slot0.loadingId then
		IslandAssetLoadDispatcher.Instance:Cancel(slot0.loadingId)

		slot0.loadingId = nil
	end

	if slot0.insId then
		FrameAsyncInstantiateManager.Instance:Cancel(slot0.insId)

		slot0.insId = nil
	end

	slot0.exited = true
end

slot0_0.ShowMsgbox = function(slot0, slot1)
	slot0:GetView():ShowMsgbox(slot1)
end

slot0_0.GetPlayerUnit = function(slot0)
	return slot0:GetView().player
end

slot0_0.CreateSubView = function(slot0, slot1)
	return slot1.New(slot0:GetView())
end

slot0_0.GetUIName = function(slot0)
	assert(false, "overwrite me")
end

slot0_0.GetUIParent = function(slot0, slot1)
	assert(false, "overwrite me")
end

slot0_0.Flush = function(slot0, ...)
end

slot0_0.FirstFlush = function(slot0)
end

slot0_0.OnBeforeLoaded = function(slot0)
end

slot0_0.OnLoaded = function(slot0)
end

return slot0_0
