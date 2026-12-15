local slot0, slot1_0
slot0 = class("WinConditionDisplayPanel", BaseSubView)

slot0.getUIName = function(slot0)
	return "WinConditionDisplayPanel"
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.listTF = slot1:Find("window/bg/awards/awardList")
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("window/top/btnBack")
	slot1 = slot0_1._tf
	slot0_1.winCondtitle = slot1:Find("window/bg/winCond/title/text")

	setText(slot0_1.winCondtitle, i18n("text_win_condition"))

	slot1 = slot0_1._tf
	slot0_1.winCondDesc = slot1:Find("window/bg/winCond/desc")
	slot1 = slot0_1._tf
	slot0_1.loseCondtitle = slot1:Find("window/bg/loseCond/title/text")

	setText(slot0_1.loseCondtitle, i18n("text_lose_condition"))

	slot1 = slot0_1._tf
	slot0_1.loseCondDesc = slot1:Find("window/bg/loseCond/desc")
	slot1 = slot0_1._tf
	slot0_1.rewardList = slot1:Find("window/bg/awards")
	slot1 = slot0_1.rewardList
	slot0_1.rewardtip = slot1:Find("text")

	setText(slot0_1.rewardtip, i18n("desc_defense_reward"))

	slot1 = slot0_1.rewardList
	slot0_1.rewardWord = slot1:Find("desc")

	setText(slot0_1.rewardWord, i18n("word_reward"))

	slot1 = slot0_1.rewardList
	slot0_1.rewardCond = slot1:Find("cond")

	setText(slot0_1.rewardCond, i18n("text_rest_HP"))
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot1_0 = {
	"s",
	"a",
	"b"
}

slot0.UpdateList = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot11, slot12
	slot5 = nil

	if #slot3 == 3 then
		slot0_1.listTF:GetChild(1).gameObject:SetActive(true)
		slot0_1.listTF:GetChild(2).gameObject:SetActive(true)
		slot0_1.listTF:GetChild(3).gameObject:SetActive(true)

		slot5 = {
			3,
			2,
			1
		}
	elseif #slot3 == 2 then
		slot0_1.listTF:GetChild(1).gameObject:SetActive(true)
		slot0_1.listTF:GetChild(2).gameObject:SetActive(false)
		slot0_1.listTF:GetChild(3).gameObject:SetActive(true)

		slot5 = {
			3,
			1
		}
	elseif #slot3 == 1 then
		slot0_1.listTF:GetChild(1).gameObject:SetActive(false)
		slot0_1.listTF:GetChild(2).gameObject:SetActive(true)
		slot0_1.listTF:GetChild(3).gameObject:SetActive(false)

		slot5 = {
			2
		}
	end

	slot6 = false

	for slot10 = 1, #slot3 do
		local slot13_1
		slot11 = slot0_1.listTF:GetChild(slot5[slot10])
		slot12 = tostring(slot2[slot10] - 1)

		if slot2[slot10] - 1 ~= slot2[slot10 + 1] then
			slot12 = tostring(slot2[slot10 + 1]) .. "-" .. slot12
		end

		setText(slot11:Find("text"), slot12)

		slot13_1 = slot3[slot10]

		updateDrop(slot11:Find("award"), slot13_1, {
			hideName = true
		})
		onButton(slot0_1, slot11:Find("award"), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot13_1)
		end, SFX_PANEL)

		slot6 = slot6 or slot2[slot10 + 1] <= slot4

		setActive(slot11:Find("mask"), not (not slot6 and slot2[slot10 + 1] <= slot4))
	end
end

slot0.Enter = function(slot0, slot1)
	setText(slot0.winCondDesc, i18n(slot1:getConfig("win_condition_display")))
	setText(slot0.loseCondDesc, i18n(slot1:getConfig("lose_condition_display")))

	slot2 = slot1:getPlayType() == ChapterConst.TypeDefence

	setActive(slot0.rewardList, slot2)

	if slot2 then
		slot0:UpdateRewardList(slot1)
	end

	slot0:Show()
	Canvas.ForceUpdateCanvases()
end

slot0.UpdateRewardList = function(slot0, slot1)
	local slot3, slot4, slot5, slot11
	slot3 = pg.chapter_defense[slot1.id]

	if not slot3 then
		return
	end

	slot4 = Clone(slot3.score)

	table.insert(slot4, 1, slot3.port_hp + 1)

	slot5 = {}

	for slot9, slot10 in ipairs(slot1_0) do
		slot11 = slot3["evaluation_display_" .. slot10]

		if #slot11 > 0 then
			table.insert(slot5, {
				type = slot11[1],
				id = slot11[2],
				count = slot11[3]
			})
		end
	end

	slot0:UpdateList(slot3, slot4, slot5, slot1.BaseHP)
end

return slot0
