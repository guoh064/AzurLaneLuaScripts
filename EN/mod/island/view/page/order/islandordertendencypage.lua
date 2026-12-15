local slot0_0
slot0_0 = class("IslandOrderTendencyPage", import("Mod.Island.View.page.msgbox.window.IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandOrderTendencyUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.toggles = {
		[IslandOrderSlot.TENDENCY_TYPE_COMMON] = slot0._tf:Find("toggle/1"),
		[IslandOrderSlot.TENDENCY_TYPE_EASY] = slot0._tf:Find("toggle/0"),
		[IslandOrderSlot.TENDENCY_TYPE_HARD] = slot0._tf:Find("toggle/2")
	}

	setText(slot0._tf:Find("toggle/0/Text"), i18n("island_order_difficulty_2"))
	setText(slot0._tf:Find("toggle/1/Text"), i18n("island_order_difficulty_1"))
	setText(slot0._tf:Find("toggle/2/Text"), i18n("island_order_difficulty_3"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.onYes then
			slot0_1.onYes(slot0_1.selectedIndex)
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)

	slot0.selectedIndex = slot0.settings.selected or IslandOrderSlot.TENDENCY_TYPE_COMMON

	slot0:FlushToggles()
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)

	slot0.settings = nil
end

slot0_0.FlushToggles = function(slot0_1)
	for slot4_1, slot5 in pairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.selectedIndex = slot4_1

				slot0_1:UpdateContent()
			end
		end, SFX_PANEL)
	end

	triggerToggle(slot0_1.toggles[slot0_1.selectedIndex], true)
end

slot0_0.UpdateContent = function(slot0)
	slot0.contentTxt.text = IslandOrderSlot.TENDENCY2TIP(slot0.selectedIndex)
end

return slot0_0
