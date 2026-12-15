local slot0, slot1_0, slot2_0
slot0 = class("BoatAdGamePopUI")
slot1_0, slot2_0 = nil

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._tf = slot1
	slot0._event = slot2
	slot1_0 = BoatAdGameVo

	slot0:initCountUI()
	slot0:initLeavelUI()
	slot0:initPauseUI()
	slot0:initSettlementUI()
	slot0:initAdWindow()
end

slot0.initCountUI = function(slot0_1)
	local slot1
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))
	slot1 = slot0_1.countDft

	slot1:SetTriggerEvent(function ()
	end)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		slot0_1._event:emit(SimpleMGEvent.COUNT_DOWN)
	end)
end

slot0.initLeavelUI = function(slot0_1)
	local slot1
	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")
	slot1 = GetComponent(findTF(slot0_1.leaveUI, "ad/desc"), typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.leaveUI, false)
	onButton(slot0_1._event, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1._event:emit(SimpleMGEvent.LEVEL_GAME, true)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
		slot0_1._event:emit(SimpleMGEvent.LEVEL_GAME, false)
	end, SFX_CANCEL)
end

slot0.initPauseUI = function(slot0_1)
	local slot1
	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")
	slot1 = GetComponent(findTF(slot0_1.pauseUI, "ad/desc"), typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.pauseUI, false)
	onButton(slot0_1._event, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1._event:emit(SimpleMGEvent.PAUSE_GAME, false)
	end, SFX_CANCEL)
end

slot0.initSettlementUI = function(slot0_1)
	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	setActive(slot0_1.settlementUI, false)
	onButton(slot0_1._event, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		slot0_1:clearUI()
		slot0_1._event:emit(SimpleMGEvent.BACK_MENU)
	end, SFX_CANCEL)
end

slot0.initAdWindow = function(slot0_1)
	slot0_1.adUI = findTF(slot0_1._tf, "pop/AdUI")

	setActive(slot0_1.adUI, false)

	slot0_1.mvContent = findTF(slot0_1.adUI, "ad/movie/view/content")
	slot0_1.btnPlay = findTF(slot0_1.adUI, "ad/movie/btnPlay")
	slot0_1.btnStop = findTF(slot0_1.adUI, "ad/movie/btnStop")
	slot0_1.btnRepeat = findTF(slot0_1.adUI, "ad/movie/btnRepeat")

	setActive(slot0_1.btnRepeat, false)
	onButton(slot0_1._event, findTF(slot0_1.adUI, "ad/bottom"), function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 3 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.isLoading then
			return
		end

		setActive(slot0_1.adUI, false)
		slot0_1:clearMovie()
		slot0_1._event:emit(BoatAdGameEvent.CLOSE_AD_UI)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.adUI, "ad/bgClose"), function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 3 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.isLoading then
			return
		end

		setActive(slot0_1.adUI, false)
		slot0_1:clearMovie()
		slot0_1._event:emit(BoatAdGameEvent.CLOSE_AD_UI)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.btnRepeat, function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 3 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.mvManaCpkUI and slot0_1.mvCompleteFlag then
			slot0_1:loadMv()
		end
	end)
end

slot0.clearMovie = function(slot0)
	if slot0.mvGo then
		slot0.mvManaCpkUI:SetPlayEndHandler(nil)
		slot0.mvManaCpkUI:StopCpk()
		destroy(slot0.mvGo)

		slot0.mvManaCpkUI = nil
		slot0.mvGo = nil
		slot0.mvName = nil
	end
end

