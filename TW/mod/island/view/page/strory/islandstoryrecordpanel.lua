local slot0_0
slot0_0 = class("IslandStoryRecordPanel", import("Mgr.Story.NewStoryRecordPanel"))

slot0_0.Ctor = function(slot0, slot1)
	slot0.view = slot1

	slot0_0.super.Ctor(slot0)
end

slot0_0.GetUIName = function(slot0)
	return "IslandStoryRecordUI"
end

slot0_0.GetParent = function(slot0)
	return slot0.view._tf
end

slot0_0.UpdateIcon = function(slot0, slot1, slot2)
	GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. slot1.icon, "", slot2:Find("Image"))
end

slot0_0.BlurPanel = function(slot0)
end

slot0_0.UnOverlayPanel = function(slot0)
end

return slot0_0
