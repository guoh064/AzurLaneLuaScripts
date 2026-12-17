local slot0_0
slot0_0 = class("SecondSummaryPage6", import(".SummaryAnimationPage"))

slot0_0.OnInit = function(slot0)
	local slot4
	slot1 = slot0.summaryInfoVO.skinId > 0

	setActive(slot0._tf:Find("skin_panel"), slot1)
	setActive(slot0._tf:Find("un_panel"), not slot1)

	if slot1 then
		slot3 = slot0._tf:Find("skin_panel")
		slot4 = slot0:GetLoader()

		slot4:GetPaintingPrefab({
			slot3:Find("paint_panel/painting"),
			pg.ship_skin_template[slot0.summaryInfoVO.skinId].painting,
			"chuanwu"
		}, true, nil)
		setText(slot3:Find("window_7/count/Text"), slot0.summaryInfoVO.skinNum)
		setText(slot3:Find("window_7/ship/Text"), slot0.summaryInfoVO.skinShipNum)
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0, slot1, slot0._tf:Find(slot0.summaryInfoVO.skinId > 0 and "skin_panel" or "un_panel"))
end

return slot0_0
