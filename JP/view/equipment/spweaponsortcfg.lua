local slot0_0
slot0_0 = {
	sort = {
		{
			spr = "sort_rarity",
			type = 1,
			tag = i18n("word_equipment_rarity"),
			values = {
				"rarity",
				"id",
				"level"
			}
		},
		{
			spr = "sort_intensify",
			type = 2,
			tag = i18n("word_equipment_intensify"),
			values = {
				"level",
				"rarity",
				"id"
			}
		}
	}
}

slot0_0.getWeight = function(slot0, slot1)
	return SpWeapon.bindConfigTable()[slot0:GetConfigID()][slot1]
end

slot0_0.sortFunc = function(slot0, slot1_1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in ipairs(slot0.values) do
		table.insert(slot2, function (slot0)
			return (slot1_1 and -1 or 1) * -slot0_0.getWeight(slot0, slot7_1)
		end)
	end

	return slot2
end

return slot0_0
