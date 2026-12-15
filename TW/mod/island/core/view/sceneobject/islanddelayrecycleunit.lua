local slot0_0
slot0_0 = class("IslandDelayRecycleUnit", import(".IslandSceneUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
end

slot0_0.OnAttach = function(slot0_1, slot1)
	slot0_0.super.OnAttach(slot0_1, slot1)

	slot0_1.delayRemoveTimer = Timer.New(function ()
		slot0_1:NotifiyCore(ISLAND_EVT.RMOVE_UNIT, IslandConst.UNIT_LIST_DELAY, slot0_1.data.id)
	end, slot0_1.data.delayRecycleTime, 1)

	slot0_1.delayRemoveTimer:Start()
end

slot0_0.OnDetach = function(slot0)
	if slot0.delayRemoveTimer then
		slot0.delayRemoveTimer:Stop()

		slot0.delayRemoveTimer = nil
	end
end

return slot0_0
