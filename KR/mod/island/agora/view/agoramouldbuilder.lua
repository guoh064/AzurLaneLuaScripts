local slot0_0
slot0_0 = class("AgoraMouldBuilder", import("Mod.Island.Core.Builder.IslandGenericBuilder"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.root = slot1.furnitureRoot
end

slot0_0.Build = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1, slot5_1
	slot3_1 = slot0_1:GetPoolMgr()
	slot3_1 = slot3_1:GetAgoraRoot()

	setParent(slot3_1, slot0_1.root)

	slot4_1 = slot0_1:GetModule(slot3_1, slot1_1)

	assert(slot0_1.unitListType)
	slot4_1:SetUnitType(slot0_1.unitListType)

	slot5_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:Load(slot1_1, function (slot0)
				slot5_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:SetupBT(slot3_1, slot1_1:GetBt(), slot0)
		end
	}, function ()
		slot0_1:AddTypeAndID(slot3_1, slot4_1)
		slot0_1:AddComponents(slot3_1, slot1_1)
		slot0_1:SetTag(slot3_1)
		slot4_1:Init(slot5_1, slot0_1)
		existCall(slot2_1, slot4_1)
	end)

	return slot4_1
end

slot0_0.GetModule = function(slot0, slot1, slot2)
	return AgoraFurnitrueMould.New(slot0.view, slot1, slot2)
end

slot0_0.Load = function(slot0, slot1, slot2)
	slot0:GetPoolMgr():GetAgoraObj(slot1:GetResPath(), slot2)
end

slot0_0.Recycle = function(slot0, slot1, slot2)
	if slot2 then
		slot0:GetPoolMgr():ReturnAgoraObj(slot1:GetResPath(), slot2)
	end
end

slot0_0.RecycleRoot = function(slot0, slot1)
	slot0:GetPoolMgr():ReturnAgoraRoot(slot1)
end

return slot0_0
