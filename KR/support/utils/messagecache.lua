local slot0_0, slot2_0, slot1_0, slot3_0
pg = pg or {}
slot0_0 = pg
slot0_0.MessageCache = class("MessageCache")
slot0_0.MessageCache.DEFAULT_QUEUE_LENGTH = 10000
slot0_0.MessageCache.CMD_KILL = "CMD_KILL"
slot0_0.MessageCache.CMD_PUSH = "CMD_PUSH"
slot0_0.MessageCache.CMD_POP = "CMD_POP"
slot0_0.MessageCache.CMD_FLUSH = "CMD_FLUSH"
slot0_0.MessageCache.OK = "OK"
slot0_0.MessageCache.QUEUE_FULL = "QUEUE_FULL"
slot2_0 = "EXCEPTION"
slot0_0.MessageCache.EXCEPTION = slot2_0

slot1_0 = function(...)
	return coroutine.yield(...)
end

slot2_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	if slot1 == slot0_0.MessageCache.CMD_PUSH then
		slot3 = #slot0.cacheQueue_ + slot0.curRQLen_ - slot0.curRQPos_

		if slot0.cacheQueueLenLimit_ <= slot3 then
			return slot2_0(slot0, slot1_0(slot0_0.MessageCache.QUEUE_FULL, string.format("                    the cache limit length is set with %s, the coming message will be ignored.\n                ", slot0.cacheQueueLenLimit_)))
		else
			table.insert(slot0.cacheQueue_, slot2)

			return slot2_0(slot0, slot1_0(slot0_0.MessageCache.OK, slot3 + 1))
		end
	elseif slot1 == slot0_0.MessageCache.CMD_POP then
		if slot0.curRQPos_ < slot0.curRQLen_ then
			slot0.curRQPos_ = slot0.curRQPos_ + 1
			slot0.retrieveQueue_[slot0.curRQPos_] = nil

			return slot2_0(slot0, slot1_0(slot0_0.MessageCache.OK, slot0.retrieveQueue_[slot0.curRQPos_]))
		else
			assert(slot0.curRQLen_ <= slot0.curRQPos_)

			if slot0.cacheQueue_[1] then
				slot3 = slot0.retrieveQueue_
				slot0.retrieveQueue_ = slot0.cacheQueue_
				slot0.cacheQueue_ = slot3
				slot0.curRQPos_ = 1
				slot0.curRQLen_ = #slot0.retrieveQueue_
				slot0.retrieveQueue_[slot0.curRQPos_] = nil

				return slot2_0(slot0, slot1_0(slot0_0.MessageCache.OK, slot0.retrieveQueue_[slot0.curRQPos_]))
			else
				return slot2_0(slot0, slot1_0(slot0_0.MessageCache.OK))
			end
		end
	elseif slot1 == slot0_0.MessageCache.CMD_KILL then
		slot3 = slot0.curRQPos_
		slot4 = slot0.curRQLen_
		slot5 = 1

		while slot3 < slot4 do
			table.insert(slot0.cacheQueue_, slot5, slot0.retrieveQueue_[slot3])

			slot0.retrieveQueue_[slot3] = nil
			slot5 = slot5 + 1
			slot3 = slot3 + 1
		end

		slot0.curRQPos_ = 0
		slot0.curRQLen_ = 0

		return slot0_0.MessageCache.OK, slot0.cacheQueue_
	elseif slot1 == slot0_0.MessageCache.CMD_FLUSH then
		slot3 = slot0.curRQPos_
		slot4 = slot0.curRQLen_
		slot5 = 1

		while slot3 < slot4 do
			table.insert(slot0.cacheQueue_, slot5, slot0.retrieveQueue_[slot3])

			slot0.retrieveQueue_[slot3] = nil
			slot5 = slot5 + 1
			slot3 = slot3 + 1
		end

		slot0.curRQPos_ = 0
		slot0.curRQLen_ = 0
		slot6 = slot0.cacheQueue_
		slot0.cacheQueue_ = {}

		return slot2_0(slot0, slot1_0(slot0_0.MessageCache.OK, slot6))
	else
		return slot2_0(slot0, slot1_0(slot0_0.MessageCache.EXCEPTION, string.format("unknown cmd type received %s", tostring(slot1))))
	end
end

slot3_0 = function(slot0)
	local slot2
	slot2 = {}

	return slot2_0({
		curRQPos_ = 0,
		curRQLen_ = 0,
		cacheQueue_ = {},
		retrieveQueue_ = slot2,
		cacheQueueLenLimit_ = slot0 or slot0_0.MessageCache.DEFAULT_QUEUE_LENGTH
	}, slot1_0(slot0_0.MessageCache.OK))
end

slot0_0.MessageCache.Ctor = function(slot0, slot1, slot2)
	local slot3, slot4
	slot0._name = slot1
	slot0._thread = coroutine.create(slot3_0)
	slot3, slot4 = coroutine.resume(slot0._thread, slot2)

	assert(slot4 == slot0_0.MessageCache.OK)
end

slot0_0.MessageCache.Push = function(slot0, ...)
	local slot1, slot2, slot3, slot4
	slot1 = coroutine.status(slot0._thread)

	if slot1 == "suspended" then
		slot2, slot3, slot4 = coroutine.resume(slot0._thread, slot0_0.MessageCache.CMD_PUSH, {
			...
		})

		if slot2 then
			return slot3, slot4
		else
			return slot0_0.MessageCache.EXCEPTION, slot3
		end
	else
		return slot0_0.MessageCache.EXCEPTION, string.format("current thread status %s,\n            maybe the MessageCache:Destroy() is called before the Push operation.", slot1)
	end
end

slot0_0.MessageCache.Pop = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = coroutine.status(slot0._thread)

	if slot1 == "suspended" then
		slot2, slot3, slot4 = coroutine.resume(slot0._thread, slot0_0.MessageCache.CMD_POP)

		if slot2 then
			if slot3 == slot0_0.MessageCache.OK and slot4 ~= nil then
				return slot3, unpack(slot4)
			else
				return slot3, slot4
			end
		else
			return slot0_0.MessageCache.EXCEPTION, slot3
		end
	else
		return slot0_0.MessageCache.EXCEPTION, string.format("current thread status %s,\n            maybe the MessageCache:Destroy() is called before the Pop operation.", slot1)
	end
end

slot0_0.MessageCache.Flush = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = coroutine.status(slot0._thread)

	if slot1 == "suspended" then
		slot2, slot3, slot4 = coroutine.resume(slot0._thread, slot0_0.MessageCache.CMD_FLUSH)

		if slot2 then
			return slot3, slot4
		else
			return slot0_0.MessageCache.EXCEPTION, slot3
		end
	else
		return slot0_0.MessageCache.EXCEPTION, string.format("current thread status %s,\n            maybe the MessageCache:Destroy() is called before the Destroy operation.", slot1)
	end
end

slot0_0.MessageCache.Destroy = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = coroutine.status(slot0._thread)

	if slot1 == "suspended" then
		slot2, slot3, slot4 = coroutine.resume(slot0._thread, slot0_0.MessageCache.CMD_KILL)

		if slot2 then
			return slot3, slot4
		else
			return slot0_0.MessageCache.EXCEPTION, slot3
		end
	else
		return slot0_0.MessageCache.EXCEPTION, string.format("current thread status %s,\n            maybe the MessageCache:Destroy() is called before the Destroy operation.", slot1)
	end
end
