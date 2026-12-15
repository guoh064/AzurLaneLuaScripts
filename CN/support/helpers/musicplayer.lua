slot0 = class("MusicPlayer")
slot0.NO_PLAY_MUSIC_NOTIFICATION = "MusicPlayer.NO_PLAY_MUSIC_NOTIFICATION"
slot0.CALLBACK_DIC = {
	startCall = function (slot0)
	end,
	progressCall = function (slot0)
	end,
	noPlayCall = function ()
	end
}

slot0.Ctor = function(slot0, slot1, slot2)
	slot0:ChangeData(slot1)

	slot0.callbackDic = slot2

	slot0:Reflush(slot1.index)
end

slot0.ChangeData = function(slot0, slot1)
	for slot5, slot6 in pairs(slot1) do
		slot0[slot5] = slot6
	end
end

slot0.Reflush = function(slot0_1, slot1)
	slot0_1.finishDic = {}

	if not slot0_1.list then
		slot0_1.list = getProxy(AppreciateProxy):getAlbumMusicList(slot0_1.albumName)
	end

	slot0_1.count = #slot0_1.list

	if slot0_1.count == 0 then
		pg.TipsMgr.GetInstance():ShowTips("this album without any song")
		existCall(slot0_1.callbackDic.noPlayCall)
		pg.m02:sendNotification(MusicPlayer.NO_PLAY_MUSIC_NOTIFICATION)

		return
	end

	if not slot1 then
		switch(slot0_1.loopType, {
			one = function ()
				slot0_1.index = 1
			end,
			list = function ()
				slot0_1.index = 1
			end,
			random = function ()
				slot0_1.index = math.random(slot0_1.count)
			end
		})
	end

	slot0_1:Play()
end

slot0.Play = function(slot0_1)
	local slot1_1
	slot1_1 = pg.music_collect_config[slot0_1.list[slot0_1.index]].music
	slot0_1.cacheMusicName = slot1_1

	onNextTick(function ()
		local slot0, slot1
		slot0 = CueData.GetCueData()
		slot0.channelName = pg.CriMgr.C_GALLERY_MUSIC
		slot0.cueSheetName = slot1_1
		slot0.cueName = ""
		slot1 = CriWareMgr.Inst

		slot1:PlaySound(slot0, CriWareMgr.CRI_FADE_TYPE.FADE_INOUT, function (slot0)
			slot0_1.playbackInfo = slot0

			slot0_1.playbackInfo:SetIgnoreAutoUnload(true)

			slot0_1.finishDic[slot0_1.index] = true

			existCall(slot0_1.callbackDic.startCall, slot0_1.playbackInfo:GetLength())

			if not slot0_1.timer then
				slot0_1.timer = Timer.New(function ()
					if not slot0_1.playbackInfo then
						return
					end

					existCall(slot0_1.callbackDic.progressCall, slot0_1.playbackInfo:GetTime())

					if slot0_1.playbackInfo.playback:GetStatus():ToInt() == 3 then
						slot0_1:Finish()
					end
				end, 0.033, -1)

				slot0_1.timer:Start()
			end
		end)
	end)
end

slot0.Stop = function(slot0)
	if not slot0.playbackInfo then
		return
	end

	slot0.playbackInfo:SetStartTime(0)
	slot0.playbackInfo:SetIgnoreAutoUnload(false)

	slot1 = CueData.GetCueData()
	slot1.channelName = pg.CriMgr.C_GALLERY_MUSIC
	slot1.cueSheetName = slot0.cacheMusicName
	slot1.cueName = ""

	CriWareMgr.Inst:StopSound(slot1, CriWareMgr.CRI_FADE_TYPE.NONE)

	slot0.playbackInfo = nil

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Finish = function(slot0_1, slot1_1)
	slot0_1:Stop()

	if table.getCount(slot0_1.finishDic) < slot0_1.count then
		switch(slot0_1.loopType, {
			one = function ()
				slot0_1.index = slot0_1.index
			end,
			list = function ()
				local slot0
				slot0 = slot1_1
				slot1_1 = slot0 or 1
				slot0_1.index = (slot0_1.index + slot1_1 - 1) % slot0_1.count + 1
			end,
			random = function ()
				local slot0
				slot0 = underscore.filter(underscore.keys(slot0_1.list), function (slot0)
					return not slot0_1.finishDic[slot0]
				end)
				slot0_1.index = slot0[math.random(#slot0)]
			end
		})
		slot0_1:Play()
	else
		slot0_1.list = nil

		slot0_1:Reflush()
	end
end

slot0.Next = function(slot0)
	slot0:Finish(1)
end

slot0.Last = function(slot0)
	slot0:Finish(-1)
end

slot0.SetProgress = function(slot0, slot1)
	if not slot0.playbackInfo then
		return
	end

	slot0.progress = slot1

	if not slot0.playbackInfo.playback:IsPaused() then
		slot0:Resume()
	end
end

slot0.Resume = function(slot0)
	if not slot0.playbackInfo then
		return
	end

	if slot0.progress then
		slot0.playbackInfo:SetStartTimeAndPlay(slot0.progress)
	else
		slot0.playbackInfo.playback:Resume(CriWare.CriAtomEx.ResumeMode.PausedPlayback)
	end

	slot0.progress = nil

	slot0.timer:Resume()
end

slot0.Pause = function(slot0)
	if not slot0.playbackInfo then
		return
	end

	slot0.playbackInfo.playback:Pause()
	slot0.timer:Pause()
end

slot0.IsPaused = function(slot0)
	if not slot0.playbackInfo then
		return
	end

	return slot0.playbackInfo.playback:IsPaused()
end

slot0.GetCurrentMusicId = function(slot0)
	return slot0.list[slot0.index]
end

slot0.Dispose = function(slot0)
	slot0:Stop()
end

return slot0
