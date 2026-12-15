hotfix = function(slot0)
	local slot1
	slot1 = nil

	if package.loaded[slot0] then
		slot1 = package.loaded[slot0]
		package.loaded[slot0] = nil
	else
		return
	end

	slot2, slot3 = pcall(require, slot0)

	if not slot2 then
		package.loaded[slot0] = slot1

		assert(false, "<color=red>Reload lua file failed.</color>" .. slot3)

		return
	end

	update_table(package.loaded[slot0], slot1, {})

	if type(slot1) == "table" and slot1.OnReload ~= nil then
		slot1.OnReload(slot1)
	end

	print("<color=green>Reload succeed : </color>" .. slot0)

	package.loaded[slot0] = slot1
end

update_func = function(slot0, slot1)
	local slot2, slot9
	slot2 = {}

	if type(slot1) == "function" then
		for slot6 = 1, math.huge do
			slot7, slot8 = debug.getupvalue(slot1, slot6)

			if not slot7 then
				break
			end

			slot2[slot7] = slot8
		end
	end

	for slot6 = 1, math.huge do
		slot7, slot8 = debug.getupvalue(slot0, slot6)

		if not slot7 then
			break
		end

		slot9 = slot2[slot7]

		if slot9 then
			debug.setupvalue(slot0, slot6, slot9)
		end
	end
end

update_table = function(slot0, slot1, slot2)
	local slot3, slot4, slot8, slot9
	if type(slot0) ~= "table" or type(slot1) ~= "table" then
		return
	end

	for slot6, slot7 in pairs(slot0) do
		slot8 = slot1[slot6]
		slot9 = type(slot7)

		if slot9 == "function" then
			update_func(slot7, slot8)

			slot1[slot6] = slot7
		elseif slot9 == "table" and slot2[slot7] == nil then
			slot2[slot7] = true

			update_table(slot7, slot8, slot2)
		end
	end

	slot3 = debug.getmetatable(slot1)
	slot4 = debug.getmetatable(slot0)

	if type(slot3) == "table" and type(slot4) == "table" then
		update_table(slot4, slot3, slot2)
	end
end
