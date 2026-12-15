local slot0_0
slot0_0 = class("TrackConst")

slot0_0.GetTrackData = function(slot0, slot1, ...)
	return {
		system = slot0,
		id = slot1,
		desc = slot0_0.GetDesc(slot0, slot1, ...)
	}
end

slot0_0.GetDesc = function(slot0, slot1, ...)
	return slot0_0["Build" .. slot0 .. "Action" .. slot1 .. "Desc"](unpack({
		...
	}))
end

slot0_0.SYSTEM_SHOP = 1
slot0_0.ACTION_ENTER_MAIN = 1
slot0_0.ACTION_ENTER_GIFT = 2
slot0_0.ACTION_BUY_RECOMMEND = 3
slot0_0.ACTION_LOOKUP_RECOMMEND = 4

slot0_0.Build1Action1Desc = function(slot0)
	return slot0 and "1" or "0"
end

slot0_0.Build1Action2Desc = function(slot0)
	return slot0 and "1" or "0"
end

slot0_0.Build1Action3Desc = function(slot0)
	return slot0 .. ""
end

slot0_0.Build1Action4Desc = function(slot0)
	return slot0 .. ""
end

return slot0_0
