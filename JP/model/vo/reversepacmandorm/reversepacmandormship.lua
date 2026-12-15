local slot0_0
slot0_0 = class("ReversePacmanDormShip", import("model.vo.Ship"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.roleID = slot1.roleID
end

return slot0_0
