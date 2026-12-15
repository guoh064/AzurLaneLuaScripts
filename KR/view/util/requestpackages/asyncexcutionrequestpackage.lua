slot0 = class("AsyncExcutionRequestPackage", import(".RequestPackage"))

slot0.__call = function(slot0, ...)
	if slot0.stopped then
		return
	end

	if not slot0.funcs or #slot0.funcs == 0 then
		return
	end

	slot0:Excute(...)
end

slot0.Resume = function(slot0)
	slot0.suspended = nil

	if slot0.ready then
		if slot0.resume then
			slot1 = slot0.resume
			slot0.resume = nil

			slot0:Excute(unpack(slot1.params, slot1.paramLength))
		else
			slot0:Excute()
		end
	end
end

slot0.Suspend = function(slot0)
	slot0.suspended = true
end

slot0.Ctor = function(slot0, slot1)
	slot0.ready = true
	slot0.funcs = slot1
	slot0.suspended = nil
	slot0.resume = nil
end

slot0.Insert = function(slot0, slot1)
	table.insert(slot0.funcs, slot1)
end

slot0.Excute = function(slot0_1, ...)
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
			slot0_1.resume = {
				params = {
					...
				},
				paramLength = select("#", ...)
			}
			slot0_1.ready = true

			return
		end

		slot0_1.ready = nil

		table.remove(slot0_1.funcs, 1)(slot1_1, ...)
	end

	slot1_1(...)
end

return slot0
