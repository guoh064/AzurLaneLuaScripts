slot0 = class("SummaryPage5", import(".SummaryAnimationPage"))

slot0.OnInit = function(slot0_1)
	local slot4, slot9, slot10, slot15, slot16
	onButton(slot0_1, findTF(slot0_1._go, "share"), function ()
		if slot0_1:inAnim() then
			return
		end

		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeSummary)
	end, SFX_PANEL)
	setText(findTF(findTF(slot0_1._go, "frame/name"), "Text"), slot0_1.summaryInfoVO.name)

	slot4 = findTF(slot0_1._go, "frame/texts")
	slot0_1.textTFs = {}

	for slot8 = 1, slot4.childCount do
		slot9 = slot4:GetChild(slot8 - 1)
		slot10 = go(slot9).name

		if slot10 == "list" or slot10 == "list1" then
			for slot14 = 1, slot9.childCount do
				slot15 = slot9:GetChild(slot14 - 1)
				slot16 = go(slot15).name

				setActive(slot15, (slot16 ~= "guildName" or slot0_1.summaryInfoVO:hasGuild()) and (slot16 ~= "medalCount" or not not slot0_1.summaryInfoVO:hasMedal()))

				if go(slot15).name ~= "label" then
					if slot16 == "guildName" or slot16 == "chapterName" then
						setText(slot15:Find("image/Text"), "「" .. string.gsub(slot0_1.summaryInfoVO[go(slot15).name] .. "」", "–", "-"))
					else
						setText(slot15:Find("image/Text"), slot0_1.summaryInfoVO[go(slot15).name])
					end
				end
			end
		elseif slot10 ~= "label" then
			setText(slot9:Find("Text"), slot0_1.summaryInfoVO[slot10])
		end

		table.insert(slot0_1.textTFs, slot9)
	end

	setActive(slot0_1._go, false)
end

slot0.Clear = function(slot0)
end

return slot0
