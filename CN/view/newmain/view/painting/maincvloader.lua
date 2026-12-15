slot0 = class("MainCVLoader")

slot0.Ctor = function(slot0, slot1)
end

slot0.Load = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	if slot0_1.preCvCueSheetName == slot1_1 then
		slot0_1:Play(slot2_1, slot3_1, slot4_1)
	else
		slot0_1:Unload()

		slot5 = pg.CriMgr.GetInstance()

		slot5:LoadCueSheet(slot1_1, function (slot0)
			slot0_1.preCvCueSheetName = slot1_1

			if slot0 then
				slot0_1:Play(slot2_1, slot3_1, slot4_1)
			else
				slot4_1(-1)
			end
		end)
	end
end

slot0.preloadCv = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = pg.CriMgr.GetInstance()

	slot3:LoadCueSheet(slot1, function (slot0)
		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0.Play = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot0_1:Stop()

	slot4 = function()
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_1, function (slot0)
			if slot0 then
				slot0_1._currentVoice = slot0.playback

				slot3_1(slot0:GetLength() * 0.001)
			else
				slot3_1(-1)
			end
		end)
	end

	if (slot2 or 0) <= 0 then
		slot4()
	else
		slot0_1.timer = Timer.New(slot4, slot2, 1)

		slot0_1.timer:Start()
	end
end

slot0.Stop = function(slot0)
	slot0:RemoveTimer()

	if slot0._currentVoice then
		slot0._currentVoice:Stop(true)
	end
end

slot0.Unload = function(slot0)
	slot0:Stop()

	if slot0.preCvCueSheetName then
		pg.CriMgr.GetInstance():UnloadCueSheet(slot0.preCvCueSheetName)

		slot0.preCvCueSheetName = nil
	end
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:Unload()
end

return slot0
