local slot0_0
slot0_0 = class("AgoraBuildingMap", import(".AgoraMap"))

slot0_0.GenMap = function(slot0, slot1)
	return slot0_0.super.GenMap(slot0, Vector2(100, 100))
end

return slot0_0
