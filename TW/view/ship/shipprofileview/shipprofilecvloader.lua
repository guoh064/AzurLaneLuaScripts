slot0 = class("ShipProfileCVLoader")
slot1 = pg.ship_skin_words

slot0.Ctor = function(slot0)
	slot0.loadedCVBankName = nil
	slot0.loadedCVBattleBankName = nil
	slot0.playbackInfo = nil
	slot0.timers = {}
end

slot0.Load = function(slot0, slot1)
	slot0:ClearSound()

	if ShipWordHelper.ExistVoiceKey(slot1) then
		slot0:SetUp(ShipWordHelper.RawGetCVKey(slot1))
	end
end

slot0.SetUp = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			pg.CriMgr.GetInstance():LoadCV(slot1_1, slot0)
		end,
		function (slot0)
			pg.CriMgr.GetInstance():LoadBattleCV(slot1_1, slot0)
		end
	}, function ()
		local slot0, slot1
		slot0 = pg.CriMgr.GetCVBankName(slot1_1)
		slot1 = pg.CriMgr.GetBattleCVBankName(slot1_1)

		if slot0_1.exited then
			pg.CriMgr.UnloadCVBank(slot0)
			pg.CriMgr.UnloadCVBank(slot1)
		else
			slot0_1.loadedCVBankName = slot0
			slot0_1.loadedCVBattleBankName = slot1
		end
	end)
end

slot0.PlaySound = function(slot0_1, slot1, slot2_1)
	local slot3
	if not slot0_1.playbackInfo or slot1 ~= slot0_1.prevCvPath or slot0_1.playbackInfo.channelPlayer == nil then
		slot0_1:StopSound()

		slot3 = pg.CriMgr.GetInstance()

		slot3:PlaySoundEffect_V3(slot1, function (slot0)
			if slot0 then
				slot0_1.playbackInfo = slot0

				slot0_1.playbackInfo:SetIgnoreAutoUnload(true)

				if slot2_1 then
					slot2_1(slot0_1.playbackInfo.cueInfo)
				end
			elseif slot2_1 then
				slot2_1()
			end
		end)

		slot0_1.prevCvPath = slot1

		if slot0_1.playbackInfo == nil then
			return nil
		end

		return slot0_1.playbackInfo.cueInfo
	elseif slot0_1.playbackInfo then
		slot0_1.playbackInfo:PlaybackStop()
		slot0_1.playbackInfo:SetStartTimeAndPlay()

		if slot2_1 then
			slot2_1(slot0_1.playbackInfo.cueInfo)
		end

		return slot0_1.playbackInfo.cueInfo
	elseif slot2_1 then
		slot2_1()
	end

	return nil
end

slot0.DelayPlaySound = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot0_1:RemoveTimer(slot1_1)

	if slot2 > 0 then
		slot0_1.timers[slot1_1] = Timer.New(function ()
			local slot0
			slot0 = slot0_1:PlaySound(slot1_1, function (slot0)
				if slot3_1 then
					slot3_1(slot0)
				end
			end)
		end, slot2, 1)

		slot0_1.timers[slot1_1]:Start()
	else
		slot4 = slot0_1:PlaySound(slot1_1, function (slot0)
			if slot3_1 then
				slot3_1(slot0)
			end
		end)
	end
end

slot0.RawPlaySound = function(slot0, slot1_1, slot2)
	slot0:RemoveTimer(slot1_1)

	if slot2 > 0 then
		slot0.timers[slot1_1] = Timer.New(function ()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_1)
		end, slot2, 1)

		slot0.timers[slot1_1]:Start()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_1)
	end
end

slot0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0.StopSound = function(slot0)
	if slot0.playbackInfo then
		pg.CriMgr.GetInstance():StopPlaybackInfoForce(slot0.playbackInfo)
		slot0.playbackInfo:SetIgnoreAutoUnload(false)
	end
end

slot0.Unload = function(slot0)
	if slot0.loadedCVBankName then
		pg.CriMgr.UnloadCVBank(slot0.loadedCVBankName)

		slot0.loadedCVBankName = nil
	end

	if slot0.loadedCVBattleBankName then
		pg.CriMgr.UnloadCVBank(slot0.loadedCVBattleBankName)

		slot0.loadedCVBattleBankName = nil
	end
end

slot0.ClearSound = function(slot0)
	slot0:StopSound()
	slot0:Unload()

	if slot0.playbackInfo then
		slot0.playbackInfo:Dispose()

		slot0.playbackInfo = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:ClearSound()

	slot0.exited = true

	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = nil
end

return slot0
