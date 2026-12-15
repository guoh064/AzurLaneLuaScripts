local slot0_0
slot0_0 = class("SecondSummaryPage3", import(".SummaryAnimationPage"))

slot0_0.OnInit = function(slot0)
	local slot1, slot3
	setActive(slot0._tf:Find("propose_panel"), slot0.summaryInfoVO.isProPose)
	setActive(slot0._tf:Find("un_panel"), not slot0.summaryInfoVO.isProPose)

	if slot0.summaryInfoVO.isProPose then
		slot1 = Ship.New({
			configId = slot0.summaryInfoVO.firstLadyId
		}):getPainting()
		slot2 = slot0._tf:Find("propose_panel")
		slot3 = slot0:GetLoader()

		slot3:GetPaintingPrefab({
			slot2:Find("paint_panel/painting"),
			slot1,
			"chuanwu"
		}, true, nil)
		setText(slot2:Find("window_5/ship_name/Text"), slot0.summaryInfoVO.firstProposeName)
		setText(slot2:Find("window_5/day/Text"), slot0.summaryInfoVO.proposeTime)
		setText(slot2:Find("window_6/number/Text"), slot0.summaryInfoVO.proposeCount)
		setText(slot2:Find("window_6/number_2/Text"), slot0.summaryInfoVO.maxIntimacyNum)
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0, slot1, slot0._tf:Find(slot0.summaryInfoVO.isProPose and "propose_panel" or "un_panel"))
end

return slot0_0
