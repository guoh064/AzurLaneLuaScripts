local slot0_0, slot1_0
pg = pg or {}
slot0_0 = pg
slot0_0.CriMgr = singletonClass("CriMgr")
slot1_0 = slot0_0.CriMgr
slot1_0.Category_CV = "Category_CV"
slot1_0.Category_BGM = "Category_BGM"
slot1_0.Category_SE = "Category_SE"
slot1_0.Category_Mute_Other_CV = "Mute_Other_CV"
slot1_0.C_BGM = "C_BGM"
slot1_0.C_VOICE = "cv"
slot1_0.C_SE = "C_SE"
slot1_0.C_BATTLE_SE = "C_BATTLE_SE"
slot1_0.C_GALLERY_MUSIC = "C_GALLERY_MUSIC"
slot1_0.C_BATTLE_CV_EXTRA = "C_BATTLE_CV_EXTRA"
slot1_0.C_TIMELINE = "C_TIMELINE"
slot1_0.C_SE_LOOP = "C_SE_LOOP"
slot1_0.NEXT_VER = 40

slot1_0.Init = function(slot0_1, slot1)
	print("initializing cri manager...")
	seriesAsync({
		function (slot0)
			slot0_1:InitCri(slot0)
		end,
		function (slot0_2)
			local slot1
			slot1 = CueData.GetCueData()
			slot1.cueSheetName = "se-ui"
			slot1.channelName = slot1_0.C_SE

			slot0_1.criInst:LoadCueSheet(slot1, function (slot0)
				slot0_2()
			end, true)
		end,
		function (slot0_2)
			local slot1
			slot1 = CueData.GetCueData()
			slot1.cueSheetName = "se-battle"
			slot1.channelName = slot1_0.C_BATTLE_SE

			slot0_1.criInst:LoadCueSheet(slot1, function (slot0)
				slot0_2()
			end, true)
		end,
		function (slot0)
			slot0_1:InitBgmCfg(slot0)
		end
	}, slot1)
end

slot1_0.InitCri = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = GameObject.Find("CRIWARE")

	GetOrAddComponent(slot2, typeof(CriWareMgr))

	slot0_1.criInitializer = slot2:GetComponent(typeof(CriWare.CriWareInitializer))

	if not CriWare.CriWareInitializer.IsInitialized() then
		slot0_1.criInitializer.fileSystemConfig.numberOfLoaders = 128
		slot0_1.criInitializer.manaConfig.numberOfDecoders = 128
		slot0_1.criInitializer.atomConfig.useRandomSeedWithTime = true
		slot0_1.criInitializer.DecrypterConfig.key = "621561580448882"

		slot0_1.criInitializer:Initialize()
	end

	slot3_1 = CriWareMgr.Inst

	slot3_1:Init(function ()
		local slot0
		if slot0_1.criInst == slot3_1 and not IsNil(slot0_1.bgmWaveAnalyzer) then
			slot1_1()

			return
		end

		slot0_1.criInst = slot3_1

		slot0_1:ResetAllVolume()

		slot0 = slot0_1.criInst:GetChannelData(slot1_0.C_VOICE)

		slot0_1.criInst:CreateChannel(slot1_0.C_GALLERY_MUSIC, CriWareMgr.CRI_CHANNEL_TYPE.SINGLE)

		slot0_1.criInst:GetChannelData(slot1_0.C_BGM).channelPlayer.loop = true

		slot0_1.criInst:CreateChannel(slot1_0.C_BATTLE_CV_EXTRA, CriWareMgr.CRI_CHANNEL_TYPE.SINGLE)

		slot0_1.criInst:GetChannelData(slot1_0.C_BATTLE_CV_EXTRA).channelPlayer.volume = 0.6

		slot0_1.criInst:CreateChannel(slot1_0.C_SE_LOOP, CriWareMgr.CRI_CHANNEL_TYPE.MULTI_NOT_REPEAT)

		slot0_1.criInst:GetChannelData(slot1_0.C_SE_LOOP).channelPlayer.loop = true
		slot0_1.bgmWaveAnalyzer = GetOrAddComponent(GameObject.Find("CRIWARE/C_BGM"), typeof(CriAtomWaveAnalyzer))

		slot0_1.bgmWaveAnalyzer:Init()
		slot1_1()
	end)
end

