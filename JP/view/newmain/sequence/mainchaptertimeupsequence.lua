slot0 = class("MainChapterTimeUpSequence")

slot0.Execute = function(slot0, slot1_1)
	local slot2, slot3, slot4
	slot2 = getProxy(ChapterProxy)

	slot2:checkRemasterInfomation()

	slot4 = slot2
	slot3 = slot2.getActiveChapter(slot4)
	slot4 = slot3 and slot2:getMapById(slot3:getConfig("map"))

	if slot3 and (not slot3:inWartime() or not slot4:isRemaster() and not slot3:inActTime()) then
		ChapterOpCommand.PrepareChapterRetreat(function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_chapter_timeout"))

			if slot1_1 then
				slot1_1()
			end
		end)
	elseif slot1_1 then
		slot1_1()
	end
end

return slot0
