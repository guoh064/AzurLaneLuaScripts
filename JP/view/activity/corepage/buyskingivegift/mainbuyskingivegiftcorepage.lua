local slot0_0
slot0_0 = class("MainBuySkinGiveGiftCorePage", import("view.activity.CorePage.CoreActivityMainScene"))
slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.getUIName = function(slot0)
	return "MainBuySkinGiveGiftCorePage"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.btnBack = slot0._tf:Find("adapt/TopPage/top/btn_back")
end

slot0_0.OnToggleUpdate = function(slot0, slot1, slot2)
	slot0:OnToggleName(slot1, slot2)
end

return slot0_0
