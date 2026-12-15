local slot0_0
slot0_0 = class("IslandOrderUpgradePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandOrderUpgradeUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.levelTxt = slot0._tf:Find("level"):GetComponent(typeof(Text))
	slot0.nextLevelTxt = slot0._tf:Find("next_level"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.levelTxt.text = slot1 - 1
	slot0.nextLevelTxt.text = slot1
	slot0.callback = slot2
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.callback then
		slot0.callback()

		slot0.callback = nil
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
