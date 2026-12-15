slot0 = class("NewLimitChallengeResultGradePage", import("..NewBattleResultGradePage"))

slot0.GetGetObjectives = function(slot0)
	local slot1, slot2, slot7
	slot1 = slot0.contextData
	slot2 = {}

	if ys.Battle.BattleConst.BattleScore.C < slot1.statistics._battleScore then
		slot7 = ys.Battle.BattleTimerView.formatTime(math.floor(slot1.statistics._totalTime))

		table.insert(slot2, {
			text = setColorStr(i18n("battle_result_total_time"), "#FFFFFFFF"),
			value = setColorStr(slot7, COLOR_YELLOW)
		})
	end

	return slot2
end

return slot0
