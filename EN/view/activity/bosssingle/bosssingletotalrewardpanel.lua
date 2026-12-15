local slot0_0
slot0_0 = class("BossSingleTotalRewardPanel", import("view.activity.worldboss.ActivityBossTotalRewardPanel"))

slot0_0.getUIName = function(slot0)
	return "BossSingleTotalRewardPanel"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
	setText(slot0.window:Find("Fixed/ButtonGO/pic"), i18n("autofight_onceagain"))
end

slot0_0.UpdateView = function(slot0_1)
	local slot4, slot1_1
	slot0_0.super.UpdateView(slot0_1)

	slot1_1 = slot0_1.contextData
	slot4 = slot0_1.window

	onButton(slot0_1, slot4:Find("Fixed/ButtonGO"), function ()
		existCall(slot1_1.onConfirm)
		slot0_1:closeView()
	end, SFX_CONFIRM)

	slot4 = slot0_1.window

	onButton(slot0_1, slot4:Find("Fixed/ButtonExit"), function ()
		triggerButton(slot0_1._tf:Find("BG"))
	end)
end

return slot0_0
