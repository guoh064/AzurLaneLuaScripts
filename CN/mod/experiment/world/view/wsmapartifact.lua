slot0 = class("WSMapArtifact", import("...BaseEntity"))
slot0.Fields = {
	theme = "table",
	prefab = "string",
	request = "table",
	transform = "userdata",
	attachment = "table",
	moduleTF = "userdata",
	item_info = "table"
}

slot0.Build = function(slot0)
	slot0.transform = GetOrAddComponent(GameObject.New(), "RectTransform")
	slot0.transform.name = "model"
end

slot0.Dispose = function(slot0)
	slot0:Unload()
	Destroy(slot0.transform)
	slot0:Clear()
end

slot0.Setup = function(slot0, slot1, slot2, slot3)
	assert(not slot0.item_info)

	slot0.item_info = slot1
	slot0.theme = slot2
	slot0.attachment = slot3

	slot0:Load()
end

slot0.Load = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.item_info[3]
	slot0_1.prefab = slot1
	slot2 = slot0_1:GetLoader()
	slot0_1.request = slot2:GetPrefab(WorldConst.ResChapterPrefab .. slot1, slot1, true, function (slot0)
		slot0_1.moduleTF = tf(slot0)

		slot0_1.moduleTF:SetParent(slot0_1.transform, false)
		slot0_1:Init()
	end)
end

slot0.Unload = function(slot0)
	slot0.prefab = nil
	slot0.moduleTF = nil

	if slot0.request then
		slot0:GetLoader():CancelRequest(slot0.request)

		slot0.request = nil
	end
end

slot0.Init = function(slot0)
	local slot1
	slot1 = slot0.moduleTF:GetComponent(typeof(UnityEngine.UI.Graphic))

	if not IsNil(slot1) then
		slot1.raycastTarget = false
	end

	for slot6, slot7 in ipairs(slot0.moduleTF:GetComponentsInChildren(typeof(UnityEngine.UI.Graphic), true):ToTable()) do
		slot7.raycastTarget = false
	end

	slot3 = Vector2.zero
	slot4 = Vector3.one
	slot5 = Vector3.zero

	if slot0.attachment then
		slot3 = slot0.attachment:GetDeviation()
		slot4 = slot0.attachment:GetScale()
		slot5 = slot0.attachment:GetMillor() and Vector3(0, 180, 0) or Vector3.zero
	else
		slot3 = Vector2(slot0.item_info[4], slot0.item_info[5])
	end

	slot0.transform.anchoredPosition = slot3
	slot0.transform.localScale = slot4
	slot0.transform.localEulerAngles = slot5
end

return slot0
