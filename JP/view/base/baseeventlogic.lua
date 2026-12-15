local slot0, slot1_0
slot0 = class("BaseEventLogic")
slot1_0 = require("Framework.notify.event")

slot0.Ctor = function(slot0, slot1)
	local slot2
	slot0.eventCounter = 1
	slot2 = {}
	slot0.eventStore = slot2
	slot0.event = slot1 or slot1_0.New()
	slot0.tweenIdList = {}
end

slot0.bind = function(slot0, slot1, slot2)
	slot0.event:connect(slot1, slot2)

	slot3 = slot0.eventCounter
	slot0.eventStore[slot3] = {
		event = slot1,
		callback = slot2
	}
	slot0.eventCounter = slot0.eventCounter + 1

	return slot3
end

slot0.emit = function(slot0, ...)
	if slot0.event then
		slot0.event:emit(...)
	end
end

slot0.disconnect = function(slot0, slot1)
	local slot2
	slot2 = slot0.eventStore[slot1]

	assert(slot2, slot1)

	if slot2 then
		slot0.event:disconnect(slot2.event, slot2.callback)

		slot0.eventStore[slot1] = nil
	end
end

slot0.disposeEvent = function(slot0)
	for slot4, slot5 in pairs(slot0.eventStore) do
		slot0.event:disconnect(slot5.event, slot5.callback)
	end

	slot0.eventStore = {}
end

slot0.managedTween = function(slot0_1, slot1, slot2_1, ...)
	local slot3_1
	slot3_1 = slot1(...)

	slot3_1:setOnComplete(System.Action(function ()
		table.removebyvalue(slot0_1.tweenIdList, slot3_1.uniqueId)

		if slot2_1 then
			slot2_1()
		end
	end))

	slot0_1.tweenIdList[#slot0_1.tweenIdList + 1] = slot3_1.uniqueId

	return slot3_1
end

slot0.cleanManagedTween = function(slot0, slot1)
	slot1 = defaultValue(slot1, false)

	for slot5, slot6 in ipairs(slot0.tweenIdList) do
		if LeanTween.isTweening(slot6) then
			LeanTween.cancel(slot6, slot1)
		end
	end

	slot0.tweenIdList = {}
end

slot0.pauseManagedTween = function(slot0)
	for slot4, slot5 in ipairs(slot0.tweenIdList) do
		if LeanTween.isTweening(slot5) then
			LeanTween.pause(slot5)
		end
	end
end

slot0.resumeManagedTween = function(slot0)
	for slot4, slot5 in ipairs(slot0.tweenIdList) do
		if LeanTween.isTweening(slot5) then
			LeanTween.resume(slot5)
		end
	end
end

slot0.AddLeanTween = function(slot0, slot1)
	slot2 = slot1()

	assert(slot2)

	slot0.tweenIdList[#slot0.tweenIdList + 1] = slot2.uniqueId
end

return slot0
