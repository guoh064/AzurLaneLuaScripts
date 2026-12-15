slot0 = class("ChapterAirSupportAIAction", import(".ChapterMissileExplodeAction"))

slot0.PlayAIAction = function(slot0_1, slot1_1, slot2_1, slot3)
	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot2_1.viewComponent

			slot1:doPlayAnim("AirStrikeBar", function (slot0)
				setActive(slot0, false)
				slot0_2()
			end)
		end,
		function (slot0)
			table.ParallelIpairsAsync(slot0_1.cellUpdates, function (slot0, slot1, slot2)
				local slot3
				slot3 = slot1_1:GetRawChapterCell(slot1.row, slot1.column)

				slot2_1.viewComponent:strikeEnemy(slot1, "-" .. (slot1.data - (slot3 and slot3.data or 0)) / 100 .. "%", slot2)
			end, slot0)
		end,
		function (slot0)
			slot2_1.viewComponent.levelStageView:SwitchBottomStagePanel(false)
			slot2_1.viewComponent.grid:HideAirSupportAimingMark()
			slot0()
		end,
		slot3
	})
end

return slot0
