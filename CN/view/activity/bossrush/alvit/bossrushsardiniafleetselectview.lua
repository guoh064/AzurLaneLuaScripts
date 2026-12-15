local slot0_0
slot0_0 = class("BossRushSardiniaFleetSelectView", import("view.activity.BossRush.BossRushFleetSelectView"))

slot0_0.GetTextColor = function(slot0)
	return Color.NewHex("FFFFFF"), Color.NewHex("939494")
end

slot0_0.getUIName = function(slot0)
	return "BossRushSardiniaFleetSelectUI"
end

slot0_0.tempCache = function(slot0)
	return true
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3
	slot0_0.super.didEnter(slot0_1)

	slot2 = slot0_1._tf

	removeOnButton(slot2:Find("BG"))

	slot2 = slot0_1.btnGo

	setText(slot2:Find("Text"), i18n("zengke_series_confirm"))

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG/close"), function ()
		slot0_1:onCancelHard()
	end, SFX_CANCEL)
end

return slot0_0
