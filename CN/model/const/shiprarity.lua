local slot0_0
slot0_0 = class("ShipRarity")
slot0_0.Gray = 2
slot0_0.Blue = 3
slot0_0.Purple = 4
slot0_0.Gold = 5
slot0_0.SSR = 6

slot0_0.Rarity2Print = function(slot0)
	return ItemRarity.Rarity2Print(slot0 - 1)
end

slot0_0.SSRGradient = function(slot0)
	return "<material=outline c=#00000040 x=1 y=1><material=gradient from=#FF0000 to=#00FF00 x=1 y=1>" .. slot0 .. "</material></material>"
end

shipRarity2bgPrint = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	table.insert(slot3, slot0_0.Rarity2Print(slot0))

	if slot1 then
		table.insert(slot3, "0")
	end

	if slot2 then
		table.insert(slot3, "1")
	end

	return table.concat(slot3, "_")
end

return slot0_0