slot1_0.PlayBGM = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = "bgm-" .. slot1_1

	if slot0.bgmName == slot3 then
		return
	end

	slot0.bgmName = slot3

	slot0.criInst:PlayBGM(slot3, CriWareMgr.CRI_FADE_TYPE.FADE_INOUT, function (slot0)
		if slot0 == nil then
			warning("Missing BGM :" .. (slot1_1 or "NIL"))
		end
	end)
end

slot1_0.StopBGM = function(slot0)
	slot0.criInst:StopBGM(CriWareMgr.CRI_FADE_TYPE.FADE_INOUT)

	slot0.bgmName = nil
end

slot1_0.StopPlaybackInfoForce = function(slot0, slot1)
	slot1.playback:Stop(true)
end

slot1_0.playCueSheetVoice = function(slot0, slot1, slot2, slot3, slot4_1)
	assert(slot1, "cueSheetName can not be nil.")
	assert(slot2, "cueName can not be nil.")

	if slot3 then
		slot0.criInst:PlaySE(slot2, slot1, function (slot0)
			if slot4_1 ~= nil then
				slot4_1(slot0)
			end
		end)
	else
		slot0.criInst:PlayVoice(slot2, CriWareMgr.CRI_FADE_TYPE.NONE, slot1, function (slot0)
			if slot4_1 ~= nil then
				slot4_1(slot0)
			end
		end)
	end
end

slot1_0.PlayPaintingBgm = function(slot0_1, slot1, slot2_1, slot3, slot4_1, slot5_1)
	if not slot0_1._paintingBgmSheets then
		slot0_1._paintingBgmSheets = {}
	end

	if not slot0_1._paintingBgmSheetInfo then
		slot0_1._paintingBgmSheetInfo = {}
	end

	if not slot0_1._paintingBgmSheetVolume then
		slot0_1._paintingBgmSheetVolume = {}
	end

	if not table.contains(slot0_1._paintingBgmSheets, slot1) then
		table.insert(slot0_1._paintingBgmSheets, slot1)
	end

	if slot3 and slot0_1._paintingBgmSheetInfo[slot2_1] then
		return
	end

	slot0_1._paintingBgmVolumeRate = slot5_1 or 1

	if slot0_1._paintingBgmSheetInfo[slot2_1] and slot0_1._paintingBgmSheetInfo[slot2_1].channelPlayer then
		slot0_1._paintingBgmSheetInfo[slot2_1].channelPlayer.volume = slot4_1 * slot5_1

		print("设置 painting bgm = " .. slot2_1 .. " 音量 = " .. slot4_1 .. " 当前音量 = " .. slot0_1._paintingBgmSheetInfo[slot2_1].channelPlayer.volume)
	else
		slot0_0.CriMgr.GetInstance():PlaySE_Loop(slot1, slot2_1, function (slot0)
			if slot0 then
				slot0.channelPlayer.volume = slot4_1 * slot5_1

				print("播放 painting bgm = " .. slot2_1 .. " volume = " .. slot0.channelPlayer.volume)

				slot0_1._paintingBgmSheetInfo[slot2_1] = slot0
				slot0_1._paintingBgmSheetVolume[slot2_1] = slot4_1
			end
		end)
	end
end

slot1_0.ChangePaintingBgmVolume = function(slot0, slot1)
	if slot0._paintingBgmVolumeRate and slot0._paintingBgmVolumeRate == slot1 then
		return
	end

	slot0._paintingBgmVolumeRate = slot1 or 1

	if slot0._paintingBgmSheetInfo then
		for slot5, slot6 in pairs(slot0._paintingBgmSheetInfo) do
			if slot6 and slot6.channelPlayer then
				slot6.channelPlayer.volume = slot0._paintingBgmSheetVolume[slot5] * slot1

				print("设置 painting bgm = " .. slot5 .. " 音量 = " .. slot1 .. " 当前音量 = " .. slot6.channelPlayer.volume)
			end
		end
	end
end

slot1_0.StopPaintingBgm = function(slot0, slot1)
	if slot0._paintingBgmSheetInfo and slot0._paintingBgmSheetInfo[slot1] then
		slot0.criInst:StopSound(slot0._paintingBgmSheetInfo[slot1], CriWareMgr.CRI_FADE_TYPE.FADE_INOUT)

		slot0._paintingBgmSheetInfo[slot1] = nil
	end
end

