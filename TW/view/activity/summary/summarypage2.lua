slot0 = class("SummaryPage2", import(".SummaryAnimationPage"))

slot0.OnInit = function(slot0)
	local slot2, slot5, slot6, slot7, slot8
	setText(findTF(slot0._go, "name/Text"), slot0.summaryInfoVO.firstProposeName)

	slot2 = findTF(slot0._go, "texts")
	slot0.textTFs = {}

	for slot6 = 1, slot2.childCount do
		slot7 = slot2:GetChild(slot6 - 1)
		slot8 = go(slot7).name

		if slot8 ~= "label" then
			setText(slot7:Find("Text"), slot0.summaryInfoVO[slot8])
		end

		table.insert(slot0.textTFs, slot7)
	end

	setText(findTF(slot0._go, "name/date"), slot0.summaryInfoVO.firstLadyTime)

	slot5 = findTF(slot0._go, "painting"):Find("mask/painting")
	slot6 = Ship.New({
		configId = slot0.summaryInfoVO.firstLadyId
	}):getPainting()
	slot7 = slot0:GetLoader()

	slot7:GetPaintingPrefab({
		slot5,
		slot6,
		"chuanwu"
	}, true, nil)
	setActive(slot0._go, false)
end

slot0.Clear = function(slot0)
end

return slot0
