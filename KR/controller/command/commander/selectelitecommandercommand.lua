slot0 = class("SelectEliteCommanderCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot2 = slot1:getBody()
	slot3 = slot2.chapterId
	slot4 = slot2.index
	slot5 = slot2.pos
	slot6 = slot2.commanderId
	slot7 = slot2.callback
	slot8 = getProxy(ChapterProxy)
	slot9 = slot8:getChapterById(slot3)

	if slot6 and slot6 ~= 0 then
		slot10, slot11 = Commander.canEquipToEliteChapter(slot3, slot4, slot5, slot6)

		if not slot10 then
			pg.TipsMgr.GetInstance():ShowTips(slot11)

			return
		end
	end

	slot9:updateCommander(slot4, slot5, slot6)
	slot8:updateChapter(slot9)
	slot8:duplicateEliteFleet(slot9)

	if slot7 then
		slot7()
	end
end

return slot0
