slot0 = class("NewCardPuzzleResultGradePage", import("..NewBattleResultGradePage"))

slot0.LoadBG = function(slot0_1, slot1_1)
	LoadAnyAsync("BattleResultItems/" .. "CommonBg", "", nil, function (slot0)
		if slot0_1.exited or IsNil(slot0) then
			if slot1_1 then
				slot1_1()
			end

			return
		end

		setParent(slot0, slot0_1.bgTr)
		slot0.transform:SetAsFirstSibling()

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.LoadGrade = function(slot0, slot1)
	slot2, slot3 = NewBattleResultUtil.Score2Grade(slot0.contextData.score)

	LoadImageSpriteAsync(slot2, "", slot0.gradeIcon, true)
	LoadImageSpriteAsync(slot3, "", slot0.gradeTxt, true)

	if slot1 then
		slot1()
	end
end

slot0.SetUp = function(slot0_1, slot1_1)
	slot0_1:Show()
	seriesAsync({
		function (slot0)
			slot0_1:LoadBGAndGrade(slot0)
		end,
		function (slot0)
			slot0_1:PlayEnterAnimation(slot0)
		end,
		function (slot0)
			slot0_1:RegisterEvent(slot0)
		end
	}, function ()
		slot0_1:Clear()
		slot0_1:Destroy()
		slot1_1()
	end)
end

return slot0
