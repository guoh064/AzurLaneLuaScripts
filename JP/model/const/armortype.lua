local slot0_0
slot0_0 = class("ArmorType")
slot0_0.Light = 1
slot0_0.Medium = 2
slot0_0.Heavy = 3

slot0_0.Type2Name = function(slot0)
	if not slot0_0.names then
		slot0_0.names = {
			i18n("word_lightArmor"),
			i18n("word_mediumArmor"),
			i18n("word_heavyarmor")
		}
	end

	return slot0_0.names[slot0]
end

return slot0_0
