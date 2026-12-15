local slot0_0, slot1_0
slot0_0 = class("AnniversaryIslandStoreHouse2023Window", import("view.base.BaseUI"))

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0.loader = AutoLoader.New()
end

slot0_0.getUIName = function(slot0)
	return "AnniversaryIslandStoreHouse2023Window"
end

slot1_0 = "ui/AtelierCommonUI_atlas"

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, slot1_0)

	return slot1
end

slot0_0.preload = function(slot0_1, slot1)
	table.ParallelIpairsAsync({
		slot1_0
	}, function (slot0, slot1, slot2)
		slot0_1.loader:LoadBundle(slot1, slot2)
	end, slot1)
end

slot0_0.init = function(slot0)
	slot0.storehouseRect = slot0._tf:Find("Window/ScrollView"):GetComponent("LScrollRect")

	setActive(slot0._tf:Find("Window/ScrollView/Item"), false)
end

slot0_0.SetActivity = function(slot0_1, slot1)
	slot0_1.items = slot1:GetAllVitems()
	slot0_1.itemList = {}

	table.Foreach(slot0_1.items, function (slot0, slot1)
		if slot1 <= 0 then
			return
		end

		table.insert(slot0_1.itemList, WorkBenchItem.New({
			configId = slot0,
			count = slot1
		}))
	end)
	table.sort(slot0_1.itemList, function (slot0, slot1)
		return slot0:GetConfigID() < slot1:GetConfigID()
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.storehouseRect.onUpdateItem = function(slot0, slot1)
		local slot2, slot3_2
		slot2 = tf(slot1)
		slot3_2 = slot0_1.itemList[slot0 + 1]

		slot0_1:UpdateItem(slot2:Find("IconBG"), slot3_2)
		setScrollText(slot2:Find("NameBG/Rect/Name"), slot3_2:GetName())
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(WorkBenchItemDetailMediator.SHOW_DETAIL, slot3_2)
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1._tf:Find("Window/Close"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:onBackPressed()
	end)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1
	slot1 = slot0.itemList

	setActive(slot0._tf:Find("Window/Empty"), #slot1 == 0)
	setActive(slot0._tf:Find("Window/ScrollView"), #slot1 > 0)
	slot0.storehouseRect:SetTotalCount(#slot1)
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	slot0.loader:GetSpriteQuiet(slot1_0, "icon_frame_" .. slot2:GetRarity(), slot1)
	slot0.loader:GetSpriteQuiet(slot2:GetIconPath(), "", slot1:Find("Icon"))

	if not IsNil(slot1:Find("Text")) then
		setText(slot1:Find("Text"), slot2.count)
	end
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
end

return slot0_0
