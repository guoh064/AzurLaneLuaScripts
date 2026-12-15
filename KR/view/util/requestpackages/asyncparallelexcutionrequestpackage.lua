slot0 = class("AsyncParallelExcutionRequestPackage", import(".RequestPackage"))

slot0.__call = function(slot0_1)
	local slot1, slot3, slot2_1
	if slot0_1.stopped then
		return
	end

	if not slot0_1.funcs or #slot0_1.funcs == 0 then
		return
	end

	slot1 = slot0_1.funcs
	slot2_1 = #slot1

	slot3 = function()
		if slot0_1.stopped then
			return
		end

		slot2_1 = slot2_1 - 1

		if slot2_1 == 0 and slot0_1.final then
			slot0_1.final()
		end
	end

	if slot2_1 > 0 then
		for slot7, slot8 in ipairs(slot1) do
			slot8(slot3)
		end
	elseif slot0_1.final then
		slot0_1.final()
	end
end

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.funcs = slot1
	slot0.final = slot2
end

return slot0
