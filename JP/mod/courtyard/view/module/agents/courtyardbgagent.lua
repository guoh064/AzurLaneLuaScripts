local slot0_0
slot0_0 = class("CourtYardBGAgent", import(".CourtYardAgent"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.prefab = nil
end

slot0_0.Switch = function(slot0, slot1, slot2)
	local slot3
	if not slot2 then
		return
	end

	slot3 = slot0.prefab and slot0.prefab.name
	slot3 = slot3 or ""

	if slot1 and slot3 ~= slot2 then
		slot0:LoadBG(slot2)
	elseif slot1 and slot3 == slot2 then
		-- Nothing
	elseif not slot1 and slot3 == slot2 then
		slot0:Clear()
	else
		assert(false)
	end
end

slot0_0.LoadBG = function(slot0_1, slot1_1)
	local slot2
	slot2 = PoolMgr.GetInstance()

	slot2:GetPrefab("BackyardBG/" .. slot1_1, slot1_1, true, function (slot0)
		if slot0_1.exited then
			PoolMgr.GetInstance():ReturnPrefab("BackyardBG/" .. slot1_1, slot1_1, slot0)
		end

		slot0.name = slot1_1

		setParent(slot0, slot0_1._tf)
		slot0.transform:SetAsFirstSibling()
		setActive(slot0, true)

		slot0_1.prefab = slot0
	end)
end

slot0_0.Clear = function(slot0)
	if slot0.prefab then
		slot1 = slot0.prefab.name

		PoolMgr.GetInstance():ReturnPrefab("BackyardBG/" .. slot1, slot1, slot0.prefab)

		slot0.prefab = nil
	end
end

slot0_0.ClearByName = function(slot0, slot1)
	if slot0.prefab and slot0.prefab.name == slot1 then
		slot0:Clear()
	end
end

slot0_0.Dispose = function(slot0)
	slot0:Clear(true)

	slot0.exited = true
end

return slot0_0
