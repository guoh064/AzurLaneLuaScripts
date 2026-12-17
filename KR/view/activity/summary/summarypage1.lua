slot0 = class("SummaryPage1", import(".SummaryAnimationPage"))

slot0.OnInit = function(slot0)
	local slot5, slot7, slot8, slot11, slot12, slot17, slot18, slot19, slot20
	slot4 = findTF(findTF(slot0._go, "painting"), "mask/painting")

	setText(findTF(findTF(slot0._go, "name"), "Text"), slot0.summaryInfoVO.name)

	slot5 = findTF(slot0._go, "time_line")
	slot6 = {}

	for slot10 = 1, slot5.childCount do
		slot11 = slot5:GetChild(slot10 - 1)
		slot12 = slot11:Find("texts")

		for slot16 = 1, slot12.childCount do
			slot17 = slot12:GetChild(slot16 - 1)
			slot18 = go(slot17).name

			if slot18 == "guildName" then
				slot19 = slot0.summaryInfoVO.guildName
				slot20 = not slot19 or slot19 == ""

				if not slot20 then
					setText(slot17:Find("text/Text"), "「" .. slot19 .. "」")
				end

				setActive(slot17:Find("image"), slot20)
				setActive(slot17:Find("text"), not slot20)
			elseif slot18 == "days" or slot18 == "furnitureCount" or slot18 == "furnitureWorth" then
				setText(slot17:Find("Text"), slot0.summaryInfoVO[slot18])
			elseif slot18 ~= "label" then
				setText(slot17:Find("Text"), "「" .. string.gsub(slot0.summaryInfoVO[slot18], "–", "-") .. "」")
			end
		end

		table.insert(slot6, slot11)
	end

	slot7 = Ship.New({
		configId = slot0.summaryInfoVO.flagShipId
	}):getPainting()
	slot8 = slot0:GetLoader()

	slot8:GetPaintingPrefab({
		slot4,
		slot7,
		"chuanwu"
	}, true, nil)
	setActive(slot0._go, false)
end

return slot0