slot1_0.DisposePaintingBgm = function(slot0)
	slot0._paintingBgmSheetInfo = {}
	slot0._paintingBgmSheetVolume = {}

	if slot0._paintingBgmSheets then
		for slot4, slot5 in ipairs(slot0._paintingBgmSheets) do
			slot0_0.CriMgr.GetInstance():UnloadCueSheet(slot5)
		end

		slot0._paintingBgmSheets = nil
	end
end

slot1_0.LoadCV = function(slot0, slot1, slot2)
	slot0:LoadCueSheet(slot1_0.GetCVBankName(slot1), slot2)
end

slot1_0.LoadBattleCV = function(slot0, slot1, slot2)
	slot0:LoadCueSheet(slot1_0.GetBattleCVBankName(slot1), slot2)
end

slot1_0.UnloadCVBank = function(slot0)
	slot1_0.GetInstance():UnloadCueSheet(slot0)
end

slot1_0.GetCVBankName = function(slot0)
	return "cv-" .. slot0
end

slot1_0.GetBattleCVBankName = function(slot0)
	return "cv-" .. slot0 .. "-battle"
end

slot1_0.CheckFModeEvent = function(slot0, slot1, slot2, slot3)
	local slot6, slot4_1, slot5_1
	if not slot1 then
		return
	end

	slot4_1, slot5_1 = nil

	string.gsub(slot1, "event:/cv/(.+)/(.+)", function (slot0, slot1)
		slot4_1 = "cv-" .. slot0 .. (tobool(ShipWordHelper.CVBattleKey[string.gsub(slot1, "_%w+", "")]) and "-battle" or "") .. (tobool(ShipWordHelper.CVGiftKey[slot1]) and "-gift" or "")
		slot5_1 = slot1
	end)
	string.gsub(slot1, "event:/tb/(.+)/(.+)", function (slot0, slot1)
		slot4_1 = "tb-" .. slot0
		slot5_1 = slot1
	end)
	string.gsub(slot1, "event:/educate/(.+)/(.+)", function (slot0, slot1)
		slot4_1 = "educate-" .. slot0
		slot5_1 = slot1
	end)
	string.gsub(slot1, "event:/dorm/(.+)/(.+)", function (slot0, slot1)
		slot4_1 = slot0
		slot5_1 = slot1
	end)

	if string.find(slot1, "event:/educate%-cv/") then
		slot6 = string.split(slot1, "/")
		slot5_1 = slot6[#slot6]
		slot4_1 = slot6[#slot6 - 1]
	end

	if slot4_1 and slot5_1 then
		slot2(slot4_1, slot5_1)
	else
		slot5_1 = slot1
		slot5_1 = string.gsub(slot5_1, "event:/(battle)/(.+)", "%1-%2")
		slot5_1 = string.gsub(slot5_1, "event:/(ui)/(.+)", "%1-%2")

		slot3(slot5_1)
	end

	return slot4_1
end

slot1_0.CheckHasCue = function(slot0, slot1, slot2)
	local slot3
	slot3 = CriWare.CriAtom.GetCueSheet(slot1)

	return slot3 ~= nil and slot3.acb:Exists(slot2)
end

slot1_0.PlaySoundEffect_V3 = function(slot0_1, slot1, slot2_1)
	slot0_1:CheckFModeEvent(slot1, function (slot0, slot1)
		slot0_1:PlayCV_V3(slot0, slot1, slot2_1)
	end, function (slot0)
		slot0_1:PlaySE_V3(slot0, slot2_1)
	end)
end

slot1_0.PlayMultipleSound_V3 = function(slot0_1, slot1, slot2_1)
	slot0_1:CheckFModeEvent(slot1, function (slot0, slot1)
		slot0_1:CreateCvMultipleHandler(slot0, slot1, slot2_1)
	end, function (slot0)
		slot0_1:PlaySE_V3(slot0, slot2_1)
	end)
end

slot1_0.StopSoundEffect_V3 = function(slot0_1, slot1)
	slot0_1:CheckFModeEvent(slot1, function (slot0, slot1)
		slot0_1:StopCV_V3()
	end, function (slot0)
		slot0_1:StopSE_V3()
	end)
end

slot1_0.UnloadSoundEffect_V3 = function(slot0_1, slot1)
	slot0_1:CheckFModeEvent(slot1, function (slot0, slot1)
		slot0_1:UnloadCueSheet(slot0)
	end, function (slot0)
		slot0_1:StopSE_V3()
	end)
end

slot1_0.PlayCV_V3 = function(slot0, slot1, slot2, slot3_1)
	assert(slot1, "cueSheetName can not be nil.")
	assert(slot2, "cueName can not be nil.")
	slot0.criInst:PlayVoice(slot2, CriWareMgr.CRI_FADE_TYPE.NONE, slot1, function (slot0)
		if slot3_1 ~= nil then
			slot3_1(slot0)
		end
	end)
end

slot1_0.CreateCvMultipleHandler = function(slot0, slot1, slot2, slot3)
	if not slot0.luHandle then
		slot0.luHandle = LateUpdateBeat:CreateListener(slot0.LateCvHandler, slot0)

		LateUpdateBeat:AddListener(slot0.luHandle)
	end

	slot0.cvCacheDataList = slot0.cvCacheDataList or {}
	slot4 = true

	for slot8, slot9 in ipairs(slot0.cvCacheDataList) do
		if slot9[1] == slot1 and slot9[2] == slot2 then
			slot4 = false

			break
		end
	end

	if slot4 then
		slot0.cvCacheDataList[#slot0.cvCacheDataList + 1] = {
			slot1,
			slot2,
			slot3
		}
	end
end

slot1_0.LateCvHandler = function(slot0_1)
	local slot6, slot7
	for slot4, slot5 in ipairs(slot0_1.cvCacheDataList) do
		local slot8_1
		slot6 = slot5[1]
		slot7 = slot5[2]
		slot8_1 = slot5[3]

		if slot4 == 1 then
			slot0_1.criInst:PlayVoice(slot7, CriWareMgr.CRI_FADE_TYPE.NONE, slot6, function (slot0)
				if slot8_1 ~= nil then
					slot8_1(slot0)
				end
			end)
		else
			local slot9_1
			slot9_1 = CueData.GetCueData()
			slot9_1.cueSheetName = slot6
			slot9_1.channelName = slot1_0.C_BATTLE_CV_EXTRA
			slot9_1.cueName = slot7

			onDelayTick(function ()
				slot0_1.criInst:PlaySound(slot9_1, CriWareMgr.CRI_FADE_TYPE.FADE_CROSS, function (slot0)
					if slot8_1 ~= nil then
						slot8_1(slot0)
					end
				end)
			end, slot4 * 0.4)
		end
	end

	slot0_1.cvCacheDataList = nil

	if slot0_1.luHandle then
		LateUpdateBeat:RemoveListener(slot0_1.luHandle)

		slot0_1.luHandle = nil
	end
end

slot1_0.StopCV_V3 = function(slot0)
	slot0.criInst:GetChannelData(slot1_0.C_VOICE).channelPlayer:Stop()
end

slot1_0.PlaySE_V3 = function(slot0, slot1, slot2_1)
	assert(slot1, "cueName can not be nil.")
	slot0.criInst:PlayAnySE(slot1, nil, function (slot0)
		if slot2_1 ~= nil then
			slot2_1(slot0)
		end
	end)
end

slot1_0.StopSE_V3 = function(slot0)
	slot0.criInst:GetChannelData(slot1_0.C_SE).channelPlayer:Stop()
	slot0.criInst:GetChannelData(slot1_0.C_BATTLE_SE).channelPlayer:Stop()
end

slot1_0.StopSEBattle_V3 = function(slot0)
	slot0.criInst:GetChannelData(slot1_0.C_BATTLE_SE).channelPlayer:Stop()
end

slot1_0.PlaySE_Loop = function(slot0, slot1, slot2, slot3_1)
	slot0.criInst:PlaySound(CueData.GetCueDataAndInit(slot1_0.C_SE_LOOP, slot1, slot2), CriWareMgr.CRI_FADE_TYPE.FADE_INOUT, function (slot0)
		if slot3_1 ~= nil then
			slot3_1(slot0)
		end
	end)
end

slot1_0.StopSE_Loop = function(slot0, slot1, slot2)
	slot0.criInst:StopSound(CueData.GetCueDataAndInit(slot1_0.C_SE_LOOP, slot1, slot2), CriWareMgr.CRI_FADE_TYPE.FADE_INOUT)
end

slot1_0.LoadCueSheet = function(slot0, slot1, slot2_1, slot3)
	local slot4
	slot4 = CueData.GetCueData()
	slot4.cueSheetName = slot1
	slot4.channelName = slot3 or slot1_0.C_VOICE

	slot0.criInst:LoadCueSheet(slot4, function (slot0)
		existCall(slot2_1, slot0)
	end, true)
end

slot1_0.UnloadCueSheet = function(slot0, slot1)
	slot0.criInst:UnloadCueSheet(slot1)
end

slot1_0.getCVVolume = function(slot0)
	return PlayerPrefs.GetFloat("cv_vol", DEFAULT_CVVOLUME)
end

slot1_0.setCVVolume = function(slot0, slot1)
	PlayerPrefs.SetFloat("cv_vol", slot1)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_CV, slot1)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_Mute_Other_CV, slot1)
