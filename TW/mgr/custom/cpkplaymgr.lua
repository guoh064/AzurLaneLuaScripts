pg = pg or {}
pg.CpkPlayMgr = singletonClass("CpkPlayMgr")
slot0 = pg.CpkPlayMgr

slot0.Ctor = function(slot0)
	slot0._onPlaying = false
	slot0._mainTF = nil
	slot0._closeLimit = nil
	slot0._animator = nil
	slot0._timer = nil
	slot0._criUsm = nil
	slot0._criCpk = nil
	slot0._stopGameBGM = false
end

slot0.Reset = function(slot0)
	slot0._onPlaying = false
	slot0._mainTF = nil
	slot0._closeLimit = nil
	slot0._animator = nil
	slot0._criUsm = nil
	slot0._criCpk = nil
	slot0._stopGameBGM = false
	slot0._timer = nil
end

slot0.OnPlaying = function(slot0)
	return slot0._onPlaying
end

slot0.PlayCpkMovie = function(slot0_1, slot1_1, slot2_1, slot3, slot4, slot5_1, slot6, slot7_1, slot8_1)
	local slot9_1, slot10_1
	pg.DelegateInfo.New(slot0_1)

	slot0_1._onPlaying = true
	slot0_1._stopGameBGM = slot6

	pg.UIMgr.GetInstance():LoadingOn()

	slot9_1 = function()
		if slot0_1.debugTimer then
			slot0_1.debugTimer:Stop()
		end

		if not slot0_1._mainTF then
			return
		end

		if not slot8_1 and Time.realtimeSinceStartup < slot0_1._closeLimit then
			return
		end

		setActive(slot0_1._mainTF, false)
		slot0_1:DisposeCpkMovie()

		if slot2_1 then
			slot2_1()
		end

		slot0_1._ratioFitter = nil
	end

	slot10_1 = function()
		local slot0
		onButton(slot0_1, slot0_1._mainTF, function ()
			if slot5_1 then
				slot9_1()
			end
		end)

		if slot0_1._criUsm then
			slot0_1._criUsm.player:SetVolume(PlayerPrefs.GetFloat("bgm_vol", DEFAULT_BGMVOLUME))
			slot0_1._criUsm.player:SetShaderDispatchCallback(function (slot0, slot1)
				slot0_1:CheckRatioFitter()
				slot0_1:checkBgmStop(slot0)

				return nil
			end)
		end

		if slot0_1._criCpk then
			slot0_1._criCpk.player:SetVolume(PlayerPrefs.GetFloat("bgm_vol", DEFAULT_BGMVOLUME))
			slot0_1._criCpk.player:SetShaderDispatchCallback(function (slot0, slot1)
				slot0_1:CheckRatioFitter()
				slot0_1:checkBgmStop(slot0)

				return nil
			end)
		end

		if slot0_1._animator ~= nil then
			slot0_1._animator.enabled = true
			slot0 = slot0_1._mainTF:GetComponent("DftAniEvent")

			slot0:SetStartEvent(function (slot0)
				if slot0_1._criUsm then
					slot0_1._criUsm:Play()
				end
			end)
			slot0:SetEndEvent(function (slot0)
				slot9_1()
			end)
		else
			slot0_1._timer = Timer.New(slot9_1, slot7_1)

			slot0_1._timer:Start()
		end

		setActive(slot0_1._mainTF, true)

		if slot0_1._stopGameBGM then
			pg.BgmMgr.GetInstance():StopPlay()
		end

		if slot1_1 then
			slot1_1()
		end
	end

	if IsNil(slot0_1._mainTF) then
		LoadAnyAsync(slot3 .. "/" .. slot4, "", typeof(GameObject), function (slot0)
			pg.UIMgr.GetInstance():LoadingOff()

			slot0_1._closeLimit = Time.realtimeSinceStartup + 1

			if not slot0_1._onPlaying then
				Destroy(slot0)

				return
			end

			slot0_1._parentTF = slot0_1._parentTF or GameObject.Find("UICamera/Canvas")
			slot0_1._ratioFitter = slot0:GetComponent("AspectRatioFitter")
			slot0_1._ratioTimer = Timer.New(function ()
				if slot0_1._ratioFitter then
					warning("Timer", slot0_1._ratioFitter.enabled)

					slot0_1._ratioFitter.enabled = true
				end
			end, 0.05)

			slot0_1._ratioTimer:Start()

			slot0_1._ratioFitter = slot0:GetComponent("AspectRatioFitter")
			slot0_1._mainTF = slot0

			pg.UIMgr.GetInstance():OverlayPanel(slot0_1._mainTF.transform)

			slot0_1._criUsm = tf(slot0_1._mainTF):Find("usm"):GetComponent("CriManaEffectUI")
			slot0_1._criCpk = tf(slot0_1._mainTF):Find("usm"):GetComponent("CriManaCpkUI")
			slot0_1._usmImg = tf(slot0_1._mainTF):Find("usm"):GetComponent("Image")
			slot0_1._animator = slot0_1._mainTF:GetComponent("Animator")

			if slot0_1._criUsm then
				slot0_1._criUsm.renderMode = CriWare.CriManaMovieMaterialBase.RenderMode.Always
			end

			if slot0_1._usmImg and slot0_1._usmImg.color.a == 0 then
				slot0_1._usmImg.color = Color.New(1, 1, 1, 0.1)
			end

			slot10_1()
		end)
	else
		slot10_1()
	end
end

slot0.CheckRatioFitter = function(slot0)
	if slot0._ratioFitter then
		slot0._ratioFitter.enabled = true
		slot0._ratioFitter = nil
	end
end

slot0.checkBgmStop = function(slot0, slot1)
	local slot2
	if slot0._onPlaying then
		slot2 = slot1.numAudioStreams

		if slot2 and slot2 > 0 then
			pg.BgmMgr.GetInstance():StopPlay()

			slot0._stopGameBGM = true
		end
	end
end

slot0.DisposeCpkMovie = function(slot0)
	if slot0._onPlaying then
		if slot0._mainTF then
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0._mainTF.transform, slot0._tf)
			Destroy(slot0._mainTF)

			if slot0._animator ~= nil then
				slot0._animator.enabled = false
			end

			if slot0._timer ~= nil then
				slot0._timer:Stop()

				slot0._timer = nil
			end

			if slot0._criUsm then
				slot0._criUsm:Stop()
			end

			if slot0._stopGameBGM then
				pg.BgmMgr.GetInstance():ContinuePlay()
			end

			slot0._onPlaying = false

			pg.DelegateInfo.Dispose(slot0)
		end

		slot0:Reset()
	end
end
