slot0 = class("MainEffectView")

slot0.Ctor = function(slot0, slot1)
	slot0.tr = slot1
	slot0.loading = false
	slot0.caches = {}
end

slot0.GetEffect = function(slot0, slot1)
	if slot1.propose then
		return "jiehuntexiao"
	end

	return nil
end

slot0.Init = function(slot0, slot1)
	slot0:Load(slot0:GetEffect(slot1))
end

slot0.Refresh = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEffect(slot1)

	if slot2 and slot0.loading then
		slot0:SetDirty(slot2)

		return
	end

	slot0:Load(slot2)
end

slot0.Load = function(slot0_1, slot1_1)
	if slot0_1.effectName and not slot1_1 then
		slot0_1:Clear()

		return
	end

	if not slot1_1 or slot1_1 == slot0_1.effectName then
		return
	end

	slot0_1:Clear()

	slot0_1.loading = true

	slot0_1:LoadEffect(slot1_1, function (slot0)
		slot0_1.loading = false
		slot0.transform.localPosition = Vector3.zero
		slot0.transform.localScale = Vector3.one
		slot0_1.effectGo = slot0
		slot0_1.effectName = slot1_1
	end)

	slot0_1.dirty = nil
end

slot0.LoadEffect = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if slot0_1.caches[slot1_1] then
		slot3 = slot0_1.caches[slot1_1]

		setActive(slot3, true)
		slot2_1(slot3)
	else
		slot3 = ResourceMgr.Inst

		slot3:getAssetAsync("Effect/" .. slot1_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			if slot0_1:IsDirty() then
				slot0_1:Load(slot0_1.dirty)

				return
			end

			slot1 = Object.Instantiate(slot0, slot0_1.tr)
			slot0_1.caches[slot1_1] = slot1

			slot2_1(slot1)
		end), true, true)
	end
end

slot0.SetDirty = function(slot0, slot1)
	slot0.dirty = slot1
end

slot0.IsDirty = function(slot0)
	return slot0.dirty ~= nil
end

slot0.Clear = function(slot0)
	if slot0.effectGo then
		setActive(slot0.effectGo, false)

		slot0.effectGo = nil
	end

	slot0.effectName = nil
	slot0.loading = nil
end

slot0.Dispose = function(slot0)
	slot0:Clear()

	for slot4, slot5 in pairs(slot0.caches) do
		Object.Destroy(slot5)
	end

	slot0.caches = nil
	slot0.exited = true
	slot0.dirty = nil
end

return slot0
