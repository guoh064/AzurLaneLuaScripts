local slot0_0
slot0_0 = class("BaseAgoraView", import("Mod.Island.Core.View.IslandView"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0_0.super.Ctor(slot0, slot1, slot3, slot4)

	slot0.agora = slot2
	slot0.agora_callbacks = {}
end

slot0_0.SetUp = function(slot0)
	slot0_0.super.SetUp(slot0)
	slot0:AddAgoraListeners()
end

slot0_0.AddAgoraListeners = function(slot0)
end

slot0_0.RemoveAgoraListeners = function(slot0)
end

slot0_0.AddAgoraListener = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = function(slot0, ...)
		slot2_1(slot0_1, ...)
	end

	assert(slot0_1.agora_callbacks[slot2_1] == nil, "This method has been monitored. Please use another one" .. slot1)

	slot0_1.agora_callbacks[slot2_1] = slot3

	slot0_1.agora:AddListener(slot1, slot3)
end

slot0_0.RemoveAgoraListener = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.agora_callbacks[slot2]

	if slot3 then
		slot0.agora:RemoveListener(slot1, slot3)

		slot0.agora_callbacks[slot3] = nil
	end
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)
	slot0:RemoveAgoraListeners()
end

return slot0_0
