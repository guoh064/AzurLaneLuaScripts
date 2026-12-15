local slot0_0, slot1_0
slot0_0 = class("GeZiURExchangePage", import("view.activity.CorePage.Helena.HelenaUrExchangePage"))

slot1_0 = function(slot0)
	return slot0._tf:Find("AD/rw/hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony())
end

slot0_0.Hx4Channel = function(slot0)
	local slot1
	slot1 = slot1_0(slot0)

	if not IsNil(slot1) then
		setActive(slot1, HXSet.isHx())
	end
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	slot0:Hx4Channel()
end

return slot0_0
