local slot0_0
slot0_0 = class("IslandShipDressUpSortPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandDressUpSortUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.sortUIItemList = UIItemList.New(slot0._tf:Find("frame"), slot0._tf:Find("frame/tpl"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.indexData = slot1
	slot0.callback = slot2

	slot0:InitList()
end

slot0_0.InitList = function(slot0_1)
	slot0_1.sortUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = IslandShipDressUpPageNew.SORT_LIST[slot1 + 1]

			setText(slot2:Find("Text"), setColorStr(IslandShipDressUpPageNew.Sort2CN(slot3_2), slot0_1.indexData.sortKey == slot3_2 and "#393a3c" or "#7c7e81"))
			onButton(slot0_1, slot2, function ()
				if slot0_1.callback then
					slot0_1.callback(slot3_2)
				end

				slot0_1:Hide()
			end, SFX_PANEL)
		end
	end)
	slot0_1.sortUIItemList:align(#IslandShipDressUpPageNew.SORT_LIST)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	slot0.callback = nil
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
