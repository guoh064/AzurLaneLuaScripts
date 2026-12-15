local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleStoryWave = class("BattleStoryWave", slot0_0.Battle.BattleWaveInfo)
slot0_0.Battle.BattleStoryWave.__name = "BattleStoryWave"
slot1_0 = slot0_0.Battle.BattleStoryWave

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.SetWaveData = function(slot0, slot1)
	slot1_0.super.SetWaveData(slot0, slot1)

	slot0._storyID = slot0._param.id
end

slot1_0.DoWave = function(slot0_1)
	local slot1, slot2, slot4, slot5
	slot1_0.super.DoWave(slot0_1)

	slot1 = true
	slot2 = false

	if slot0_0.Battle.BattleDataProxy.GetInstance():GetInitData().battleType == SYSTEM_SCENARIO then
		slot4 = getProxy(ChapterProxy):getActiveChapter(true)

		if slot4 then
			slot2 = slot4:IsAutoFight() or slot2
		end

		slot5 = slot0_1._param.progress

		if slot5 then
			if not slot4 then
				slot1 = false
			else
				slot5 = math.min(slot4.progress + slot4:getConfig("progress_boss"), 100)

				if slot5 < slot0_1._param.progress then
					slot1 = false
				end
			end
		end

		slot5 = slot4 and getProxy(ChapterProxy):getMapById(slot4:getConfig("map"))

		if slot5 and slot5:getRemaster() then
			slot1 = false
		end
	end

	if slot1 then
		pg.MsgboxMgr.GetInstance():hide()
		ChapterOpCommand.PlayChapterStory(slot0_1._storyID, function (slot0, slot1)
			if slot0 then
				slot0_1:doFail(slot1)
			else
				slot0_1:doPass(slot1)
			end
		end, slot2, slot0_0.Battle.BattleDataProxy.GetInstance():GetInitData().isMemory)
		gcAll()
	else
		slot0_1:doPass()
	end
end

slot1_0.doPass = function(slot0, slot1)
	slot0_0.Battle.BattleDataProxy.GetInstance():AddWaveFlag(slot1)
	slot1_0.super.doPass(slot0)
end

slot1_0.doFail = function(slot0, slot1)
	slot0_0.Battle.BattleDataProxy.GetInstance():AddWaveFlag(slot1)
	slot1_0.super.doFail(slot0)
end
