slot0 = class("GuildBasePage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	local slot3, slot4
	slot1, slot2 = slot0:getTargetUI()
	slot3 = getProxy(GuildProxy):getRawData()

	if not slot3 then
		return slot0.uiname
	end

	slot4 = slot3:getFaction()

	if slot4 == GuildConst.FACTION_TYPE_BLHX then
		slot0.uiname = slot1
	elseif slot4 == GuildConst.FACTION_TYPE_CSZZ then
		slot0.uiname = slot2
	end

	return slot0.uiname
end

slot0.getTargetUI = function(slot0)
	assert(false)
end

return slot0
