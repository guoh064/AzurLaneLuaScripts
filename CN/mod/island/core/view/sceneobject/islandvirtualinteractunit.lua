local slot0_0
slot0_0 = class("IslandVirtualInteractUnit", import(".IslandInteractUnit"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)

	slot0_1.attach = "AgoraMainStage/furniture/" .. (function ()
		return math.floor(slot0_1.id / 10)
	end)() .. "/" .. slot2.config.attach
end

slot0_0.OnAttach = function(slot0_1, slot1)
	local slot2
	slot0_0.super.OnAttach(slot0_1, slot1)

	slot2 = slot0_1.signalReceiver

	slot2:SetCommonEvent(function (slot0)
		if slot0_1.ignoreSignal then
			return
		end

		switch(slot0.stringParameter, {
			TimelineEnd = function ()
				slot0_1:Op("AgoraVirtualInterActionEnd", slot0_1.id, slot0_1.view.player.id)
			end
		})
	end)
end

slot0_0.GetTargetRoot = function(slot0)
	if slot0.attachGo then
		return slot0.attachGo.transform
	else
		slot0.attachGo = GameObject.Find(slot0.attach)

		return slot0.attachGo.transform
	end
end

slot0_0.GetPlayerParent = function(slot0, slot1)
	local slot2
	slot2 = slot0.data:GetPlayerParentPath(slot1)

	if slot2 == nil then
		return slot0:GetTargetRoot()
	else
		slot3 = slot0:GetTargetRoot():Find(slot2)

		assert(slot3, "can't find player parent with path: " .. slot2)

		return slot3
	end
end

return slot0_0
