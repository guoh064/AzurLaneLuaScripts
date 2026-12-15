local slot0_0
slot0_0 = class("CourtYardStoreyPreviewModule", import(".CourtYardStoreyModule"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
	slot0.bgmAgent:Clear()
end

slot0_0.EnableZoom = function(slot0, slot1)
	slot0.zoomAgent.enabled = false
end

return slot0_0
