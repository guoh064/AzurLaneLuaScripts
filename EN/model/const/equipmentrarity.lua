local slot0_0
slot0_0 = class("EquipmentRarity")
slot0_0.Gray = 2
slot0_0.Blue = 3
slot0_0.Purple = 4
slot0_0.Gold = 5
slot0_0.SSR = 6

slot0_0.Rarity2Print = function(slot0)
	return ItemRarity.Rarity2Print(slot0 - 1)
end

slot0_0.correctedLevel = {
	{
		0
	},
	{
		0
	},
	{
		0,
		7
	},
	{
		0,
		11
	},
	{
		0,
		11,
		12,
		13
	},
	{
		0,
		11,
		12,
		13
	}
}

slot0_0.Rarity2CorrectedLevel = function(slot0, slot1)
	local slot3
	slot3 = nil

	for slot7, slot8 in ipairs(slot0_0.correctedLevel[slot0]) do
		if slot8 > slot1 - 1 then
			break
		else
			slot3 = slot7 - 1
		end
	end

	return i18n("equip_info_extralevel_" .. slot3)
end

return slot0_0
