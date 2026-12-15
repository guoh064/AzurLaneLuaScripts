local slot0_0
slot0_0 = class("CourtYardEffectPool", import(".CourtYardPool"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0.recycleTime = slot5 or 2

	pg.ViewUtils.SetLayer(tf(slot2), Layer.UI)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3, slot4)

	slot0.timers = {}
end

slot0_0.Dequeue = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_0.super.Dequeue(slot0_1)
	slot0_1.timers[slot1_1] = Timer.New(function ()
		slot0_1:Enqueue(slot1_1)
	end, slot0_1.recycleTime, 1)

	slot0_1.timers[slot1_1]:Start()

	return slot1_1
end

slot0_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot0:Enqueue(slot4)
		slot5:Stop()
	end

	slot0.timers = nil

	slot0_0.super.Dispose(slot0)
end

return slot0_0
