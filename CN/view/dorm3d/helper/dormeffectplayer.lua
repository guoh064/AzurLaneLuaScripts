local slot0_0
slot0_0 = class("DormEffectPlayer", EffectPlayer)

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2_1
	slot0_1.scene = slot1
	slot2_1 = Dorm3dLoader.New()

	slot0_0.super.Ctor(slot0_1, {
		loadConfig = function (slot0, slot1)
			slot2_1:GetAsset(slot0, "", typeof(EffectPlayback.EffectConfigAsset), true, slot1)
		end,
		cancelConfigLoad = function ()
			slot2_1:ClearRequests()
		end,
		resolveMount = function (slot0)
			return slot0_1:ResolveMount(slot0)
		end
	})
end

slot0_0.ResolveMount = function(slot0, slot1)
	local slot2, slot3
	slot2 = nil

	if slot1.type == "dorm.furniture" then
		slot3 = slot0.scene:GetExtraSystem(FurnitureSystem)
		slot2 = slot3 and slot3:GetFurnitureRoot(slot1.furnitureId)
	elseif slot1.type == "dorm.character" then
		slot3 = slot0.scene:GetCurrentLadyEnv()
		slot2 = slot3 and tf(slot3.lady)
	end

	if IsNil(slot2) then
		return nil
	end

	slot3 = slot1.path

	return slot3 == "" and slot2 or slot2:Find(slot1.path)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	slot0.scene = nil
end

return slot0_0
