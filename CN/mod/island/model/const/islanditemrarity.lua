local slot0_0
slot0_0 = class("IslandItemRarity")
slot0_0.GREY = 1
slot0_0.BLUE = 2
slot0_0.PURPLE = 3
slot0_0.ORANGE = 4

slot0_0.Rarity2FrameName = function(slot0)
	if not slot0_0.RARITY2FRAME then
		slot0_0.RARITY2FRAME = {
			"rarity_grey",
			"rarity_blue",
			"rarity_purple",
			"rarity_orange"
		}
	end

	return slot0_0.RARITY2FRAME[slot0]
end

return slot0_0
