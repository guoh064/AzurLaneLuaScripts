slot0 = class("SpineCellView")

slot0.Ctor = function(slot0)
end

slot0.InitCellTransform = function(slot0)
	slot0.tfShip = slot0.tf:Find("ship")
	slot0.tfShadow = slot0.tf:Find("shadow")
end

slot0.GetRotatePivot = function(slot0)
	return slot0.tfShip
end

slot0.GetAction = function(slot0)
	return slot0.action
end

slot0.SetAction = function(slot0, slot1)
	slot0.action = slot1

	if slot0.spineRole then
		slot0.spineRole:SetAction(slot1)
	end
end

slot0.GetSpineRole = function(slot0)
	return slot0.spineRole
end

slot0.LoadSpine = function(slot0_1, slot1, slot2_1, slot3, slot4_1)
	local slot5
	if slot0_1.lastPrefab == slot1 then
		if slot0_1.spineRole:CheckInited() then
			existCall(slot4_1)
		end

		return
	end

	slot0_1:UnloadSpine()

	slot0_1.lastPrefab = slot1
	slot0_1.spineRole = SpineRole.New()
	slot5 = slot0_1.spineRole

	slot5:SetData(slot1, slot3)

	slot5 = slot0_1.spineRole

	slot5:Load(function ()
		local slot0
		slot0_1.spineRole:SetParent(slot0_1.tfShip)
		slot0_1.spineRole:SetRaycastTarget(false)
		slot0_1.spineRole:SetLocalPosition(Vector3.zero)

		slot0 = slot2_1 and slot2_1 * 0.01
		slot2_1 = slot0 or 1

		slot0_1.spineRole:SetLocalScale(Vector3(0.4 * slot2_1, 0.4 * slot2_1, 1))
		slot0_1:SetAction(slot0_1:GetAction())
		existCall(slot4_1)
	end, nil, slot0_1.spineRole.ORBIT_KEY_SLG)
end

slot0.UnloadSpine = function(slot0)
	slot0.lastPrefab = nil

	if slot0.spineRole then
		slot0.spineRole:Dispose()

		slot0.spineRole = nil
	end
end

slot0.UpdateSortingOrder = function(slot0)
	slot1 = GetComponent(slot0.tf, typeof(Canvas)).sortingOrder
end

slot0.SetSpineVisible = function(slot0, slot1)
	if slot0.spineRole then
		slot0.spineRole:SetVisible(slot1)
	end
end

slot0.ClearSpine = function(slot0)
	slot0:UnloadSpine()
end

return slot0
