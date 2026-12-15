local slot0_0
slot0_0 = class("ChapterBoxAction", import(".ChapterCommonAction"))

slot0_0.applyTo = function(slot0, slot1, slot2)
	if slot2 then
		return true
	end

	slot0.command.chapter = slot1

	slot0.command:doOpenBox()

	return slot0_0.super.applyTo(slot0, slot1, slot2)
end

slot0_0.PlayAIAction = function(slot0, slot1_1, slot2_1, slot3)
	local slot4, slot6_1
	slot4 = slot1_1.fleet.line
	slot6_1 = pg.box_data_template[slot1_1:getChapterCell(slot4.row, slot4.column).attachmentId]

	seriesAsync({
		function (slot0_2)
			local slot1
			if slot6_1.type == ChapterConst.BoxAirStrike then
				slot2_1.viewComponent:doPlayAirStrike(ChapterConst.SubjectChampion, false, slot0_2)

				return
			elseif slot6_1.type == ChapterConst.BoxTorpedo then
				if slot1_1.fleet:canClearTorpedo() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_destroy_torpedo"))
				else
					slot2_1.viewComponent:doPlayTorpedo(slot0_2)

					return
				end
			elseif slot6_1.type == ChapterConst.BoxBanaiDamage then
				slot2_1.viewComponent:doPlayAirStrike(ChapterConst.SubjectChampion, false, slot0_2)

				return
			elseif slot6_1.type == ChapterConst.BoxLavaDamage then
				slot1 = pg.CriMgr.GetInstance()

				slot1:PlaySE_V3("ui-magma")

				slot1 = slot2_1.viewComponent

				slot1:doPlayAnim("AirStrikeLava", function (slot0)
					setActive(slot0, false)
					slot0_2()
				end)

				return
			end

			slot0_2()
		end,
		slot3
	})
end

return slot0_0
