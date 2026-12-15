local slot0_0
slot0_0 = class("UIItemList")
slot0_0.EventInit = 1
slot0_0.EventUpdate = 2
slot0_0.EventExcess = 3

slot0_0.Ctor = function(slot0, slot1, slot2)
	assert(not IsNil(slot1))
	assert(not IsNil(slot2))

	slot0.container = slot1
	slot0.item = slot2
	slot0.currentCount = 0
end

slot0_0.make = function(slot0, slot1)
	assert(slot1 == nil or type(slot1) == "function")

	slot0.callback = slot1
end

slot0_0.align = function(slot0_1, slot1_1, slot2)
	local slot4, slot9, slot3_1
	assert(slot1_1 >= 0)

	slot3_1 = slot0_1.container
	slot4 = slot3_1.childCount

	for slot8 = slot4, slot1_1 - 1 do
		slot9 = cloneTplTo(slot0_1.item, slot3_1)
	end

	if slot0_1.callback then
		for slot8 = slot0_1.currentCount, slot1_1 - 1 do
			slot0_1.callback(slot0_0.EventInit, slot8, slot3_1:GetChild(slot8))
		end

		for slot8 = slot1_1, slot0_1.currentCount - 1 do
			slot0_1.callback(slot0_0.EventExcess, slot8, slot3_1:GetChild(slot8))
		end

		slot0_1.currentCount = slot1_1
	end

	slot2 = slot2 or 0

	for slot8 = slot1_1, slot4 - 1 do
		setActive(slot3_1:GetChild(slot8), false)
	end

	if slot2 > 0 then
		local slot5_1
		for slot8 = 0, slot1_1 - 1 do
			setActive(slot3_1:GetChild(slot8), false)
		end

		slot5_1 = 0

		slot0_1:StopTimer()

		slot0_1.timer = Timer.New(function ()
			local slot0
			slot0 = slot3_1:GetChild(slot5_1)

			setActive(slot0, true)

			if slot0_1.callback then
				slot0_1.callback(slot0_0.EventUpdate, slot5_1, slot0)
			end

			slot5_1 = slot5_1 + 1

			if slot1_1 <= slot5_1 then
				slot0_1:StopTimer()
			end
		end, slot2, slot1_1)

		slot0_1.timer.func()
		slot0_1.timer:Start()

		return
	end

	for slot8 = 0, slot1_1 - 1 do
		slot9 = slot3_1:GetChild(slot8)

		setActive(slot9, true)

		if slot0_1.callback then
			slot0_1.callback(slot0_0.EventUpdate, slot8, slot9)
		end
	end
end

slot0_0.each = function(slot0, slot1)
	for slot5 = slot0.container.childCount - 1, 0, -1 do
		slot1(slot5, slot0.container:GetChild(slot5))
	end
end

slot0_0.eachActive = function(slot0, slot1)
	local slot6
	for slot5 = 0, slot0.container.childCount - 1 do
		slot6 = slot0.container:GetChild(slot5)

		if isActive(slot6) then
			slot1(slot5, slot6)
		end
	end
end

slot0_0.StaticAlign = function(slot0, slot1, slot2, slot3)
	slot4 = UIItemList.New(slot0, slot1)

	slot4:make(slot3)
	slot4:align(slot2)
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Dispose = function(slot0)
	slot0:StopTimer()
end

return slot0_0