end

slot1_0.getBGMVolume = function(slot0)
	return PlayerPrefs.GetFloat("bgm_vol", DEFAULT_BGMVOLUME)
end

slot1_0.setBGMVolume = function(slot0, slot1)
	PlayerPrefs.SetFloat("bgm_vol", slot1)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_BGM, slot1)
end

slot1_0.changeBGMVolume = function(slot0, slot1)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_BGM, slot1)
end

slot1_0.getSEVolume = function(slot0)
	return PlayerPrefs.GetFloat("se_vol", DEFAULT_SEVOLUME)
end

slot1_0.setSEVolume = function(slot0, slot1)
	PlayerPrefs.SetFloat("se_vol", slot1)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_SE, slot1)
end

slot1_0.MuteAllVolume = function(slot0)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_CV, 0)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_Mute_Other_CV, 0)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_BGM, 0)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_SE, 0)
end

slot1_0.ResetAllVolume = function(slot0)
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_CV, slot0:getCVVolume())
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_Mute_Other_CV, slot0:getCVVolume())
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_BGM, slot0:getBGMVolume())
	CriWare.CriAtom.SetCategoryVolume(slot1_0.Category_SE, slot0:getSEVolume())
end

slot1_0.InitBgmCfg = function(slot0_1, slot1_1)
	local slot4
	slot0_1.isDefaultBGM = false

	if OPEN_SPECIAL_IP_BGM and PLATFORM_CODE == PLATFORM_US then
		local slot2_1, slot5_1, slot6_1
		if Application.isEditor then
			if slot1_1 then
				slot1_1()
			end

			return
		end

		slot2_1 = {
			"Malaysia",
			"Indonesia"
		}
		slot4 = ""

		slot5_1 = function(slot0)
			local slot5
			slot2 = "\","
			slot3, slot4 = string.find(slot0, "\"country\":\"")

			if slot4 then
				slot0 = string.sub(slot0, slot4 + 1)
			end

			slot5 = string.find(slot0, slot2)

			if slot5 then
				slot0 = string.sub(slot0, 1, slot5 - 1)
			end

			return slot0
		end

		slot6_1 = function(slot0)
			local slot1
			slot1 = false

			for slot5, slot6 in ipairs(slot2_1) do
				if slot6 == slot0 then
					slot1 = true
				end
			end

			return slot1
		end

		VersionMgr.Inst:WebRequest("https://pro.ip-api.com/json/?key=TShzQlq7O9KuthI", function (slot0, slot1)
			local slot2
			slot2 = slot5_1(slot1)

			originalPrint("content: " .. slot1)
			originalPrint("country is: " .. slot2)

			slot0_1.isDefaultBGM = slot6_1(slot2)

			originalPrint("IP limit: " .. tostring(slot0_1.isDefaultBGM))

			if slot1_1 then
				slot1_1()
			end
		end)

		return
	end

	if slot1_1 then
		slot1_1()
	end
end

slot1_0.IsDefaultBGM = function(slot0)
	return slot0.isDefaultBGM
end

slot1_0.getAtomSource = function(slot0, slot1)
	return GetComponent(GameObject.Find("CRIWARE/" .. slot1), "CriAtomSource")
end

slot1_0.GetCueInfo = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	slot0_1:LoadCueSheet(slot1_1, function (slot0)
		if not slot0 then
			warning("加载CueSheet失败")

			return
		end

		slot3_1(slot0_1.criInst:GetCueInfo(slot1_1, slot2_1))

		if not slot4_1 then
			slot0_1:UnloadCueSheet(slot1_1)
		end
	end)
end

slot1_0.SetBgmWaveAnalyzerOnCapture = function(slot0, slot1, slot2)
	slot0.bgmWaveAnalyzer.OnCaptureL = slot1
	slot0.bgmWaveAnalyzer.OnCaptureR = slot2
end
