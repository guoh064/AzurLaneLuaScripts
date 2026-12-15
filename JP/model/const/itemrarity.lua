local slot0_0
slot0_0 = class("ItemRarity")
slot0_0.Gray = 1
slot0_0.Blue = 2
slot0_0.Purple = 3
slot0_0.Gold = 4
slot0_0.SSR = 5

slot0_0.Rarity2Print = function(slot0)
	if math.clamp(slot0, 1, 9) == slot0 then
		return tostring(slot0)
	else
		return slot0_0.Gray
	end
end

slot0_0.colors = {
	"FFFFFFFF",
	"41D7FFFF",
	"CC7BFFFF",
	"FDC637FF",
	"FF5E39FF",
	"FFFFFFFF",
	"FDC637FF",
	"FFFFFFFF",
	"FDC637FF"
}

slot0_0.Rarity2HexColor = function(slot0)
	return slot0_0.colors[slot0]
end

slot0_0.frameColors = {
	"BDBDBDFF",
	"65C7FFFF",
	"BFA3FFFF",
	"FFE743FF",
	"FFFFFFFF",
	"FFFFFFFF",
	"FFE743FF",
	"FFFFFFFF",
	"FFE743FF"
}

slot0_0.Rarity2FrameHexColor = function(slot0)
	return slot0_0.frameColors[slot0]
end

return slot0_0
