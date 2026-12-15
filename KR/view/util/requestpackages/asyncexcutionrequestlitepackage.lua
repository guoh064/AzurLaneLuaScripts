local slot0_0
slot0_0 = class("AsyncExcutionRequestLitePackage", import(".RequestPackage"))
slot0_0.STATUS = {
	SUSPEND = 2,
	RUNNING = 3,
	READY = 1
}

slot0_0.__call = function(slot0, ...)
	if slot0.stopped then
		return
	end

	if not slot0.funcs or #slot0.funcs == 0 then
		return
	end

	slot0:Excute()
end

slot0_0.Resume = function(slot0)
	slot0.targetStatus = slot0_0.STATUS.READY

	if slot0.status == slot0_0.STATUS.SUSPEND then
		slot0:Excute()
	end
end

slot0_0.Suspend = function(slot0)
	slot0.targetStatus = slot0_0.STATUS.SUSPEND
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.funcs = slot1 or {}
	slot0.status = slot0_0.STATUS.READY
	slot0.targetStatus = slot0_0.STATUS.READY
end

slot0_0.Insert = function(slot0, slot1)
	table.insert(slot0.funcs, slot1)
end

slot0_0.Excute = function(slot0_1)
	local slot1_1
	assert(slot0_1.ready)

	if not slot0_1.ready then
		return
	end

	slot1_1 = nil

	slot1_1 = function(...)
		if slot0_1.stopped then
			return
		end

		if slot0_1.suspended or not slot0_1.funcs or #slot0_1.funcs <= 0 then
			slot0_1.ready = true

			return
		end

		slot0_1.ready = nil

		table.remove(slot0_1.funcs, 1)(slot1_1, ...)
	end

	slot1_1()
end

return slot0_0
