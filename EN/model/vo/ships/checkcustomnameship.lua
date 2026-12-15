local slot0_0
slot0_0 = class("CheckCustomNameShip", import("model.vo.Ship"))

slot0_0.getName = function(slot0)
	if getProxy(PlayerProxy):getRawData():ShouldCheckCustomName() then
		return slot0:GetDefaultName()
	else
		return slot0_0.super.getName(slot0)
	end
end

return slot0_0
