slot0 = class("EducateCharCvLoader")

slot0.Play = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot5
	slot0_1:Stop()

	slot5 = function()
		pg.CriMgr.GetInstance():PlayCV_V3(slot2_1, slot1_1, function (slot0)
			if slot0 then
				slot0_1._currentVoice = slot0.playback

				slot4_1(slot0:GetLength() * 0.001)
			else
				slot4_1(-1)
			end
		end)
	end

	if (slot3 or 0) <= 0 then
		slot5()
	else
		slot0_1.timer = Timer.New(slot5, slot3, 1)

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