slot0.loadMv = function(slot0_1)
	local slot2, slot1_1
	slot0_1:clearMovie()

	if slot0_1.isLoading then
		return
	end

	slot1_1 = "BoatAdMvUI"
	slot0_1.isLoading = true
	slot0_1.mvCompleteFlag = false

	setActive(slot0_1.btnPlay, false)
	setActive(slot0_1.btnStop, false)
	setActive(slot0_1.btnRepeat, false)

	slot2 = PoolMgr.GetInstance()

	slot2:GetUI(slot1_1, true, function (slot0)
		slot0_1.mvGo = slot0
		slot0_1.mvName = slot1_1
		slot0_1.mvManaCpkUI = GetComponent(findTF(slot0_1.mvGo, "video/cpk"), typeof(CriManaCpkUI))

		slot0_1.mvManaCpkUI:SetPlayEndHandler(System.Action(function ()
			slot0_1:mvComplete()
		end))
		slot0_1.mvManaCpkUI:PlayCpk()
		slot0_1.mvManaCpkUI.player:SetVolume(PlayerPrefs.GetFloat("bgm_vol", DEFAULT_BGMVOLUME) or 1)

		if slot0_1.isLoading == false then
			slot0_1:clearMovie()
		else
			slot0_1.isLoading = false

			setParent(slot0_1.mvGo, slot0_1.mvContent)
			setActive(slot0_1.mvGo, true)
		end
	end)
end

slot0.mvComplete = function(slot0)
	slot0.mvCompleteFlag = true

	slot0:onPlayerEnd()
end

slot0.onPlayerEnd = function(slot0)
	setActive(slot0.btnPlay, false)
	setActive(slot0.btnStop, false)
	setActive(slot0.btnRepeat, true)
end

slot0.onPlayerStop = function(slot0)
	setActive(slot0.btnPlay, true)
	setActive(slot0.btnStop, false)
	setActive(slot0.btnRepeat, false)
end

slot0.onPlayerStart = function(slot0)
	setActive(slot0.btnPlay, false)
	setActive(slot0.btnStop, true)
	setActive(slot0.btnRepeat, false)
end

slot0.oepnAd = function(slot0)
	setActive(slot0.adUI, true)

	slot2_0 = Time.realtimeSinceStartup

	slot0:loadMv()
end

slot0.updateSettlementUI = function(slot0)
	local slot2, slot3, slot4, slot5
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot1_0.scoreNum
	slot3 = nil

	if slot1_0.GetMiniGameData():getConfig("game_room") > 0 then
		slot3 = getProxy(GameRoomProxy):getRoomScore(slot1_0.GetMiniGameData():getConfig("game_room"))
	else
		slot4 = slot1_0.GetMiniGameData():GetRuntimeData("elements")
		slot3 = slot4 and #slot4 > 0 and slot4[1] or 0
	end

	setActive(findTF(slot0.settlementUI, "ad/new"), slot3 < slot2)

	if slot3 < slot2 then
		slot3 = slot2

		slot0._event:emit(SimpleMGEvent.STORE_SERVER, slot3)
	end

	slot5 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot3)
	setText(slot5, slot2)
	slot0._event:emit(SimpleMGEvent.SUBMIT_GAME_SUCCESS, slot2)
end

slot0.backPressed = function(slot0)
	if isActive(slot0.pauseUI) then
		slot0:resumeGame()
		slot0._event:emit(SimpleMGEvent.PAUSE_GAME, false)
	elseif isActive(slot0.leaveUI) then
		slot0:resumeGame()
		slot0._event:emit(SimpleMGEvent.LEVEL_GAME, false)
	elseif not isActive(slot0.pauseUI) and not isActive(slot0.pauseUI) then
		slot0:popPauseUI()
		slot0._event:emit(SimpleMGEvent.PAUSE_GAME, true)
	else
		slot0:resumeGame()
	end
end

slot0.resumeGame = function(slot0)
	setActive(slot0.leaveUI, false)
	setActive(slot0.pauseUI, false)
end

slot0.popLeaveUI = function(slot0)
	if isActive(slot0.pauseUI) then
		setActive(slot0.pauseUI, false)
	end

	setActive(slot0.leaveUI, true)
end

slot0.popPauseUI = function(slot0)
	if isActive(slot0.leaveUI) then
		setActive(slot0.leaveUI, false)
	end

	setActive(slot0.pauseUI, true)
end

slot0.updateGameUI = function(slot0, slot1)
	setText(slot0.scoreTf, slot1.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot1.gameTime))
end

slot0.readyStart = function(slot0)
	slot0:popCountUI(true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_COUNT_DOWN)
end

slot0.popCountUI = function(slot0, slot1)
	setActive(slot0.countUI, slot1)
end

slot0.popSettlementUI = function(slot0, slot1)
	setActive(slot0.settlementUI, slot1)
end

slot0.clearUI = function(slot0)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
end

return slot0
