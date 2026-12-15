local slot0_0
slot0_0 = class("IslandMsgBoxSingleItemWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxWithSingleItem"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.itemTr = slot0._tf:Find("IslandItemTpl")
	slot0.nameTxt = slot0._tf:Find("name"):GetComponent(typeof(Text))
	slot0.ownTxt = slot0._tf:Find("own"):GetComponent(typeof(Text))
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("way/Viewport/list"), slot0._tf:Find("way/Viewport/list/tpl"))
	slot0.contentTF = slot0._tf:Find("way/Viewport/list")

	setText(slot0._tf:Find("label/Text"), i18n("island_get_way"))
end

slot0_0.OnShow = function(slot0)
	local slot2
	slot0_0.super.OnShow(slot0)

	slot2 = slot0.settings.itemId

	slot0:FlushMain(slot2)
	slot0:FlushAcquiringWay(slot2)
end

slot0_0.FlushMain = function(slot0, slot1)
	slot2 = pg.island_item_data_template[slot1]
	slot0.nameTxt.text = slot2.name
	slot0.contentTxt.text = slot2.desc
	slot0.ownTxt.text = i18n("island_own_cnt") .. setColorStr(getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetOwnCount(slot1), "#39beff")

	updateCustomDrop(slot0.itemTr, Drop.New({
		count = 0,
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot1
	}))
end

slot0_0.FlushAcquiringWay = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = IslandItem.New({
		num = 0,
		id = slot1
	}):GetAcquiringWay()
	slot4 = #slot3_1 > 0

	setActive(slot0_1._tf:Find("line"), slot4)
	setActive(slot0_1._tf:Find("label"), slot4)
	setActive(slot0_1._tf:Find("way"), slot4)
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			setText(slot2:Find("Text"), slot3_2[1])
			setText(slot2:Find("go/Text"), i18n("island_word_go"))
			onButton(slot0_1, slot2:Find("go"), function ()
				local slot0
				slot0 = Clone(slot3_2[2])

				table.remove(slot0, 1)
				slot0_1:GetMsgBoxMgr():emit(IslandMediator.OPEN_PAGE, slot0[1], slot0)
				slot0_1:Hide()
			end, SFX_PANEL)
			setActive(slot2:Find("go"), slot3_2[2] and #slot3_2[2] > 0)
		end
	end)
	slot0_1.uiItemList:align(#slot3_1)

	if not IsNil(slot0_1.contentTF) then
		setAnchoredPosition(slot0_1.contentTF, {
			x = 0,
			y = 0
		})
	end
end

slot0_0.FlushBtn = function(slot0, slot1)
	setActive(slot0.cancelBtn, false)
end

return slot0_0
