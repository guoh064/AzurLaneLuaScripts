local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("GetLive2DRequestPackage", import(".RequestPackage"))
slot1_0 = "_BumpMap"
slot2_0 = "(Instance)"
slot3_0 = nil

slot4_0 = function(slot0)
	local slot2, slot3, slot8, slot9, slot10, slot1_1
	slot1_1 = slot3_0
	slot3_0 = slot1_1 or UnityEngine.MaterialPropertyBlock.New()
	slot1_1 = {}

	slot2 = function(slot0)
		if slot1_1[slot0] then
			return
		end

		slot1_1[slot0] = true

		Object.Destroy(slot0)
	end

	slot3 = slot0:GetComponentsInChildren(typeof(MeshRenderer), true)

	for slot7 = 0, slot3.Length - 1 do
		slot8 = slot3[slot7]
		slot9 = slot8.sharedMaterial

		if not IsNil(slot9) and string.find(slot9.name, slot2_0, 1, true) then
			slot2(slot9)
		end

		slot8:GetPropertyBlock(slot3_0)

		slot10 = slot3_0:GetTexture(slot1_0)

		if not IsNil(slot10) and slot10.name == "" then
			slot2(slot10)
		end
	end

	slot3_0:Clear()
end

slot5_0 = function(slot0, slot1)
	local slot2
	slot2 = pg.PoolMgr.GetInstance():GetPool(slot0, slot1)

	if not slot2 then
		return true
	end

	return not slot2.keep or #slot2.items >= slot2.capacity
end

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.name = slot1
	slot0.async = slot2
	slot0.onLoaded = slot3
end

slot0.OnStart = function(slot0, slot1)
	slot2, slot3 = HXSet.autoHxShiftPath("live2d/" .. slot0.name, "")

	pg.PoolMgr.GetInstance():GetPoolAsset(slot2, slot3, typeof(GameObject), slot0.async, slot1)
end

slot0.OnLoaded = function(slot0)
	slot0.target:SetActive(true)
end

slot0.OnReturn = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0.target
	slot2, slot3 = HXSet.autoHxShiftPath("live2d/" .. slot0.name, "")

	if not IsNil(slot1) and slot5_0(slot2, slot3) then
		slot4, slot5 = pcall(slot4_0, slot1)

		if not slot4 then
			warning("Live2D ReleaseRuntimeObjects failed: " .. tostring(slot5))
		end
	end

	setActiveViaLayer(slot1, true)
	slot1:SetActive(false)
	pg.PoolMgr.GetInstance():ReturnPoolAsset(slot2, slot3, slot1)
end

return slot0
