local slot1_0
ys = ys or {}
slot1_0 = class("EventDispatcher")
ys.EventDispatcher = slot1_0
slot1_0.__name = "EventDispatcher"
slot1_0.FUNC_NAME_REGISTER = "RegisterEventListener"
slot1_0.FUNC_NAME_UNREGISTER = "UnregisterEventListener"
slot1_0.FUNC_NAME_DISPATCH = "DispatchEvent"

slot1_0.AttachEventDispatcher = function(slot0)
	slot1_0.New(slot0)
end

slot1_0.DetachEventDispatcher = function(slot0)
	if slot0._dispatcher_ == nil then
		return
	end

	slot0._dispatcher_:_Destory_()

	slot0._dispatcher_ = nil
end

slot1_0.Ctor = function(slot0, slot1)
	slot0._target_ = slot1

	slot0:_Init_()
end

slot1_0._Init_ = function(slot0)
	slot0._listenerMap_ = {}
	slot0._target_[slot1_0.FUNC_NAME_REGISTER] = slot1_0._RegisterEventListener_
	slot0._target_[slot1_0.FUNC_NAME_UNREGISTER] = slot1_0._UnregisterEventListener_
	slot0._target_[slot1_0.FUNC_NAME_DISPATCH] = slot1_0._DispatchEvent_
	slot0._target_._dispatcher_ = slot0
end

slot1_0._Destory_ = function(slot0)
	slot0._listenerMap_ = nil
	slot0._target_ = nil
end

slot1_0._DispatchEvent_ = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0._dispatcher_
	slot1.Dispatcher = slot1.Dispatcher or slot2._target_
	slot4 = slot2._listenerMap_[slot1.ID]

	if slot4 then
		for slot8, slot9 in ipairs(slot4) do
			slot9:_Handle_(slot1)
		end
	end
end

slot1_0._RegisterEventListener_ = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0._dispatcher_

	assert(slot1._eventListener_ ~= nil, "EventDispatcher ERROR" .. slot1.__cname)

	if slot4._listenerMap_[slot2] == nil then
		slot4._listenerMap_[slot2] = {}
	end

	slot5 = slot4._listenerMap_[slot2]
	slot5[#slot5 + 1] = slot1._eventListener_

	slot1._eventListener_:_AddRoute_(slot2, slot0, slot3)
end

slot1_0._UnregisterEventListener_ = function(slot0, slot1, slot2)
	local slot3, slot4, slot11
	slot3 = slot0._dispatcher_
	slot1 = slot1._eventListener_

	if slot3._listenerMap_[slot2] == nil then
		return
	end

	slot4 = slot3._listenerMap_[slot2]

	slot1:_RemoveRoute_(slot2, slot0)

	for slot8, slot9 in ipairs(slot4) do
		if slot9 == slot1 then
			slot10 = slot8
			slot11 = #slot4

			for slot15 = slot11, 1, -1 do
				slot4[slot15] = nil
			end

			slot4[#slot4] = nil

			break
		end
	end

	if #slot4 == 0 then
		slot3._listenerMap_[slot2] = nil
	end
end
