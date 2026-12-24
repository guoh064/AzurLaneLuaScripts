local slot0, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0 = class("CardCarouselPerspective")
slot1_0 = typeof("UnityEngine.CanvasRenderer")
slot3_0 = {
	typeof("System.Int32")
}
slot4_0 = {
	0
}

slot5_0 = function(slot0)
	local slot1, slot2
	slot1, slot2 = pcall(ReflectionHelp.RefGetProperty, slot1_0, "popMaterialCount", slot0)

	if slot1 and type(slot2) == "number" then
		return slot2
	end

	return 0
end

slot6_0 = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	if IsNil(slot0) then
		return
	end

	slot6 = slot0:GetInstanceID()

	if slot1[slot6] then
		return
	end

	slot1[slot6] = true

	slot0:SetMatrix("_CardWorldToLocal", slot2)
	slot0:SetMatrix("_CardLocalToWorld", slot3)
	slot0:SetFloat("_CardHalfWidth", slot4)
	slot0:SetFloat("_CardPerspective", slot5)
end

slot0.Ctor = function(slot0, slot1, slot2)
	assert(not IsNil(slot2), "CardCarouselPerspective: materialTemplate is nil")

	slot0.root = slot1
	slot0.strength = 0
	slot0.bindings = {}
	slot0.materials = {}
	slot0.disposed = false
	slot0.materialTemplate = slot2

	slot0:Refresh()

	slot0.renderHandle = LateUpdateBeat:CreateListener(slot0.Render, slot0)

	LateUpdateBeat:AddListener(slot0.renderHandle)
end

slot0.Refresh = function(slot0)
	local slot7, slot8, slot9, slot10
	for slot5, slot6 in ipairs(slot0.root:GetComponentsInChildren(typeof(UnityEngine.UI.Graphic), true):ToTable()) do
		slot7 = slot6:GetInstanceID()

		if not slot0.bindings[slot7] then
			slot8 = slot6.material
			slot9 = slot8:GetInstanceID()

			if not slot0.materials[slot9] then
				slot10 = Material.New(slot0.materialTemplate)

				slot10:CopyPropertiesFromMaterial(slot8)

				slot0.materials[slot9] = slot10
			end

			slot0.bindings[slot7] = {
				graphic = slot6,
				original = slot8
			}
			slot6.material = slot10
		end
	end
end

slot0.Apply = function(slot0, slot1)
	slot0.strength = slot1
end

slot0.Render = function(slot0)
	local slot1, slot2, slot3, slot4, slot10, slot11
	if slot0.disposed then
		return
	end

	if IsNil(slot0.root) then
		slot0:Dispose()

		return
	end

	if not go(slot0.root).activeInHierarchy then
		return
	end

	slot1 = slot0.root.worldToLocalMatrix
	slot2 = slot0.root.localToWorldMatrix
	slot3 = slot0.root.sizeDelta.x * 0.5
	slot4 = {}

	for slot8, slot9 in pairs(slot0.bindings) do
		slot10 = slot9.graphic

		if not IsNil(slot10) and slot10.isActiveAndEnabled then
			slot6_0(slot10.material, slot4, slot1, slot2, slot3, slot0.strength)
			slot6_0(slot10.materialForRendering, slot4, slot1, slot2, slot3, slot0.strength)

			slot11 = slot10.canvasRenderer

			if slot9.popMaterialCount == nil then
				slot9.popMaterialCount = slot5_0(slot11)
			end

			for slot15 = 0, slot9.popMaterialCount - 1 do
				slot4_0[1] = slot15

				slot6_0(ReflectionHelp.RefCallMethodEx(slot1_0, "GetPopMaterial", slot11, slot3_0, slot4_0), slot4, slot1, slot2, slot3, slot0.strength)
			end
		end
	end
end

slot0.Dispose = function(slot0)
	if slot0.disposed then
		return
	end

	slot0.disposed = true

	if slot0.renderHandle then
		LateUpdateBeat:RemoveListener(slot0.renderHandle)

		slot0.renderHandle = nil
	end

	for slot4, slot5 in pairs(slot0.bindings) do
		if not IsNil(slot5.graphic) then
			slot5.graphic.material = slot5.original
		end
	end

	for slot4, slot5 in pairs(slot0.materials) do
		Object.Destroy(slot5)
	end

	slot0.bindings = {}
	slot0.materials = {}
end

return slot0
