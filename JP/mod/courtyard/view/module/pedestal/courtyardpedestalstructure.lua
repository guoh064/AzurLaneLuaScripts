local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("CourtYardPedestalStructure")
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.parent = slot1
	slot0.asset = nil
	slot0.level = 0
	slot0.isDirty = false
	slot0.state = slot1_0
end

slot0.GetRect = function(slot0)
	return slot0.parent:GetView():GetRect()
end

slot0.IsEditModeOrIsVisit = function(slot0)
	return slot0.parent:GetController():IsEditModeOrIsVisit()
end

slot0.IsEmpty = function(slot0)
	return slot0.state == slot1_0
end

slot0.IsLoading = function(slot0)
	return slot0.state == slot2_0
end

slot0.IsLoaded = function(slot0)
	return slot0.state == slot4_0
end

slot0.IsExit = function(slot0)
	return slot0.state == slot5_0
end

slot0.IsDirty = function(slot0)
	return slot0.state == slot3_0
end

slot0.Update = function(slot0, slot1)
	slot0:UpdateLevel(slot1)

	if slot0:IsEmpty() then
		slot0:Load()
	elseif slot0:IsLoading() then
		slot0:SetDirty()
	elseif slot0:IsLoaded() then
		slot0:ReLoad()
	end
end

slot0.UpdateLevel = function(slot0, slot1)
	if slot0.level ~= slot1 then
		slot0.isDirty = true
	end

	slot0.level = slot1
end

slot0.Load = function(slot0_1, slot1_1)
	local slot2
	slot0_1.state = slot2_0
	slot2 = ResourceMgr.Inst

	slot2:getAssetAsync(slot0_1:GetAssetPath(), "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		if slot0_1:IsExit() or IsNil(slot0) then
			return
		end

		if slot0_1:IsDirty() then
			slot0_1:ReLoad()

			return
		end

		if slot1_1 then
			slot1_1()
		end

		slot0_1.state = slot4_0
		slot1 = Object.Instantiate(slot0, slot0_1:GetParent())

		slot0_1:OnLoaded(slot1)

		slot0_1.asset = slot1
	end), true, true)
end

slot0.GetParent = function(slot0)
	return slot0.parent._tf
end

slot0.SetDirty = function(slot0)
	if slot0.isDirty then
		slot0.state = slot3_0
	end
end

slot0.ReLoad = function(slot0_1)
	slot0_1:Load(function ()
		slot0_1:Unload()
	end)
end

slot0.Unload = function(slot0)
	if not IsNil(slot0.asset) then
		Object.Destroy(slot0.asset)
	end

	slot0.asset = nil
	slot0.state = slot1_0
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Unload()

	slot0.state = slot5_0
end

slot0.OnLoaded = function(slot0)
end

slot0.GetAssetPath = function(slot0)
	assert(false, "overwrite me !!!")
end

return slot0
