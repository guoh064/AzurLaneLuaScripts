local slot0_0
slot0_0 = class("IslandSeasonSwitchPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandSeasonSwitchPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.uiList = UIItemList.New(slot0._tf:Find("frame/filter_panel/list/content"), slot0._tf:Find("frame/filter_panel/list/content/tpl"))
	slot0.selectorPanel = slot0._tf:Find("frame/filter_panel")
	slot0.fliterBtn = slot0._tf:Find("frame/filter")
	slot0.filterTxt = slot0.fliterBtn:Find("Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.fliterBtn, function ()
		slot0_1.isOpen = not slot0_1.isOpen

		slot0_1:UpdateSelector()
	end, SFX_PANEL)

	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.callback = slot2
	slot0.isOpen = false

	slot0:UpdateSelector()

	slot0.filterTxt.text = pg.island_season[slot1].name_short
end

slot0_0.UpdateSelector = function(slot0)
	local slot1
	if slot0.isOpen then
		slot1 = IslandSeasonAgency.GetCurrentSeason()

		slot0.uiList:align(PLATFORM_CODE == PLATFORM_CHT and slot1 - IslandSeasonAgency.TW_SEASON_START or slot1 - 1 or 0)
	end

	setActive(slot0.selectorPanel, slot0.isOpen)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.isOpen then
		slot0.isOpen = false

		slot0:UpdateSelector()
	end
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1
	slot3_1 = nil
	slot3_1 = PLATFORM_CODE == PLATFORM_CHT and IslandSeasonAgency.TW_SEASON_START + slot1 or slot1 + 1
	slot4_1 = pg.island_season[slot3_1].name_short

	setText(slot2, slot4_1)
	onButton(slot0_1, slot2, function ()
		slot0_1.filterTxt.text = slot4_1

		if slot0_1.callback then
			slot0_1.callback(slot3_1)
		end
	end, SFX_PANEL)
end

return slot0_0
