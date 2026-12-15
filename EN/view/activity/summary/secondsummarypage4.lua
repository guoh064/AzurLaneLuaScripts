local slot0_0
slot0_0 = class("SecondSummaryPage4", import(".SummaryAnimationPage"))
slot0_0.PerPageCount = 6
slot0_0.PageTypeFurniture = 1
slot0_0.PageTypeIconFrame = 2

slot0_0.OnInit = function(slot0_1)
	local slot2, slot4, slot6, slot8, slot1_1, slot3_1, slot5_1
	slot1_1 = slot0_1.summaryInfoVO.pageType

	setActive(slot0_1._tf:Find("tip"), slot1_1 == slot0_0.PageTypeFurniture)
	setActive(slot0_1._tf:Find("tip_2"), slot1_1 == slot0_0.PageTypeIconFrame)

	slot2 = nil

	if slot1_1 == slot0_0.PageTypeFurniture then
		slot2 = slot0_1.summaryInfoVO.medalList
	elseif slot1_1 == slot0_0.PageTypeIconFrame then
		slot2 = slot0_1.summaryInfoVO.iconFrameList
	else
		assert(false, "page type error")
	end

	slot3_1 = {}
	slot4 = slot0_0.PerPageCount * (slot0_1.summaryInfoVO.samePage - 1) + 1
	slot8 = #slot2

	for slot8 = slot4, math.min(slot4 + slot0_0.PerPageCount - 1, slot8) do
		table.insert(slot3_1, slot2[slot8])
	end

	slot5_1 = getProxy(AttireProxy)
	slot6 = UIItemList.New(slot0_1._tf:Find("scroll_rect/content"), slot0_1._tf:Find("scroll_rect/content/item_tpl"))

	slot6:make(function (slot0, slot1, slot2_2)
		local slot3, slot4, slot5, slot6
		slot3 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2_2:Find("icon/Image"), slot1_1 == slot0_0.PageTypeFurniture)
			setActive(slot2_2:Find("icon/frame"), slot1_1 == slot0_0.PageTypeIconFrame)
			setActive(slot2_2:Find("date"), slot1_1 == slot0_0.PageTypeFurniture)
			setText(slot2_2:Find("date"), i18n("player_summary_data"))
			setText(slot2_2:Find("from"), i18n("player_summary_from"))

			if slot0_1.summaryInfoVO.pageType == slot0_0.PageTypeFurniture then
				slot4 = slot3_1[slot3]
				slot5 = slot0_1.summaryInfoVO.furnitures[slot4]
				slot6 = pg.furniture_data_template[slot4]

				assert(slot6, slot4)
				GetImageSpriteFromAtlasAsync("furnitureicon/" .. slot6.icon, "", slot2_2:Find("icon/Image"), true)
				setText(slot2_2:Find("controll/name/Text"), slot6.name)
				setText(slot2_2:Find("from/Text"), slot6.gain_by)
				setText(slot2_2:Find("date/Text"), slot5 and slot5:getDate() or i18n("summary_page_un_rearch"))
			elseif slot0_1.summaryInfoVO.pageType == slot0_0.PageTypeIconFrame then
				slot4, slot5 = unpack(slot3_1[slot3])
				slot6 = slot5_1:getAttireFrame(AttireConst.TYPE_ICON_FRAME, slot4)

				setLocalScale(slot2_2:Find("icon/frame"), Vector3(slot5, slot5, slot5))
				slot0_1:GetLoader():RegisterInst(slot2_2:Find("icon/frame"), slot0_1:GetLoader():GetPrefab(slot6:getIcon(), slot6:getConfig("id"), true, function (slot0)
					setParent(slot0, slot2_2:Find("icon/frame"), false)
				end))
				setText(slot2_2:Find("controll/name/Text"), slot6:getConfig("name"))
				setText(slot2_2:Find("from/Text"), slot6:getConfig("gain_by"))
			else
				assert(false, "logic error")
			end
		end
	end)
	slot6:align(#slot3_1)
end

slot0_0.Dispose = function(slot0_1)
	local slot2
	slot2 = slot0_1._tf

	eachChild(slot2:Find("scroll_rect/content"), function (slot0, slot1)
		slot0_1:GetLoader():RemoveInst(slot0:Find("icon/frame"))
	end)
	slot0_0.super.Dispose(slot0_1)
end

return slot0_0
