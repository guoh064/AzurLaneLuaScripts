local slot0_0
slot0_0 = class("NewWorldBossResultStatisticsPage", import("..NewBattleResultStatisticsPage"))

slot0_0.UpdateGrade = function(slot0)
	LoadImageSpriteAsync("battlescore/grade_label_clear", slot0.gradeTxt, false)
	setActive(slot0.gradeIcon, false)
	setActive(slot0.topPanel:Find("grade/label"), false)
end

slot0_0.LoadBG = function(slot0_1, slot1_1)
	LoadAnyAsync("BattleResultItems/" .. "CommonBg", "", nil, function (slot0)
		local slot1
		if slot0_1.exited or IsNil(slot0) then
			if slot1_1 then
				slot1_1()
			end

			return
		end

		slot1 = Object.Instantiate(slot0, slot0_1._tf)

		slot1.transform:SetAsFirstSibling()

		slot0_1.effectTr = slot1.transform

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.UpdateOutput = function(slot0, slot1)
	setText(slot1:Find("Text"), slot0.contextData.statistics.specificDamage)
end

slot0_0.UpdateCommanders = function(slot0_1, slot1_1)
	LoadAnyAsync("BattleResultItems/Worldboss", "", nil, function (slot0)
		if slot0_1.exited or IsNil(slot0) then
			slot1_1()

			return
		end

		slot0_1:UpdateOutput(Object.Instantiate(slot0, slot0_1.topPanel).transform)
		slot1_1()
	end)
end

slot0_0.UpdatePlayer = function(slot0)
	setActive(slot0.topPanel:Find("exp"), false)
end

slot0_0.RegisterEvent = function(slot0, slot1)
	slot0_0.super.RegisterEvent(slot0, slot1)
	triggerButton(slot0.statisticsBtn)
	setActive(slot0.statisticsBtn, false)
end

slot0_0.UpdatePainting = function(slot0, slot1)
	slot0:UpdatePaintingPosition()
	slot0:UpdateMvpPainting(slot1)
end

slot0_0.UpdateChapterName = function(slot0)
	slot0.chapterName.text = ""

	setActive(slot0.opBonus, false)
end

return slot0_0
