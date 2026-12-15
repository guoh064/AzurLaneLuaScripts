local slot0_0
slot0_0 = class("CourtYardThemeOwner", import("model.vo.Player"))

slot0_0.GetName = function(slot0)
	if getProxy(PlayerProxy):getRawData():ShouldCheckCustomName() then
		return i18n("nodisplay_player_home_share")
	else
		return slot0_0.super.GetName(slot0)
	end
end

return slot0_0
