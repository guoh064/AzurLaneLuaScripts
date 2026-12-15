local slot0_0
slot0_0 = {}

slot0_0.ForamtNumberK = function(slot0)
	local slot1, slot2
	slot0 = tonumber(slot0) or 0
	slot1 = slot0 < 0 and "-" or ""
	slot2 = math.abs(slot0)

	if slot2 < 10000 then
		return slot0_0.ForamtNumber(slot0)
	end

	return slot1 .. tostring(math.floor(slot2 / 1000)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. "K"
end

slot0_0.ForamtNumber = function(slot0)
	local slot2
	slot0 = tonumber(slot0) or 0
	slot1 = slot0 < 0 and "-" or ""
	slot2 = math.abs(slot0)

	if slot2 < 1000 then
		return slot0
	end

	return slot1 .. tostring(slot2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

return slot0_0
