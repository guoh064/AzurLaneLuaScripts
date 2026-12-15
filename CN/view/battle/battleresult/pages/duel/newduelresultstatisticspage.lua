local slot0_0
slot0_0 = class("NewDuelResultStatisticsPage", import("..NewBattleResultStatisticsPage"))

slot0_0.UpdatePlayer = function(slot0_1)
	local slot1, slot4, slot6, slot2_1, slot5_1
	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot0_1.playerName.text = slot1:GetName()
	slot2_1 = getProxy(MilitaryExerciseProxy)
	slot2_1 = slot2_1:getSeasonInfo()
	slot4, slot5_1 = SeasonInfo.getNextMilitaryRank(slot2_1.score, slot2_1.rank)
	slot0_1.playerLv.text = SeasonInfo.getMilitaryRank(slot2_1.score, slot2_1.rank).name
	slot0_1.playerExpLabel.text = i18n("word_rankScore")

	slot6 = function()
		slot0_1.playerExp.text = "+" .. NewBattleResultUtil.GetSeasonScoreOffset(slot0_1.contextData.oldRank, slot2_1)
		slot0_1.playerExpBar.fillAmount = slot2_1.score / slot5_1
	end

	if not slot0_1.contextData.autoSkipFlag then
		slot0_1.duelAniamtion = NewBattleResultDuelAniamtion.New(slot0_1.playerExp, slot0_1.playerExpBar, slot5_1, slot0_1.contextData.oldRank, slot2_1)

		slot0_1.duelAniamtion:SetUp(slot6)
	else
		slot6()
	end
end

slot0_0.UpdateChapterName = function(slot0)
	local slot2
	slot2 = getProxy(MilitaryExerciseProxy):getPreRivalById(slot0.contextData.rivalId or 0)
	slot0.chapterName.text = slot2 and slot2.name or ""

	setActive(slot0.opBonus, false)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.duelAniamtion then
		slot0.duelAniamtion:Dispose()

		slot0.duelAniamtion = nil
	end
end

return slot0_0
