slot0 = class("GuildEventTimerView")

slot0.Flush = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9
	slot0_1.text = slot1_1

	slot0_1:RemoveEndEventTimer()

	slot3 = slot2_1:GetLeftTime()

	if slot3 < 86400 then
		slot0_1.timer = Timer.New(function ()
			local slot0
			slot0 = slot2_1:GetLeftTime()

			slot0_1:UpdateText("<size=31><color=#FF3838>" .. pg.TimeMgr.GetInstance():DescCDTime(slot0) .. "</color></size>")

			if slot0 <= 0 then
				slot0_1:OnOver()
			end
		end, 1, -1)

		slot0_1.timer.func()
	else
		slot4, slot5, slot6, slot7 = pg.TimeMgr.GetInstance():parseTimeFrom(slot3)

		assert(slot4 > 0)

		if slot5 <= 0 and (slot6 > 0 or slot7 > 0) then
			slot5 = slot5 + 1
		end

		slot8 = string.format("%s" .. i18n("word_date") .. "%s" .. i18n("word_hour"), slot4, slot5)

		if slot4 < 7 then
			slot8 = "<size=31><color=#FF3838>" .. slot8 .. "</color></size>"
		end

		slot0_1:UpdateText(slot8)

		slot9 = slot6 * 60 + slot7

		if slot9 <= 0 then
			slot9 = 3600
		end

		slot0_1.timer = Timer.New(function ()
			slot0_1:Flush(slot1_1, slot2_1)
		end, math.min(slot3 - 86400, slot9) + 2, 1)
	end

	slot0_1.timer:Start()
end

slot0.UpdateText = function(slot0, slot1)
	slot0.text.text = slot1
end

slot0.RemoveEndEventTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnOver = function(slot0)
	slot0:RemoveEndEventTimer()
	pg.m02:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
		force = true
	})
end

slot0.Dispose = function(slot0)
	slot0:RemoveEndEventTimer()
end

return slot0
