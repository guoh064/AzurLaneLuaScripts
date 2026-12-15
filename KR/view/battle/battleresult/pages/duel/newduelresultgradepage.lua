slot0 = class("NewDuelResultGradePage", import("..NewBattleResultGradePage"))

slot0.UpdateChapterName = function(slot0)
	local slot2
	slot2 = getProxy(MilitaryExerciseProxy):getPreRivalById(slot0.contextData.rivalId or 0)

	setText(slot0.gradeChapterName, slot2 and slot2.name or "")
end

return slot0
