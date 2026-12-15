local slot7, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("GameRoomMusicView", import("..BaseMiniGameView"))
slot1_0 = true
slot2_0 = 0.95
slot3_0 = 0
slot4_0 = 1
slot5_0 = 3
slot6_0 = 5
slot7 = 2

slot0_0.getUIName = function(slot0)
	return "GameRoomMusicUI"
end

slot0_0.MyGetRuntimeData = function(slot0)
	local slot9
	slot0.achieve_times = checkExist(slot0:GetMGData():GetRuntimeData("elements"), {
		1
	}) or 0
	slot0.isFirstgame = PlayerPrefs.GetInt("musicgame_first_" .. getProxy(PlayerProxy):getData().id)
	slot0.bestScorelist = {}

	for slot5 = 1, slot0.music_amount * 2 do
		slot9 = slot0:GetMGData():GetRuntimeData("elements")
		slot0.bestScorelist[slot5] = checkExist(slot9, {
			slot5 + 2
		}) or 0
	end

	slot0:updatSelectview()
end

slot0_0.MyStoreDataToServer = function(slot0)
	local slot1, slot2
	slot1 = getProxy(PlayerProxy)
	slot2 = {
		slot0.achieve_times,
		1
	}

	PlayerPrefs.SetInt("musicgame_first_" .. slot1:getData().id, 1)

	for slot6 = 1, slot0.music_amount * 2 do
		table.insert(slot2, slot6 + 2, slot0.bestScorelist[slot6])
	end

	slot0:StoreDataToServer(slot2)
end

slot0_0.init = function(slot0)
	local slot1_1
	slot0.useGetKey_flag = true
	slot0.game_playingflag = false
	slot0.countingfive_flag = false
	slot0.downingleft_flag = false
	slot0.downingright_flag = false
	slot0.downingright_lastflag = false
	slot0.downingleft_lastflag = false
	slot0.nowS_flag = false
	slot0.firstview_timerRunflag = false
	slot0.ahead_timeflag = false
	slot0.ahead_timerPauseFlag = false
	slot0.changeLocalposTimerflag = false
	slot0.piecelist_rf = {
		[0] = 0
	}
	slot0.piecelist_lf = {
		[0] = 0
	}
	slot0.piece_nowl = {}
	slot0.piece_nowr = {}
	slot0.piece_nowl_downflag = false
	slot0.piece_nowr_downflag = false
	slot0.piece_nowl_aloneflag = false
	slot0.piece_nowr_aloneflag = false
	slot0.SDmodel = {}
	slot0.SDmodel_idolflag = false
	slot0.musicgame_nowtime = 0
	slot0.musicgame_lasttime = 0
	slot0.time_interval = 0.01666
	slot0.music_amount = #pg.beat_game_music.all
	slot0.music_amount_middle = math.ceil(#pg.beat_game_music.all / 2)
	slot0.musicDatas = {}

	for slot4 = 1, #pg.beat_game_music.all do
		table.insert(slot0.musicDatas, pg.beat_game_music[pg.beat_game_music.all[slot4]])
	end

	table.sort(slot0.musicDatas, function (slot0, slot1)
		if slot0.sort and slot1.sort then
			return slot0.sort < slot1.sort
		end

		return slot0.id < slot1.id
	end)

	slot0.game_speed = PlayerPrefs.GetInt("musicgame_idol_speed") > 0 and PlayerPrefs.GetInt("musicgame_idol_speed") or 1
	slot0.game_dgree = 1
	slot0.countContent = slot0._tf:Find("countContent")
	slot0.countTf = nil
	slot0.top = slot0._tf:Find("top")
	slot0.btn_pause = slot0.top:Find("pause")
	slot0.score = slot0.top:Find("score")
	slot0.game_content = slot0._tf:Find("GameContent")
	slot0.noteTpl = slot0.game_content:Find("noteTpl")
	slot0.pauseview = slot0._tf:Find("Pauseview")
	slot0.selectview = slot0._tf:Find("Selectview")
	slot1_1 = findTF(slot0.selectview, "bg")

	LoadSpriteAtlasAsync("ui/minigameui/musicgameother_atlas", "selectbg", function (slot0)
		GetComponent(slot1_1, typeof(Image)).sprite = slot0

		setActive(slot1_1, true)
	end)

	slot0.firstview = slot0._tf:Find("firstview")
	slot0.scoreview = slot0._tf:Find("ScoreView")

	setActive(slot0.scoreview, false)

	slot0.scoreview_flag = false
	slot0.bg = findTF(slot0._tf, "bg")

	pg.BgmMgr.GetInstance():StopPlay()
	slot0:updateMusic(slot4_0)
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = 0

	LeanTween.delayedCall(go(slot0_1.selectview), 2, System.Action(function ()
		slot0_1:MyGetRuntimeData()
	end))

	slot0_1.Getdata_timer = Timer.New(function ()
		slot1_1 = slot1_1 + slot0_1.time_interval

		if slot1_1 == slot0_1.time_interval then
			slot0_1:MyGetRuntimeData()
			slot0_1:showSelevtView()
		elseif slot1_1 == slot0_1.time_interval * 2 then
			slot0_1:updatSelectview()
			slot0_1.Getdata_timer:Stop()
		end
	end, slot0_1.time_interval, -1)

	slot0_1.Getdata_timer:Start()

	slot0_1.score_number = 0
	slot0_1.combo_link = 0
	slot0_1.combo_number = 0
	slot0_1.perfect_number = 0
	slot0_1.good_number = 0
	slot0_1.miss_number = 0
	slot3 = slot0_1:GetMGData():getConfig("simple_config_data")
	slot0_1.piecelist_speed = slot3.speed
	slot0_1.piecelist_speedmin = slot3.speed_min
	slot0_1.piecelist_speedmax = slot3.speed_max
	slot0_1.specialcombo_number = slot3.special_combo
	slot0_1.specialscore_number = slot3.special_score
	slot0_1.score_perfect = slot3.perfect
	slot0_1.score_good = slot3.good
	slot0_1.score_miss = slot3.miss
	slot0_1.score_combo = slot3.combo
	slot0_1.time_perfect = slot3.perfecttime
	slot0_1.time_good = slot3.goodtime
	slot0_1.time_miss = slot3.misstime
	slot0_1.time_laterperfect = slot3.laterperfecttime
	slot0_1.time_latergood = slot3.latergoodtime
	slot0_1.combo_interval = slot3.combo_interval
	slot0_1.BtnRightDelegate = GetOrAddComponent(slot0_1.game_content:Find("btn_right"), "EventTriggerListener")

	slot0_1.BtnRightDelegate:AddPointDownFunc(function ()
		slot0_1.mousedowningright_flag = true

		setActive(slot0_1.bottonRightBg, true)
	end)
	slot0_1.BtnRightDelegate:AddPointUpFunc(function ()
		slot0_1.mousedowningright_flag = false

		setActive(slot0_1.bottonRightBg, false)
	end)

	slot0_1.BtnLeftDelegate = GetOrAddComponent(slot0_1.game_content:Find("btn_left"), "EventTriggerListener")

	slot0_1.BtnLeftDelegate:AddPointDownFunc(function ()
		slot0_1.mousedowningleft_flag = true

		setActive(slot0_1.bottonLeftBg, true)
	end)
	slot0_1.BtnLeftDelegate:AddPointUpFunc(function ()
		slot0_1.mousedowningleft_flag = false

		setActive(slot0_1.bottonLeftBg, false)
	end)
	onButton(slot0_1, slot0_1.top:Find("pause"), function ()
		local slot0, slot1, slot2, slot5, slot7
		pg.UIMgr.GetInstance():BlurPanel(slot0_1.pauseview)
		setActive(slot0_1.pauseview, true)

		slot0_1.game_playingflag = false

		slot0_1:effect_play("nothing")
		LoadSpriteAtlasAsync("ui/minigameui/musicgameother_atlas", "pause_" .. slot0_1.musicData.picture, function (slot0)
			setImageSprite(slot0_1.pauseview:Find("bottom/song"), slot0, true)
		end)
		GetComponent(slot0_1.pauseview:Find("bottom/img"), typeof(Image)):SetNativeSize()

		if not slot0_1.ahead_timeflag then
			slot0_1:pauseBgm()

			slot0 = slot0_1:getStampTime()
			slot1 = slot0_1.song_Tlength

			if slot0 < 0 then
				slot0 = 0
			end

			if slot0 >= 0 and slot1 > 0 then
				slot2 = function(slot0)
					if slot0 < 10 then
						return "0" .. slot0
					else
						return slot0
					end
				end

				setText(slot0_1.pauseview:Find("bottom/now"), slot2(math.floor(slot0 / 60000)) .. ":" .. slot2(math.floor(slot0 % 60000 / 1000)))
				setText(slot0_1.pauseview:Find("bottom/total"), slot2(math.floor(slot1 / 60000)) .. ":" .. slot2(math.floor(slot1 % 60000 / 1000)))
				setActive(slot0_1.pauseview:Find("bottom/triangle"), true)
				setActive(slot0_1.pauseview:Find("bottom/TimeSlider"), true)
				setActive(slot0_1.pauseview:Find("bottom/now"), true)
				setActive(slot0_1.pauseview:Find("bottom/total"), true)
				setSlider(slot0_1.pauseview:Find("bottom/TimeSlider"), 0, 1, slot0 / slot1)

				slot5 = slot0_1.pauseview:Find("bottom/triangle/min").localPosition.x
				slot7 = slot0_1.pauseview:Find("bottom/triangle/now").localPosition
				slot0_1.pauseview:Find("bottom/triangle/now").localPosition = Vector3(slot5 + slot0 / slot1 * (slot0_1.pauseview:Find("bottom/triangle/max").localPosition.x - slot5), slot7.y, slot7.z)

				slot0_1:setActionSDmodel("stand2")
			end
		else
			setActive(slot0_1.pauseview:Find("bottom/triangle"), false)
			setActive(slot0_1.pauseview:Find("bottom/TimeSlider"), false)
			setActive(slot0_1.pauseview:Find("bottom/now"), false)
			setActive(slot0_1.pauseview:Find("bottom/total"), false)

			slot0_1.ahead_timerPauseFlag = true
		end
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.pauseview:Find("bottom/back"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("reselect_music_game"),
			onYes = function ()
				pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.pauseview, slot0_1._tf)
				setActive(slot0_1.pauseview, false)
				slot0_1:stopTimer()

				if slot0_1.ahead_timer then
					slot0_1.ahead_timer:Stop()

					slot0_1.ahead_timeflag = false
				end

				setActive(slot0_1.selectview, true)
				slot0_1:openCoinLayer(true)

				GetOrAddComponent(slot0_1.selectview, "CanvasGroup").blocksRaycasts = true

				slot0_1.song_btns[slot0_1.game_music]:GetComponent(typeof(Animator)):Play("plate_out")

				slot0_1.game_playingflag = false

				slot0_1:loadAndPlayMusic()
				slot0_1:rec_scorce()
			end
		})
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.pauseview:Find("bottom/restart"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("restart_music_game"),
			onYes = function ()
				pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.pauseview, slot0_1._tf)
				setActive(slot0_1.pauseview, false)
				slot0_1:stopTimer()

				if slot0_1.ahead_timer then
					slot0_1.ahead_timer:Stop()

					slot0_1.ahead_timeflag = false
				end

				slot0_1:rec_scorce()
				slot0_1:game_start()
				slot0_1:effect_play("prepare")
			end
		})
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.pauseview:Find("bottom/resume"), function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.pauseview, slot0_1._tf)
		setActive(slot0_1.pauseview, false)
		slot0_1:effect_play("prepare")

		if not slot0_1.ahead_timeflag then
			slot0_1:count_five(function ()
				slot0_1:resumeBgm()

				slot0_1.game_playingflag = true
			end)
		else
			slot0_1:count_five(function ()
				slot0_1.ahead_timerPauseFlag = false
				slot0_1.game_playingflag = true

				setActive(slot0_1.pauseview:Find("bottom/triangle"), true)
				setActive(slot0_1.pauseview:Find("bottom/TimeSlider"), true)
				setActive(slot0_1.pauseview:Find("bottom/now"), true)
				setActive(slot0_1.pauseview:Find("bottom/total"), true)
			end)
		end
	end, SFX_UI_CLICK)
	slot0_1:addRingDragListenter()
	setActive(slot0_1.selectview, true)
	slot0_1:openCoinLayer(true)

	GetOrAddComponent(slot0_1.selectview, "CanvasGroup").blocksRaycasts = true
end

slot0_0.updateBg = function(slot0_1)
	local slot2, slot1_1
	if slot0_1.isLoading then
		slot0_1:dynamicBgHandler(slot0_1.bgGo, function ()
			setParent(slot0_1.bgGo, slot0_1.bg)
			setActive(slot0_1.bgGo, true)
		end)

		return
	end

	if slot0_1.bgGo and slot0_1.bgName then
		slot0_1:dynamicBgHandler(slot0_1.bgGo)
		PoolMgr.GetInstance():ReturnUI(slot0_1.bgName, slot0_1.bgGo)
	end

	slot0_1.bgName = "musicgamebg" .. slot0_1.musicBg
	slot0_1.isLoading = true
	slot1_1 = slot0_1.bgName
	slot2 = PoolMgr.GetInstance()

	slot2:GetUI("" .. slot1_1, true, function (slot0)
		slot0_1.bgGo = slot0

		if slot0_1.isLoading == false then
			slot0_1:dynamicBgHandler(slot0_1.bgGo)
			PoolMgr.GetInstance():ReturnUI(slot1_1, slot0_1.bgGo)
		else
			slot0_1.isLoading = false

			setParent(slot0_1.bgGo, slot0_1.bg)
			setActive(slot0_1.bgGo, true)
		end
	end)
end

slot0_0.dynamicBgHandler = function(slot0, slot1, slot2)
	if IsNil(slot1) then
		return
	end

	if slot2 ~= nil then
		slot2()
	end
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.countingfive_flag and not slot0.firstview_timerRunflag then
		if slot0.game_playingflag then
			if not isActive(slot0.top:Find("pause_above")) then
				triggerButton(slot0.top:Find("pause"))
			end
		elseif isActive(slot0.selectview) and slot3_0 == 0 then
			slot0:emit(slot0_0.ON_BACK)
		end
	end
end

slot0_0.OnApplicationPaused = function(slot0, slot1)
	if slot1 and not slot0.countingfive_flag and not slot0.firstview_timerRunflag and slot0.game_playingflag and not isActive(slot0.top:Find("pause_above")) then
		triggerButton(slot0.top:Find("pause"))
	end
end

slot0_0.willExit = function(slot0)
	slot0.isLoading = false

	if slot0.bgGo and slot0.bgName then
		slot0:dynamicBgHandler(slot0.bgGo)
		PoolMgr.GetInstance():ReturnUI(slot0.bgName, slot0.bgGo)
	end

	if slot0.timer then
		if slot0.timer.running then
			slot0.timer:Stop()
		end

		slot0.timer = nil
	end

	if slot0.ahead_timer then
		if slot0.ahead_timer.running then
			slot0.ahead_timer:Stop()
		end

		slot0.ahead_timer = nil
	end

	if slot0.firstview_timer then
		if slot0.firstview_timer.running then
			slot0.firstview_timer:Stop()
		end

		slot0.firstview_timer = nil
	end

	if slot0.changeLocalpos_timer then
		if slot0.changeLocalpos_timer.running then
			slot0.changeLocalpos_timer:Stop()
		end

		slot0.changeLocalpos_timer = nil
	end

	if slot0.count_timer then
		if slot0.count_timer.running then
			slot0.count_timer:Stop()
		end

		slot0.count_timer = nil
	end

	if slot0.Scoceview_timer then
		if slot0.Scoceview_timer.running then
			slot0.Scoceview_timer:Stop()
		end

		slot0.Scoceview_timer = nil
	end

	if slot0.Getdata_timer then
		if slot0.Getdata_timer.running then
			slot0.Getdata_timer:Stop()
		end

		slot0.Getdata_timer = nil
	end

	slot0:clearSDModel()

	slot0.piecelist_lt = {}
	slot0.piecelist_lf = {}
	slot0.musictable_l = {}
	slot0.piece_nowl = {}
	slot0.piecelist_rt = {}
	slot0.piecelist_rf = {}
	slot0.musictable_r = {}
	slot0.piece_nowr = {}

	if slot0.painting then
		retPaintingPrefab(slot0.scoreview:Find("paint"), slot0.painting)

		slot0.painting = nil
	end

	if slot0.criInfo then
		slot0.criInfo:PlaybackStop()
		slot0.criInfo:SetStartTimeAndPlay(0)
		pg.CriMgr.GetInstance():UnloadCueSheet(slot0:getMusicBgm(slot0.musicData))

		slot0.criInfo = nil
	end

	if LeanTween.isTweening(go(slot0.selectview)) then
		LeanTween.cancel(go(slot0.selectview))
	end

	if LeanTween.isTweening(go(slot0.countContent)) then
		LeanTween.cancel(go(slot0.countContent))
	end

	if LeanTween.isTweening(go(slot0.scoreview)) then
		LeanTween.cancel(go(slot0.scoreview))
	end

	if LeanTween.isTweening(go(slot0.game_content)) then
		LeanTween.cancel(go(slot0.game_content))
	end

	pg.BgmMgr.GetInstance():ContinuePlay()
end

slot0_0.clearSDModel = function(slot0)
	if not slot0.SDmodel or not slot0.SDname or slot0.SDname == "" or slot0.SDname == "none" then
		return
	end

	for slot4 = 1, #slot0.SDmodel do
		if slot0.SDmodel[slot4] then
			PoolMgr.GetInstance():ReturnSpineChar(slot0.SDname[slot4], slot0.SDmodel[slot4])
		end
	end

	slot0.SDmodel = {}
end

slot0_0.list_push = function(slot0, slot1, slot2)
	slot1[slot1[0] + 1] = slot2
	slot1[0] = slot1[0] + 1
end

slot0_0.list_pop = function(slot0, slot1)
	if slot1[0] == 0 then
		return
	end

	slot2 = slot1[1]

	for slot6 = 1, slot1[0] - 1 do
		slot1[slot6] = slot1[slot6 + 1]
	end

	slot1[0] = slot1[0] - 1

	return slot2
end

slot0_0.game_start = function(slot0_1)
	slot0_1:game_before()
	slot0_1:effect_play("prepare")

	slot0_1.game_playingflag = true
	slot0_1.SDmodel_jumpcount = 0
	slot0_1.gotspecialcombo_flag = false

	slot0_1:updateBg()

	slot0_1.song_Tlength = false

	slot0_1:effect_play("nothing")
	slot0_1:effect_play("prepare")

	if slot0_1.isFirstgame == 0 then
		slot0_1:Firstshow(slot0_1.firstview, function ()
			slot0_1:gameStart()
		end, 2)
		slot0_1:MyStoreDataToServer()
	else
		slot0_1:gameStart()
	end
end

slot0_0.game_before = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot0_1:effect_play("nothing")

	slot0_1.nowS_flag = false

	slot0_1:setTfChildVisible(slot0_1.top:Find("scoreContent/scroll"), false)

	slot0_1.scoreSliderTf = slot0_1.top:Find("scoreContent/scroll/" .. tostring(slot0_1.musicData.content_type))

	setSlider(slot0_1.scoreSliderTf, 0, 1, 0)
	setActive(slot0_1.scoreSliderTf, true)
	setActive(findTF(slot0_1.scoreSliderTf, "img/mask/yinyue20_S"), false)

	slot0_1.scoreSFlag = false
	slot5 = 1

	setImageColor(findTF(slot0_1.scoreSliderTf, "img"), Color(1, slot5, 1, 1))

	slot1 = slot0_1.game_content:Find("evaluate")

	for slot5 = 1, slot1.childCount do
		slot6 = slot1:GetChild(slot5 - 1)

		for slot10 = 1, slot6.childCount do
			setActive(slot6:GetChild(slot10 - 1), false)
		end

		setActive(findTF(slot6, tostring(slot0_1.musicData.content_type)), true)
		setActive(slot1:GetChild(slot5 - 1), false)
	end

	slot2 = slot0_1.game_content:Find("bottomList")

	for slot6 = 1, slot2.childCount do
		setActive(slot2:GetChild(slot6 - 1), false)
	end

	if slot0_1.musicData.bottom_type and slot0_1.musicData.bottom_type > 0 then
		slot0_1.bottonLeftBg = slot0_1.game_content:Find("bottomList/" .. slot0_1.musicData.bottom_type .. "/bottom_leftbg")
		slot0_1.bottonRightBg = slot0_1.game_content:Find("bottomList/" .. slot0_1.musicData.bottom_type .. "/bottom_rightbg")

		setActive(slot0_1.bottonLeftBg, false)
		setActive(slot0_1.bottonRightBg, false)
		setActive(slot0_1.game_content:Find("bottomList/" .. slot0_1.musicData.bottom_type), true)
		setActive(slot0_1.game_content:Find("bottomList/" .. slot0_1.musicData.bottom_type), true)
	end

	slot0_1:clearSDModel()

	for slot6 = 1, #slot0_1.SDname do
		slot0_1:loadSDModel(slot6)
	end

	slot0_1:setActionSDmodel("stand2")
	setActive(slot0_1.game_content:Find("combo"), false)
	setActive(slot0_1.game_content:Find("combo_n"), false)
	setActive(slot0_1.game_content:Find("MusicStar"), false)
	setActive(slot0_1.game_content, true)
	setActive(slot0_1._tf:Find("Spinelist"), true)
	setActive(slot0_1.top, true)
	setActive(slot0_1.fullComboEffect, false)
	setActive(slot0_1.liveClearEffect, false)

	slot4 = require(slot0_1:getMusicNote(slot0_1.musicData, slot0_1.game_dgree))
	slot0_1.leftPu = {}
	slot0_1.rightPu = {}

	for slot8, slot9 in ipairs(slot4.left_track) do
		table.insert(slot0_1.leftPu, slot9)
	end

	for slot8, slot9 in ipairs(slot4.right_track) do
		table.insert(slot0_1.rightPu, slot9)
	end

	slot0_1:setTfChildVisible(slot0_1.noteTpl, false)

	if not slot0_1.gameNoteLeft then
		slot0_1.gameNoteLeft = MusicGameNote.New(findTF(slot0_1.game_content, "MusicPieceLeft"), slot0_1.noteTpl, MusicGameNote.type_left)
	end

	if not slot0_1.gameNoteRight then
		slot0_1.gameNoteRight = MusicGameNote.New(findTF(slot0_1.game_content, "MusicPieceRight"), slot0_1.noteTpl, MusicGameNote.type_right)
	end

	slot0_1.gameNoteLeft:setStartData(slot0_1.leftPu, slot0_1.game_speed, slot0_1.game_dgree, slot0_1.noteType)
	slot0_1.gameNoteLeft:setStateCallback(function (slot0)
		slot0_1:onStateCallback(slot0)
	end)
	slot0_1.gameNoteLeft:setLongTimeCallback(function (slot0)
		slot0_1:onLongTimeCallback(slot0)
	end)

	slot9 = slot0_1.game_dgree
	slot10 = slot0_1.noteType

	slot0_1.gameNoteRight:setStartData(slot0_1.rightPu, slot0_1.game_speed, slot9, slot10)
	slot0_1.gameNoteRight:setStateCallback(function (slot0)
		slot0_1:onStateCallback(slot0)
	end)
	slot0_1.gameNoteRight:setLongTimeCallback(function (slot0)
		slot0_1:onLongTimeCallback(slot0)
	end)

	slot0_1.gameStepTime = 0
	slot0_1.musictable_l = {
		[0] = 0
	}
	slot0_1.musictable_r = {
		[0] = 0
	}
	slot0_1.nowmusic_l = nil
	slot0_1.nowmusic_r = nil
	slot0_1.musicpu = require(slot0_1:getMusicNote(slot0_1.musicData, slot0_1.game_dgree))

	for slot9, slot10 in ipairs(slot0_1.musicpu.left_track) do
		slot0_1:list_push(slot0_1.musictable_l, slot10)
	end

	for slot9, slot10 in ipairs(slot0_1.musicpu.right_track) do
		slot0_1:list_push(slot0_1.musictable_r, slot10)
	end

	slot6 = slot0_1.scoreSliderTf
	slot7 = slot0_1.top:Find("scoreContent/B")
	slot8 = slot0_1.top:Find("scoreContent/A")
	slot9 = slot0_1.top:Find("scoreContent/S")
	slot7.anchoredPosition = Vector3(slot0_1.scoreSliderTf.anchoredPosition.x + slot6.rect.width * 0.53, slot7.anchoredPosition.y, slot7.anchoredPosition.z)
	slot8.anchoredPosition = Vector3(slot0_1.scoreSliderTf.anchoredPosition.x + slot6.rect.width * 0.72, slot7.anchoredPosition.y, slot7.anchoredPosition.z)
	slot9.anchoredPosition = Vector3(slot0_1.scoreSliderTf.anchoredPosition.x + slot6.rect.width * 0.885, slot7.anchoredPosition.y, slot7.anchoredPosition.z)

	slot0_1:scoresliderAcombo_update()
end

slot0_0.stopTimer = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.startTimer = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.loadSDModel = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	if not slot0_1.SDname[slot1_1] or slot0_1.SDname[slot1_1] == "" or slot0_1.SDname[slot1_1] == "none" then
		slot0_1.SDmodel[slot1_1] = false

		setActive(findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/shadow"), false)
		setActive(findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/light"), false)

		return
	end

	slot2 = findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/light")
	slot3 = findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/shadow")
	slot4 = findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/" .. slot0_1.musicData.content_type)
	slot2.anchoredPosition = slot4.anchoredPosition
	slot3.anchoredPosition = slot4.anchoredPosition

	setActive(slot2, true)

	if slot0_1.musicLight and slot0_1.shadowLight then
		setActive(findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/shadow"), true)
	else
		setActive(findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/shadow"), false)
	end

	for slot8 = 1, slot6_0 do
		if slot0_1.musicLight and slot0_1.musicLight > 0 then
			local slot9_1
			setActive(findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/light"), false)

			slot9_1 = slot8

			if slot0_1.musicData.ships[slot8] and slot0_1.musicData.ships[slot8] ~= "" and slot0_1.musicData.ships[slot8] ~= "none" then
				LoadSpriteAtlasAsync("ui/minigameui/musicgameother_atlas", "light" .. slot0_1.musicLight, function (slot0)
					setActive(findTF(slot0_1._tf, "Spinelist/" .. slot9_1 .. "/light"), true)
					setImageSprite(findTF(slot0_1._tf, "Spinelist/" .. slot9_1 .. "/light"), slot0, true)
				end)
			end
		end

		setActive(findTF(slot0_1._tf, "Spinelist/" .. slot1_1 .. "/light"), false)
	end

	slot5 = PoolMgr.GetInstance()

	slot5:GetSpineChar(slot0_1.SDname[slot1_1], true, function (slot0)
		slot0_1.SDmodel[slot1_1] = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("stand2", 0)
		setParent(slot0, slot0_1._tf:Find("Spinelist/" .. slot1_1))

		tf(slot0).anchoredPosition = slot0_1._tf:Find("Spinelist/" .. slot1_1 .. "/" .. slot0_1.musicData.content_type).anchoredPosition
	end)
end

slot0_0.SDmodeljump_btnup = function(slot0)
	if slot0.downingright_flag or slot0.downingleft_flag then
		slot0.SDmodel_jumpcount = slot0.SDmodel_jumpcount + slot0.time_interval
		slot0.SDmodel_jumpcount = slot0.SDmodel_jumpcount > 1 and 1 or slot0.SDmodel_jumpcount
	else
		if slot0.SDmodel_jumpcount == 1 then
			slot0:setActionSDmodel("jump")

			slot0.SDmodel_idolflag = false
		end

		if slot0.SDmodel_jumpcount > 0 then
			slot0.SDmodel_jumpcount = slot0.SDmodel_jumpcount - slot0.time_interval
			slot0.SDmodel_jumpcount = slot0.SDmodel_jumpcount < 0 and 0 or slot0.SDmodel_jumpcount
		end

		if slot0.SDmodel_jumpcount == 0 and not slot0.SDmodel_idolflag then
			slot0.SDmodel_idolflag = true

			slot0:setActionSDmodel("idol")
		end
	end
end

slot0_0.setActionSDmodel = function(slot0, slot1, slot2)
	slot2 = slot2 or 0

	for slot6 = 1, #slot0.SDmodel do
		if slot0.SDmodel[slot6] then
			slot0.SDmodel[slot6]:GetComponent("SpineAnimUI"):SetAction(slot1, slot2)
		end
	end
end

slot0_0.loadAndPlayMusic = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot0_1:getMusicBgm(slot0_1.musicData)
	slot3_0 = slot3_0 + 1
	slot4 = CriWareMgr.Inst

	slot4:PlayBGM(slot3_1, CriWareMgr.CRI_FADE_TYPE.FADE_INOUT, function (slot0)
		local slot1, slot2, slot3
		if slot0 == nil then
			warning("Missing BGM :" .. (slot3_1 or "NIL"))
		else
			print("加载完毕,开始播放音乐")

			if slot0_1.countingfive_flag then
				return
			end

			slot0_1.criInfo = slot0
			slot0_1.song_Tlength = slot0:GetLength()

			slot0:PlaybackStop()

			if IsUnityEditor and slot1_0 then
				slot0_1.criInfo:SetStartTimeAndPlay(slot0_1.criInfo:GetLength() * slot2_0)
			else
				slot2 = slot0
				slot1 = slot0.SetStartTimeAndPlay

				if slot2_1 and true then
					slot3 = slot2_1 >= 0 and slot2_1

					if not slot3 then
						slot3 = 0
					end
				end

				slot1(slot2, slot3)
			end

			slot3_0 = slot3_0 - 1

			if slot1_1 then
				slot1_1()
			end
		end
	end)
end

slot0_0.getStampTime = function(slot0)
	if slot0.aheadtime_count then
		return (slot0.aheadtime_count - 2) * 1000
	elseif slot0.criInfo then
		return slot0.criInfo:GetTime()
	end

	return nil
end

slot0_0.pauseBgm = function(slot0)
	if slot0.criInfo then
		slot0.pauseTime = slot0.criInfo:GetTime()

		slot0.criInfo:PlaybackStop()
	end

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.resumeBgm = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end

	slot0:loadAndPlayMusic(function ()
	end, slot0.pauseTime)
end

slot0_0.rec_scorce = function(slot0)
	slot0.score_number = 0
	slot0.combo_link = 0
	slot0.combo_number = 0
	slot0.perfect_number = 0
	slot0.good_number = 0
	slot0.miss_number = 0
	slot0.gotspecialcombo_flag = false

	setActive(slot0.top:Find("scoreContent/B/bl"), false)
	setActive(slot0.top:Find("scoreContent/A/al"), false)
	setActive(slot0.top:Find("scoreContent/S/sl"), false)
	setText(slot0.gameScoreTf, 0)
	setText(slot0.game_content:Find("combo_n/" .. slot0.musicData.content_type), 0)
end

slot0_0.effect_play = function(slot0, slot1, slot2)
	if slot1 == "nothing" then
		setActive(slot0.yinyuePefectLoop, false)
		setActive(slot0.top:Find("scoreContent/S/liubianxing"), false)
		setActive(slot0.yinyueGood, false)
		setActive(slot0.yinyuePerfect, false)
		setActive(slot0.game_content:Find("MusicStar"), false)
		SetActive(slot0.yinyueComboeffect, false)
	elseif slot1 == "prepare" then
		-- Nothing
	elseif slot1 == "good" then
		setActive(slot0.yinyueGood, false)
		setActive(slot0.yinyueGood, true)
	elseif slot1 == "perfect" then
		setActive(slot0.yinyuePerfect, false)
		setActive(slot0.yinyuePerfect, true)
	elseif slot1 == "perfect_loop02" then
		if slot2 then
			if not isActive(slot0.yinyuePefectLoop) then
				setActive(slot0.yinyuePefectLoop, true)
			end
		else
			setActive(slot0.yinyuePefectLoop, false)
		end
	elseif slot1 == "S" then
		if slot2 then
			setActive(findTF(slot0.scoreSliderTf, "img/mask/yinyue20_S"), true)
		else
			setActive(findTF(slot0.scoreSliderTf, "img/mask/yinyue20_S"), false)
		end
	end
end

slot0_0.scoresliderAcombo_update = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0.score_number
	slot2 = 0

	setText(slot0.gameScoreTf, slot0.score_number)

	slot3 = slot0.game_music
	slot4 = slot0.game_dgree
	slot2 = slot1 < slot0.score_blist[slot4] and slot1 / slot0.score_blist[slot4] * 0.53 or slot0.score_blist[slot4] <= slot1 and slot1 < slot0.score_alist[slot4] and 0.53 + (slot1 - slot0.score_blist[slot4]) / (slot0.score_alist[slot4] - slot0.score_blist[slot4]) * 0.19 or slot0.score_alist[slot4] <= slot1 and slot1 < slot0.score_slist[slot4] and 0.72 + (slot1 - slot0.score_alist[slot4]) / (slot0.score_slist[slot4] - slot0.score_alist[slot4]) * 0.155 or 0.885 + (slot1 - slot0.score_slist[slot4]) / (slot0.score_sslist[slot4] - slot0.score_slist[slot4]) * 0.115

	setSlider(slot0.scoreSliderTf, 0, 1, slot2)

	if slot2 < 0.53 then
		setActive(slot0.top:Find("scoreContent/B/bl"), false)
		setActive(slot0.top:Find("scoreContent/A/al"), false)
		setActive(slot0.top:Find("scoreContent/S/sl"), false)
	elseif slot2 >= 0.53 then
		setActive(slot0.top:Find("scoreContent/B/bl"), true)

		if slot2 >= 0.72 then
			setActive(slot0.top:Find("scoreContent/A/al"), true)

			if slot2 >= 0.885 then
				if not slot0.nowS_flag then
					slot0.nowS_flag = true

					slot0:effect_play("S", true)
				end

				setActive(slot0.top:Find("scoreContent/S/sl"), true)
			end
		end
	end

	setText(slot0.game_content:Find("combo_n/" .. slot0.musicData.content_type), slot0.combo_link)
end

slot0_0.score_update = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.game_content:Find("evaluate")

	for slot6 = 1, 3 do
		setActive(slot2:GetChild(slot6 - 1), false)
	end

	setActive(slot2:GetChild(slot1), true)

	if slot1 == 0 then
		slot0.combo_link = 0
		slot0.score_number = slot0.score_number + slot0.score_miss
		slot0.miss_number = slot0.miss_number + 1

		setActive(slot0.game_content:Find("combo"), false)
		setActive(slot0.game_content:Find("combo_n"), false)
	else
		slot0.combo_link = slot0.combo_link + 1
		slot0.combo_number = slot0.combo_link < slot0.combo_number and slot0.combo_number or slot0.combo_link

		if slot0.combo_link > 1 then
			setActive(slot0.game_content:Find("combo"), true)
			setActive(slot0.game_content:Find("combo_n"), true)
			slot0.game_content:Find("combo"):GetComponent(typeof(Animation)):Play()
			slot0.game_content:Find("combo_n"):GetComponent(typeof(Animation)):Play()
		else
			setActive(slot0.game_content:Find("combo"), false)
			setActive(slot0.game_content:Find("combo_n"), false)
		end

		pg.CriMgr.GetInstance():PlaySE_V3("ui-maoudamashii")
	end

	slot3 = 0

	for slot7 = 1, #slot0.combo_interval do
		if slot0.combo_interval[slot7] < slot0.combo_link then
			slot3 = slot3 + 1
		else
			break
		end
	end

	if slot1 == 1 then
		slot0.score_number = slot0.score_number + slot0.score_good + slot3 * slot0.score_combo
		slot0.good_number = slot0.good_number + 1

		slot0:effect_play("good")
	elseif slot1 == 2 then
		slot0.score_number = slot0.score_number + slot0.score_perfect + slot3 * slot0.score_combo
		slot0.perfect_number = slot0.perfect_number + 1

		slot0:effect_play("perfect")
	end

	if slot0.gameNoteLeft:loopTime() or slot0.gameNoteRight:loopTime() then
		slot0:effect_play("perfect_loop02", true)
	else
		slot0:effect_play("perfect_loop02", false)
	end

	slot4 = slot0.yinyueComboeffect

	if slot0.game_dgree == 2 and slot0.combo_link > 50 or slot0.game_dgree == 1 and slot0.combo_link > 20 then
		if not isActive(slot4) then
			SetActive(slot4, true)
			setActive(slot0.game_content:Find("MusicStar"), true)
		end
	else
		SetActive(slot4, false)
		setActive(slot0.game_content:Find("MusicStar"), false)
	end
end

slot0_0.count_five = function(slot0_1, slot1_1)
	local slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	if slot0_1.countingfive_flag then
		return
	end

	slot0_1.countingfive_flag = true

	setActive(slot0_1.countTf, true)
	setActive(slot0_1.countContent, true)
	slot0_1:setActionSDmodel("stand2")

	slot2_1 = slot5_0
	slot3_1 = findTF(slot0_1.countTf, "img")
	slot4_1 = findTF(slot0_1.countTf, "bg")

	slot5_1 = function(slot0)
		for slot4 = 1, slot3_1.childCount do
			setActive(slot3_1:GetChild(slot4 - 1), slot4 == slot0)
		end
	end

	setActive(slot4_1, false)
	slot5_1(0)

	slot6_1 = findTF(slot0_1.countTf, "ready")
	slot7_1 = findTF(slot0_1.countTf, "effectContent")

	setActive(slot7_1, false)
	setActive(slot6_1, false)

	slot0_1.count_timer = Timer.New(function ()
		if slot0_1.criInfo and slot0_1.criInfo:GetTime() > 0 then
			slot0_1:pauseBgm()
		end

		slot5_1(slot2_1)

		slot2_1 = slot2_1 - 1

		if slot2_1 < 0 then
			slot0_1.count_timer:Stop()
			setActive(slot4_1, false)
			slot5_1(0)
			setActive(slot6_1, true)
			setActive(slot7_1, true)
			LeanTween.value(go(slot0_1.countContent), 0, 2, 2):setOnUpdate(System.Action_float(function (slot0)
				local slot1
				slot1 = nil

				if slot0 <= 0.25 then
					slot1 = slot0 * 4
					slot6_1.localScale = Vector3(slot1, slot1, slot1)

					setImageAlpha(slot6_1, slot1)
					setLocalScale(slot7_1, Vector3(slot1, slot1, slot1))
				elseif slot0 >= 1.8 then
					slot1 = (2 - slot0) * 4
					slot6_1.localScale = Vector3(slot1, slot1, slot1)

					setLocalScale(slot7_1, Vector3(slot1, slot1, slot1))
					setImageAlpha(slot6_1, slot1)
				end
			end)):setEase(LeanTweenType.linear):setOnComplete(System.Action(function ()
				slot6_1.localScale = Vector3(1, 1, 1, 1)

				setLocalScale(slot7_1, Vector3(1, 1, 1, 1))
				setImageAlpha(slot6_1, 1)
				setActive(slot6_1, false)

				slot0_1.countingfive_flag = false

				setActive(slot0_1.countContent, false)
				setActive(slot0_1.countTf, false)
				slot0_1:setActionSDmodel("idol")
				slot1_1()
			end))
		else
			setActive(slot4_1, true)
		end
	end, 1, -1)

	slot0_1.count_timer:Start()
end

slot0_0.showSelevtView = function(slot0_1)
	local slot1, slot2, slot4, slot6, slot8, slot9, slot12, slot17, slot18, slot19, slot20, slot21, slot3_1, slot5_1, slot7_1, slot10_1, slot16_1
	if slot0_1.isFirstgame == 0 then
		slot0_1:Firstshow(slot0_1.firstview, function ()
		end, 1)
	end

	slot1 = slot0_1.selectview:Find("Main")
	slot2 = slot1:Find("Start_btn")
	slot3_1 = slot1:Find("DgreeList")
	slot4 = slot1:Find("MusicList")
	slot5_1 = slot1:Find("namelist")
	slot6 = slot0_1.selectview:Find("top")
	slot7_1 = slot6:Find("Speedlist")
	slot8 = slot6:Find("help_btn")
	slot9 = slot6:Find("back")
	slot10_1 = slot0_1.selectview:GetComponent("Animator")

	slot0_1.selectview:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		setActive(slot0_1.selectview, false)
		slot0_1:openCoinLayer(false)
	end)
	onButton(slot0_1, slot8, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_music_game.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot9, function ()
		if slot3_0 == 0 then
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2, function ()
		if slot3_0 == 0 then
			slot10_1:Play("selectExitAnim")
			slot0_1:clearSDModel()
			slot0_1:updateMusic(slot0_1.selectIndex)
			slot0_1:game_start()

			GetOrAddComponent(slot0_1.selectview, "CanvasGroup").blocksRaycasts = false
		else
			slot0_1.startBtnReady = true
		end
	end, SFX_UI_CONFIRM)
	onButton(slot0_1, slot3_1:Find("easy"), function ()
		slot0_1.game_dgree = 1

		setActive(slot3_1:Find("hard/frame"), false)
		setActive(slot3_1:Find("easy/frame"), true)
		slot0_1:updatSelectview()
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot3_1:Find("hard"), function ()
		slot0_1.game_dgree = 2

		setActive(slot3_1:Find("easy/frame"), false)
		setActive(slot3_1:Find("hard/frame"), true)
		slot0_1:updatSelectview()
	end, SFX_UI_CLICK)

	slot16_1 = SFX_UI_CLICK

	onButton(slot0_1, slot7_1, function ()
		setActive(slot7_1:Find("x" .. slot0_1.game_speed), false)

		slot0_1.game_speed = slot0_1.game_speed + 1 > 4 and 1 or slot0_1.game_speed + 1

		PlayerPrefs.SetInt("musicgame_idol_speed", slot0_1.game_speed)
		setActive(slot7_1:Find("x" .. slot0_1.game_speed), true)
	end, slot16_1)

	slot0_1.song_btn = slot4:Find("song")

	setActive(slot0_1.song_btn, false)

	slot0_1.song_btns = {}
	slot12 = slot0_1.gameMusicIndex

	for slot16_1 = 1, slot0_1.music_amount do
		slot0_1.song_btns[slot16_1] = cloneTplTo(slot0_1.song_btn, slot4, "music" .. slot16_1)
		slot17 = slot0_1.musicDatas[slot16_1]

		setActive(slot0_1.song_btns[slot16_1], true)

		slot18 = slot0_1.song_btn.localPosition
		slot19 = math.abs(slot16_1 - slot12)
		slot20 = slot16_1 - slot12
		slot20 = slot20 < slot0_1.music_amount_middle and slot19 or slot16_1 - slot0_1.music_amount_middle * 2
		slot0_1.song_btns[slot16_1].localPosition = Vector3(slot18.x + slot20 * 1022, slot18.y, slot18.z)
		slot18 = slot0_1.song_btn.localScale
		slot0_1.song_btns[slot16_1].localScale = Vector3(slot18.x - math.abs(slot20) * 0.2, slot18.y - math.abs(slot20) * 0.2, slot18.z - math.abs(slot20) * 0.2)
		slot21 = slot0_1.song_btns[slot16_1]:Find("song"):GetComponent(typeof(Image))
		slot21.sprite = slot4:Find("img/" .. slot17.picture):GetComponent(typeof(Image)).sprite
		slot0_1.song_btns[slot16_1]:Find("zhuanji3/zhuanji2_5"):GetComponent(typeof(Image)).sprite = slot4:Find("img/" .. slot17.picture .. "_1"):GetComponent(typeof(Image)).sprite
		slot21.color = Color.New(1, 1, 1, 1 - math.abs(slot20) * 0.6)

		onButton(slot0_1, slot0_1.song_btns[slot16_1], function ()
			slot0_1:clickSongBtns(slot5_1, slot16_1)
		end, SFX_UI_CLICK)

		if slot16_1 == slot12 then
			slot0_1.song_btns[slot16_1]:GetComponent(typeof(Animator)):Play("plate_out")

			slot0_1.song_btns[slot16_1]:GetComponent(typeof(Button)).interactable = false
		end
	end

	slot0_1:clickSongBtns(slot5_1, 1)
end

slot0_0.updateMusic = function(slot0, slot1)
	local slot2
	slot0.musicData = slot0.musicDatas[slot1]
	slot0.selectIndex = slot1
	slot0.game_music = slot0.musicData.id

	if slot0.musicData.ships and #slot0.musicData.ships > 0 then
		slot0.musicShips = slot0.musicData.ships
		slot0.settlementPainting = slot0.musicData.settlement_painting
		slot0.musicLight = slot0.musicData.light
		slot0.shadowLight = slot0.musicData.shadow == 1
		slot0.musicBg = slot0.musicData.bg
	else
		slot2 = MusicGameConst.getRandomBand()
		slot0.musicShips = slot2.ships
		slot0.settlementPainting = slot2.settlement_painting
		slot0.musicLight = slot2.light
		slot0.shadowLight = true
		slot0.musicBg = slot2.bg
	end

	slot0.noteType = slot0.musicData.note_type
	slot0.gameMusicIndex = slot4_0
	slot0.SDname = slot0.musicShips
	slot0.score_blist = slot0.musicData.score_rank[1]
	slot0.score_alist = slot0.musicData.score_rank[2]
	slot0.score_slist = slot0.musicData.score_rank[3]
	slot0.score_sslist = slot0.musicData.score_rank[4]

	slot0:setTfChildVisible(slot0.top:Find("scoreContent/B/bl"), false)
	slot0:setTfChildVisible(slot0.top:Find("scoreContent/B/b"), false)
	slot0:setTfChildVisible(slot0.top:Find("scoreContent/A/al"), false)
	slot0:setTfChildVisible(slot0.top:Find("scoreContent/A/a"), false)
	slot0:setTfChildVisible(slot0.top:Find("scoreContent/S/sl"), false)
	slot0:setTfChildVisible(slot0.top:Find("scoreContent/S/s"), false)
	setActive(slot0.top:Find("scoreContent/B/b/" .. slot0.musicData.content_type), true)
	setActive(slot0.top:Find("scoreContent/B/bl/" .. slot0.musicData.content_type), true)
	setActive(slot0.top:Find("scoreContent/A/a/" .. slot0.musicData.content_type), true)
	setActive(slot0.top:Find("scoreContent/A/al/" .. slot0.musicData.content_type), true)
	setActive(slot0.top:Find("scoreContent/S/s/" .. slot0.musicData.content_type), true)
	setActive(slot0.top:Find("scoreContent/S/sl/" .. slot0.musicData.content_type), true)
	slot0:setTfChildVisible(slot0.game_content:Find("combo_n"), false)
	slot0:setTfChildVisible(slot0.game_content:Find("combo"), false)
	setActive(slot0.game_content:Find("combo_n/" .. slot0.musicData.content_type), true)
	setActive(slot0.game_content:Find("combo/" .. slot0.musicData.content_type), true)
	slot0:setTfChildVisible(slot0.btn_pause, false)
	setActive(findTF(slot0.btn_pause, slot0.musicData.content_type), true)
	slot0:setTfChildVisible(slot0.countContent, false)
	slot0:setTfChildVisible(slot0.top:Find("score"), false)
	setActive(slot0.top:Find("score/" .. tostring(slot0.musicData.content_type)), true)

	slot0.gameScoreTf = slot0.top:Find("score/" .. tostring(slot0.musicData.content_type) .. "/text")
	slot0.countTf = findTF(slot0.countContent, slot0.musicData.content_type)

	slot0:updateEffectTf()
end

slot0_0.setTfChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), false)
	end
end

slot0_0.updateEffectTf = function(slot0)
	local slot1
	slot1 = findTF(slot0.game_content, "effect")

	for slot5 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot5 - 1), false)
	end

	slot2 = slot0.musicData.content_type

	setActive(findTF(slot0.game_content, "effect/" .. slot2))

	slot0.fullComboEffect = slot0.game_content:Find("effect/" .. slot2 .. "/yinyue_Fullcombo")
	slot0.liveClearEffect = slot0.game_content:Find("effect/" .. slot2 .. "/yinyue_LiveClear")
	slot0.yinyueGood = slot0.game_content:Find("effect/" .. slot2 .. "/yinyue_good")
	slot0.yinyueComboeffect = slot0.game_content:Find("effect/" .. slot2 .. "/yinyue_comboeffect")
	slot0.yinyuePerfect = slot0.game_content:Find("effect/" .. slot2 .. "/yinyue_perfect")
	slot0.yinyuePefectLoop = slot0.game_content:Find("effect/" .. slot2 .. "/yinyue_perfect_loop02")
end

slot0_0.getBeatGameMusicData = function(slot0, slot1)
	for slot5 = 1, #slot0.musicDatas do
		if slot0.musicDatas[slot5].id == slot1 then
			return slot0.musicDatas[slot5]
		end
	end

	return nil
end

slot0_0.clickSongBtns = function(slot0, slot1, slot2)
	if slot3_0 > 0 then
		return
	end

	setActive(slot1:Find("song" .. slot0.musicData.picture), false)
	slot0:MyGetRuntimeData()
	slot0:clearSDModel()
	slot0:updateMusic(slot2)
	slot0:loadAndPlayMusic()
	slot0:updatSelectview()
	slot0:changeLocalpos(slot2)
	setActive(slot1:Find("song" .. slot0.musicData.picture), true)
end

slot0_0.changeLocalpos = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot0_1.music_amount_middle
	slot3_1 = slot2_1 - slot1
	slot4_1 = 0.5
	slot5_1 = {}

	for slot9 = 1, slot0_1.music_amount do
		slot5_1[slot9] = slot0_1.song_btns[slot9].localPosition
	end

	slot6_1 = {}

	for slot10 = 1, slot0_1.music_amount do
		slot6_1[slot10] = slot0_1.song_btns[slot10].localScale
	end

	slot0_1.changeLocalpos_timer = Timer.New(function ()
		local slot4, slot5, slot6, slot7, slot8
		slot4_1 = slot4_1 - slot0_1.time_interval
		slot0_1.changeLocalposTimerflag = true

		for slot3 = 1, slot0_1.music_amount do
			slot4 = slot3 + slot3_1

			if slot0_1.music_amount < slot3 + slot3_1 then
				slot4 = slot3 + slot3_1 - slot0_1.music_amount
			end

			if slot3 + slot3_1 < 1 then
				slot4 = slot3 + slot3_1 + slot0_1.music_amount
			end

			if slot4_1 <= 0 then
				if slot4 == slot2_1 then
					slot0_1.song_btns[slot3]:GetComponent(typeof(Animator)):Play("plate_out")
				else
					slot0_1.song_btns[slot3]:GetComponent(typeof(Animator)):Play("plate_static")

					slot0_1.song_btns[slot3]:GetComponent(typeof(Button)).interactable = true
				end
			else
				slot0_1.song_btns[slot3]:GetComponent(typeof(Animator)):Play("plate_static")

				slot0_1.song_btns[slot3]:GetComponent(typeof(Button)).interactable = false
			end

			slot5 = slot0_1.song_btn.localPosition
			slot6 = math.abs(slot4 - slot2_1)
			slot0_1.song_btns[slot3].localPosition = Vector3((slot5.x + (slot4 - slot2_1 > 0 and 1 or -1) * slot6 * 1022) * (1 - slot4_1 * 2) + slot5_1[slot3].x * slot4_1 * 2, slot5.y, slot5.z)
			slot5 = slot0_1.song_btns[slot3].localScale
			slot7 = (1 - slot6 * 0.2) * (1 - slot4_1 * 2) + slot6_1[slot3].x * slot4_1 * 2
			slot0_1.song_btns[slot3].localScale = Vector3(slot7, slot7, slot7)
			slot8 = slot0_1.song_btns[slot3]:Find("song"):GetComponent(typeof(Image))
			slot7 = (1 - slot6 * 0.6) * (1 - slot4_1 * 2) + slot8.color.a * slot4_1 * 2
			slot8.color = Color.New(1, 1, 1, 1 - slot6 * 0.6)
		end

		if slot4_1 <= 0 then
			slot0_1.changeLocalposTimerflag = false

			slot0_1.changeLocalpos_timer:Stop()
		end
	end, slot0_1.time_interval, -1)

	slot0_1.changeLocalpos_timer:Start()
end

slot0_0.addRingDragListenter = function(slot0_1)
	local slot1, slot4, slot2_1, slot3_1
	slot1 = GetOrAddComponent(slot0_1.selectview, "EventTriggerListener")
	slot2_1 = nil
	slot3_1 = 0
	slot4 = nil

	slot1:AddBeginDragFunc(function ()
		slot3_1 = 0
		slot2_1 = nil
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		local slot2
		if not slot0_1.inPaintingView then
			slot2 = slot1.position

			if not slot2_1 then
				slot2_1 = slot2
			end

			slot3_1 = slot2.x - slot2_1.x
		end
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		local slot2, slot3
		if not slot0_1.inPaintingView and not slot0_1.changeLocalposTimerflag then
			slot2, slot3 = slot0_1:getNextPreSelectId()

			if slot3_1 < -50 then
				triggerButton(slot0_1.song_btns[slot2])
			elseif slot3_1 > 50 then
				triggerButton(slot0_1.song_btns[slot3])
			end
		end
	end)
end

slot0_0.getNextPreSelectId = function(slot0)
	local slot3, slot4
	slot1, slot2 = nil
	slot3 = slot0.game_music + 1
	slot4 = slot0.game_music - 1

	if slot4 <= 0 then
		slot4 = #slot0.musicDatas
	end

	if slot3 > #slot0.musicDatas then
		slot3 = 1
	end

	for slot8, slot9 in ipairs(slot0.musicDatas) do
		if slot0.musicDatas[slot8].id == slot3 then
			slot1 = slot8
		end

		if slot0.musicDatas[slot8].id == slot4 then
			slot2 = slot8
		end
	end

	return slot1, slot2
end

slot0_0.Firstshow = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot7
	slot0_1.count = 0

	setActive(slot1_1, true)
	LoadSpriteAtlasAsync("ui/minigameui/musicgameother_atlas", "help1", function (slot0)
		GetComponent(findTF(slot0_1.firstview, "num/img1"), typeof(Image)).sprite = slot0
	end)

	slot7 = function(slot0)
		GetComponent(findTF(slot0_1.firstview, "num/img2"), typeof(Image)).sprite = slot0
	end

	LoadSpriteAtlasAsync("ui/minigameui/musicgameother_atlas", "help2", slot7)

	for slot7 = 1, 2 do
		setActive(findTF(slot1_1, "num/img" .. slot7), slot7 == slot3 and true or false)
	end

	if slot0_1.firstview_timer then
		if slot0_1.firstview_timer.running then
			slot0_1.firstview_timer:Stop()
		end

		slot0_1.firstview_timer = nil
	end

	slot0_1.firstview_timerRunflag = true
	slot0_1.firstview_timer = Timer.New(function ()
		slot0_1.count = slot0_1.count + 1

		if slot0_1.count > 3 then
			onButton(slot0_1, slot0_1.firstview, function ()
				if slot2_1 then
					slot2_1()
				end

				slot0_1.firstview_timer:Stop()
				setActive(slot1_1, false)

				slot0_1.firstview_timerRunflag = false

				removeOnButton(slot0_1.firstview)
			end)
		end
	end, 1, -1)

	slot0_1.firstview_timer:Start()
end

slot0_0.updatSelectview = function(slot0)
	local slot1, slot2, slot3
	if not slot0.song_btns or #slot0.song_btns <= 0 or not slot0.selectview then
		return
	end

	slot4 = "top/Speedlist/x" .. slot0.game_speed

	setActive(slot0.selectview:Find(slot4), true)

	for slot4 = 1, slot0.music_amount do
		slot5 = slot0.musicDatas[slot4].id

		setActive(slot0.song_btns[slot5]:Find("song/best"), false)
		slot0:setSelectview_pj("e", slot5)
	end

	slot1 = slot0.game_dgree
	slot2 = slot0.game_music
	slot3 = slot0.bestScorelist[slot2 + (slot1 - 1) * slot0.music_amount]

	if slot0.song_btns[slot2] and slot3 > 0 then
		setActive(slot0.song_btns[slot2]:Find("song/best"), true)
		setText(slot0.song_btns[slot2]:Find("song/best/score"), slot3)
		slot0:setSelectview_pj("e", slot2)

		if slot3 < slot0.score_blist[slot1] then
			slot0:setSelectview_pj("c", slot2)
		elseif slot0.score_blist[slot1] <= slot3 and slot3 < slot0.score_alist[slot1] then
			slot0:setSelectview_pj("b", slot2)
		elseif slot0.score_alist[slot1] <= slot3 and slot3 < slot0.score_slist[slot1] then
			slot0:setSelectview_pj("a", slot2)
		else
			slot0:setSelectview_pj("s", slot2)
		end
	end
end

slot0_0.setSelectview_pj = function(slot0, slot1, slot2)
	if slot1 == "e" then
		setActive(slot0.song_btns[slot2]:Find("song/c"), false)
		setActive(slot0.song_btns[slot2]:Find("song/b"), false)
		setActive(slot0.song_btns[slot2]:Find("song/a"), false)
		setActive(slot0.song_btns[slot2]:Find("song/s"), false)
	elseif slot1 == "c" then
		setActive(slot0.song_btns[slot2]:Find("song/c"), true)
	elseif slot1 == "b" then
		setActive(slot0.song_btns[slot2]:Find("song/b"), true)
	elseif slot1 == "a" then
		setActive(slot0.song_btns[slot2]:Find("song/a"), true)
	elseif slot1 == "s" then
		setActive(slot0.song_btns[slot2]:Find("song/s"), true)
	end
end

slot0_0.updateScoreUIContent = function(slot0)
	local slot1
	slot1 = findTF(slot0.scoreview, "ui")

	for slot5 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot5 - 1), false)
	end

	if slot0.musicData.settlement_type and slot0.musicData.settlement_type ~= "" then
		slot0.scoreUIContent = findTF(slot0.scoreview, "ui/" .. slot0.musicData.settlement_type)
	else
		slot0.scoreUIContent = findTF(slot0.scoreview, "ui/normal")
	end

	setActive(slot0.scoreUIContent, true)
end

slot0_0.locadScoreView = function(slot0_1)
	local slot2, slot3, slot6, slot7, slot10, slot1_1, slot4_1, slot5_1, slot8_1
	slot0_1:updateScoreUIContent()
	slot0_1:effect_play("nothing")

	slot0_1.game_playingflag = false

	setActive(slot0_1.scoreview, true)

	slot0_1.scoreview_flag = true
	slot1_1 = findTF(slot0_1.scoreview, "bg")
	slot6 = 0

	setImageColor(slot1_1, Color(0, slot6, 0))
	LoadSpriteAtlasAsync("ui/minigameui/musicgameother_atlas", "scoreBg" .. slot0_1.musicBg, function (slot0)
		if slot1_1 then
			GetComponent(slot1_1, typeof(Image)).sprite = slot0

			setImageColor(slot1_1, Color(1, 1, 1))
			setActive(slot1_1, true)
		end
	end)
	setActive(slot0_1.game_content:Find("combo"), false)
	setActive(slot0_1.game_content:Find("MusicStar"), false)
	setActive(slot0_1.game_content:Find("combo_n"), false)
	setActive(slot0_1.game_content, false)
	setActive(slot0_1.top, false)
	setActive(slot0_1._tf:Find("Spinelist"), false)

	slot2 = slot0_1.scoreview:Find("maskBg").childCount

	for slot6 = 1, slot2 do
		setActive(slot0_1.scoreview:Find("maskBg/bg" .. slot6), slot6 == slot0_1.musicBg)
	end

	slot3 = slot0_1.scoreview:Find("maskBgBottom").childCount

	for slot7 = 1, slot3 do
		setActive(slot0_1.scoreview:Find("maskBgBottom/bg" .. slot7), slot7 == slot0_1.musicBg)
	end

	slot4_1 = slot0_1.game_dgree
	slot5_1 = slot0_1.game_music

	if slot0_1.painting then
		retPaintingPrefab(slot0_1.scoreview:Find("paint"), slot0_1.painting)
	end

	slot6 = {}

	for slot10 = 1, #slot0_1.settlementPainting do
		if slot0_1.settlementPainting[slot10] and slot0_1.settlementPainting[slot10] ~= "" and slot0_1.settlementPainting[slot10] ~= "none" then
			table.insert(slot6, slot0_1.settlementPainting[slot10])
		end
	end

	slot0_1.painting = slot6[math.random(1, #slot6)]
	slot7 = MusicGameConst.painting_const_key[string.lower(slot0_1.painting)]

	if slot7 then
		slot8_1 = {}

		PaintingGroupConst.AddPaintingNameWithFilteMap(slot8_1, slot7)
		PaintingGroupConst.PaintingDownload({
			isShowBox = false,
			paintingNameList = slot8_1,
			finishFunc = function ()
				setPaintingPrefabAsync(slot0_1.scoreview:Find("paint"), slot0_1.painting, "mainNormal")
			end
		})
	else
		setPaintingPrefabAsync(slot0_1.scoreview:Find("paint"), slot0_1.painting, "mainNormal")
	end

	setActive(slot0_1.scoreUIContent:Find("scoreImg/square/easy"), slot4_1 == 1)
	setActive(slot0_1.scoreUIContent:Find("scoreImg/square/hard"), slot4_1 == 2)
	setActive(slot0_1.scoreUIContent:Find("scoreList/fullCombo"), slot0_1.miss_number == 0)
	setActive(slot0_1.scoreUIContent:Find("scoreImg/perfect/noMiss"), slot0_1.miss_number == 0 and slot0_1.good_number == 0)

	slot8_1 = function(slot0_2, slot1, slot2_2)
		LeanTween.value(go(slot0_1.scoreview), 0, slot1, 0.6):setOnUpdate(System.Action_float(function (slot0)
			setText(slot0_2, math.round(slot0))
		end)):setOnComplete(System.Action(function ()
			slot2_2()
		end))
	end

	seriesAsync({
		function (slot0)
			slot8_1(slot0_1.scoreUIContent:Find("scoreList/perfect"), slot0_1.perfect_number, slot0)
		end,
		function (slot0)
			slot8_1(slot0_1.scoreUIContent:Find("scoreList/good"), slot0_1.good_number, slot0)
		end,
		function (slot0)
			slot8_1(slot0_1.scoreUIContent:Find("scoreList/miss"), slot0_1.miss_number, slot0)
		end,
		function (slot0)
			slot8_1(slot0_1.scoreUIContent:Find("scoreList/combo"), slot0_1.combo_number, slot0)
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1.bestScorelist[slot5_1 + (slot4_1 - 1) * slot0_1.music_amount]

			if not slot1 or slot1 == 0 then
				slot1 = slot0_1.score_number
			end

			if slot0_1.bestScorelist[slot5_1 + (slot4_1 - 1) * slot0_1.music_amount] < slot0_1.score_number then
				setActive(slot0_1.scoreUIContent:Find("scoreImg/square/newScore"), true)

				slot0_1.bestScorelist[slot5_1 + (slot4_1 - 1) * slot0_1.music_amount] = slot0_1.score_number
			else
				setActive(slot0_1.scoreUIContent:Find("scoreImg/square/newScore"), false)
			end

			slot8_1(slot0_1.scoreUIContent:Find("scoreImg/square/bestscore"), slot1, slot0)
			slot8_1(slot0_1.scoreUIContent:Find("scoreImg/square/score"), slot0_1.score_number, function ()
			end)
			slot0_1:MyStoreDataToServer()
			slot0_1:MyGetRuntimeData()
		end,
		function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			slot1 = nil
			slot1 = (slot0_1.score_number >= slot0_1.score_blist[slot4_1] or function ()
				slot0_1:setScoceview_pj("c")
				slot0_1:emit(BaseMiniGameMediator.MINI_GAME_SUCCESS, slot0_1.score_number)
			end) and (slot0_1.score_blist[slot4_1] > slot0_1.score_number or slot0_1.score_number >= slot0_1.score_alist[slot4_1] or function ()
				slot0_1:setScoceview_pj("b")
				slot0_1:emit(BaseMiniGameMediator.MINI_GAME_SUCCESS, slot0_1.score_number)
			end) and (slot0_1.score_alist[slot4_1] > slot0_1.score_number or slot0_1.score_number >= slot0_1.score_slist[slot4_1] or function ()
				slot0_1:setScoceview_pj("a")
				slot0_1:emit(BaseMiniGameMediator.MINI_GAME_SUCCESS, slot0_1.score_number)
			end) and function ()
				slot0_1:setScoceview_pj("s")
				slot0_1:emit(BaseMiniGameMediator.MINI_GAME_SUCCESS, slot0_1.score_number)
			end
			slot2 = slot0_1:GetMGHubData()
			slot3 = pg.NewStoryMgr.GetInstance()
			slot4 = slot0_1:GetMGData():getConfig("simple_config_data").story
			slot5 = slot4[slot2.usedtime + 1] and slot4[slot2.usedtime + 1][1]
			slot5 = slot5 or nil

			if slot2.count > 0 and slot5 and not slot3:IsPlayed(slot5) and slot0_1.score_blist[slot4_1] <= slot0_1.score_number then
				slot3:Play(slot5, slot1)
			else
				slot1()
			end

			slot0()
		end
	}, function ()
	end)
	setText(slot0_1.scoreUIContent:Find("scoreImg/square/nameText"), slot0_1.musicData.music_name)

	slot10 = slot0_1.scoreUIContent:Find("scoreImg/square/name"):GetComponent(typeof(Image))
	slot10.sprite = slot0_1.selectview:Find("Main/namelist/song" .. slot0_1.musicData.picture):GetComponent(typeof(Image)).sprite

	slot10:SetNativeSize()

	slot0_1.scoreUIContent:Find("scoreImg/square/song"):GetComponent(typeof(Image)).sprite = slot0_1.selectview:Find("Main/MusicList/img/" .. slot0_1.musicData.picture):GetComponent(typeof(Image)).sprite

	GetComponent(slot0_1.scoreUIContent:Find("btnList/share"), typeof(Image)):SetNativeSize()
	onButton(slot0_1, slot0_1.scoreUIContent:Find("btnList/share"), function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeSummary)
	end, SFX_PANEL)
	GetComponent(slot0_1.scoreUIContent:Find("btnList/restart"), typeof(Image)):SetNativeSize()
	onButton(slot0_1, slot0_1.scoreUIContent:Find("btnList/restart"), function ()
		setActive(slot0_1.scoreview, false)

		slot0_1.scoreview_flag = false

		slot0_1:stopTimer()
		slot0_1:rec_scorce()
		slot0_1:game_start()
		slot0_1:setScoceview_pj("e")

		if slot0_1.painting then
			retPaintingPrefab(slot0_1.scoreview:Find("paint"), slot0_1.painting)

			slot0_1.painting = nil
		end
	end, SFX_UI_CLICK)
	GetComponent(slot0_1.scoreUIContent:Find("btnList/reselect"), typeof(Image)):SetNativeSize()
	onButton(slot0_1, slot0_1.scoreUIContent:Find("btnList/reselect"), function ()
		slot0_1:dynamicBgHandler(slot0_1.bgGo)
		setActive(slot0_1.scoreview, false)

		slot0_1.scoreview_flag = false

		slot0_1:stopTimer()
		setActive(slot0_1.selectview, true)
		slot0_1:openCoinLayer(true)

		GetOrAddComponent(slot0_1.selectview, "CanvasGroup").blocksRaycasts = true

		slot0_1:updatSelectview()
		slot0_1.song_btns[slot0_1.game_music]:GetComponent(typeof(Animator)):Play("plate_out")
		slot0_1:loadAndPlayMusic()
		slot0_1:rec_scorce()
		slot0_1:setScoceview_pj("e")

		if slot0_1.painting then
			retPaintingPrefab(slot0_1.scoreview:Find("paint"), slot0_1.painting)

			slot0_1.painting = nil
		end
	end, SFX_UI_CLICK)
end

slot0_0.setScoceview_pj = function(slot0, slot1)
	setActive(slot0.scoreUIContent:Find("scoreImg/square/c"), false)
	setActive(slot0.scoreUIContent:Find("scoreImg/square/b"), false)
	setActive(slot0.scoreUIContent:Find("scoreImg/square/a"), false)
	setActive(slot0.scoreUIContent:Find("scoreImg/square/s"), false)

	if slot1 == "e" then
		-- Nothing
	elseif slot1 == "c" then
		setActive(slot0.scoreUIContent:Find("scoreImg/square/c"), true)
	elseif slot1 == "b" then
		setActive(slot0.scoreUIContent:Find("scoreImg/square/b"), true)
	elseif slot1 == "a" then
		setActive(slot0.scoreUIContent:Find("scoreImg/square/a"), true)
	elseif slot1 == "s" then
		setActive(slot0.scoreUIContent:Find("scoreImg/square/s"), true)
	end
end

slot0_0.Scoceview_ani = function(slot0_1)
	local slot1_1
	slot1_1 = 0

	setActive(slot0_1.scoreUIContent:Find("btnList/reselect"), false)
	setActive(slot0_1.scoreUIContent:Find("btnList/restart"), false)
	setActive(slot0_1.scoreUIContent:Find("btnList/share"), false)

	slot0_1.Scoceview_timer = Timer.New(function ()
		slot1_1 = slot1_1 + slot0_1.time_interval

		if slot1_1 >= 0.99 then
			setActive(slot0_1.scoreUIContent:Find("btnList/reselect"), true)
			setActive(slot0_1.scoreUIContent:Find("btnList/restart"), true)
			setActive(slot0_1.scoreUIContent:Find("btnList/share"), true)
			setText(slot0_1.scoreUIContent:Find("scoreList/perfect"), slot0_1.perfect_number)
			setText(slot0_1.scoreUIContent:Find("scoreList/good"), slot0_1.good_number)
			setText(slot0_1.scoreUIContent:Find("scoreList/miss"), slot0_1.miss_number)
			setText(slot0_1.scoreUIContent:Find("scoreList/combo"), slot0_1.combo_number)
			setText(slot0_1.scoreUIContent:Find("scoreImg/square/bestscore"), slot0_1.score_number)
		else
			setText(slot0_1.scoreUIContent:Find("scoreList/perfect"), math.floor(slot0_1.perfect_number * slot1_1))
			setText(slot0_1.scoreUIContent:Find("scoreList/good"), math.floor(slot0_1.good_number * slot1_1))
			setText(slot0_1.scoreUIContent:Find("scoreList/miss"), math.floor(slot0_1.miss_number * slot1_1))
			setText(slot0_1.scoreUIContent:Find("scoreList/combo"), math.floor(slot0_1.combo_number * slot1_1))
			setText(slot0_1.scoreUIContent:Find("scoreImg/square/bestscore"), math.floor(slot0_1.score_number * slot1_1))
		end

		if slot1_1 >= 1.03 then
			slot0_1.Scoceview_timer:Stop()
		end
	end, slot0_1.time_interval, -1)

	slot0_1.Scoceview_timer:Start()
end

slot0_0.gameStart = function(slot0_1)
	local slot3, slot1_1
	if not slot0_1.timer then
		slot0_1.timer = Timer.New(function ()
			slot0_1:gameStepNew()
		end, slot0_1.time_interval, -1)
	end

	slot0_1.aheadtime_count = 0
	slot1_1 = 2
	slot0_1.ahead_timerPauseFlag = false
	slot3 = CriWareMgr.Inst

	slot3:UnloadCueSheet(slot0_1:getMusicBgm(slot0_1.musicData))

	slot0_1.ahead_timer = Timer.New(function ()
		local slot0
		slot0_1.ahead_timeflag = true

		if not slot0_1.timer.running then
			slot0_1:startTimer()
		end

		if not slot0_1.ahead_timerPauseFlag then
			slot0_1.aheadtime_count = slot0_1.aheadtime_count + slot0_1.time_interval

			if slot1_1 < slot0_1.aheadtime_count then
				slot0_1.aheadtime_count = nil
				slot0_1.ahead_timeflag = false
				slot0_1.gotspecialcombo_flag = false
				slot0 = slot0_1.ahead_timer

				slot0:Stop()

				slot0 = slot0_1

				slot0:loadAndPlayMusic(function ()
				end)
			end
		end
	end, slot0_1.time_interval, -1)

	slot0_1:count_five(function ()
		slot0_1.ahead_timer:Start()
	end)
end

slot0_0.getMusicBgm = function(slot0, slot1)
	local slot2
	slot2 = "bgm-song"

	return slot1.bgm < 10 and slot2 .. "0" .. tostring(slot1.bgm) or slot2 .. tostring(slot1.bgm)
end

slot0_0.getMusicNote = function(slot0, slot1, slot2)
	return "view/miniGame/gameView/musicGame/bgm_song" .. "0" .. slot1.note .. "_" .. slot2
end

slot0_0.gameStepNew = function(slot0_1)
	local slot1
	slot1 = slot0_1.game_dgree
	slot0_1.gameStepTime = slot0_1:getStampTime()
	slot0_1.downingright_lastflag = slot0_1.downingright_flag
	slot0_1.downingleft_lastflag = slot0_1.downingleft_flag

	if IsUnityEditor then
		if slot1 == 2 then
			slot0_1.downingright_flag = Input.GetKey(KeyCode.J)
			slot0_1.downingleft_flag = Input.GetKey(KeyCode.F)
		elseif slot1 == 1 then
			if Input.GetKey(KeyCode.J) or Input.GetKey(KeyCode.F) then
				slot0_1.downingright_flag = true
				slot0_1.downingleft_flag = true
			else
				slot0_1.downingright_flag = false
				slot0_1.downingleft_flag = false
			end
		end
	elseif slot1 == 2 then
		slot0_1.downingright_flag = slot0_1.mousedowningright_flag
		slot0_1.downingleft_flag = slot0_1.mousedowningleft_flag
	elseif slot1 == 1 then
		if slot0_1.mousedowningright_flag or slot0_1.mousedowningleft_flag then
			slot0_1.downingright_flag = true
			slot0_1.downingleft_flag = true
		else
			slot0_1.downingright_flag = false
			slot0_1.downingleft_flag = false
		end
	end

	if slot1 == 2 then
		if not slot0_1.downingleft_lastflag and slot0_1.downingleft_flag then
			slot0_1.gameNoteLeft:onKeyDown()

			slot0_1.leftDownStepTime = slot0_1.gameStepTime

			if slot0_1.rightDownStepTime and math.abs(slot0_1.leftDownStepTime - slot0_1.rightDownStepTime) < 100 then
				slot0_1.gameNoteLeft:bothDown()
				slot0_1.gameNoteRight:bothDown()
			end
		elseif slot0_1.downingleft_lastflag and not slot0_1.downingleft_flag then
			slot0_1.leftUpStepTime = slot0_1.gameStepTime

			slot0_1.gameNoteLeft:onKeyUp()

			if slot0_1.rightUpStepTime and math.abs(slot0_1.leftUpStepTime - slot0_1.rightUpStepTime) < 100 then
				slot0_1.gameNoteLeft:bothUp()
				slot0_1.gameNoteRight:bothUp()
			end
		end

		if not slot0_1.downingright_lastflag and slot0_1.downingright_flag then
			slot0_1.gameNoteRight:onKeyDown()

			slot0_1.rightDownStepTime = slot0_1.gameStepTime

			if slot0_1.leftDownStepTime and math.abs(slot0_1.leftDownStepTime - slot0_1.rightDownStepTime) < 200 then
				slot0_1.gameNoteLeft:bothDown()
				slot0_1.gameNoteRight:bothDown()
			end
		elseif slot0_1.downingright_lastflag and not slot0_1.downingright_flag then
			slot0_1.rightUpStepTime = slot0_1.gameStepTime

			slot0_1.gameNoteRight:onKeyUp()

			if slot0_1.leftUpStepTime and math.abs(slot0_1.leftUpStepTime - slot0_1.rightUpStepTime) < 200 then
				slot0_1.gameNoteLeft:bothUp()
				slot0_1.gameNoteRight:bothUp()
			end
		end
	elseif not slot0_1.downingright_lastflag and slot0_1.downingright_flag then
		slot0_1.gameNoteLeft:onKeyDown()
		slot0_1.gameNoteRight:onKeyDown()
	elseif slot0_1.downingleft_lastflag and not slot0_1.downingleft_flag then
		slot0_1.gameNoteLeft:onKeyUp()
		slot0_1.gameNoteRight:onKeyUp()
	end

	slot0_1.musicgame_lasttime = slot0_1.musicgame_nowtime or 0

	if slot0_1.criInfo then
		slot0_1.musicgame_nowtime = slot0_1:getStampTime() / 1000
	else
		slot0_1.musicgame_nowtime = 0
	end

	if slot0_1.song_Tlength and not slot0_1.scoreview_flag and long2int(slot0_1.song_Tlength) / 1000 - slot0_1.musicgame_nowtime <= 0.01666 then
		local slot2_1
		print("歌曲播放结束")
		slot0_1:pauseBgm()

		slot0_1.game_playingflag = false

		slot2_1 = function()
			slot0_1:locadScoreView()
		end

		if slot0_1.perfect_number > 0 and slot0_1.good_number == 0 and slot0_1.miss_number == 0 then
			setActive(slot0_1.fullComboEffect, true)

			if not slot0_1.gotspecialcombo_flag then
				slot0_1.score_number = slot0_1.score_number + slot0_1.specialscore_number
				slot0_1.gotspecialcombo_flag = true
			end

			LeanTween.delayedCall(go(slot0_1.fullComboEffect), 2, System.Action(function ()
				slot2_1()
			end))
		elseif (slot0_1.good_number > 0 or slot0_1.perfect_number > 0) and slot0_1.miss_number <= 0 then
			setActive(slot0_1.fullComboEffect, true)

			if not slot0_1.gotspecialcombo_flag then
				slot0_1.score_number = slot0_1.score_number + slot0_1.specialscore_number
				slot0_1.gotspecialcombo_flag = true
			end

			LeanTween.delayedCall(go(slot0_1.fullComboEffect), 2, System.Action(function ()
				slot2_1()
			end))
		else
			setActive(slot0_1.liveClearEffect, true)
			LeanTween.delayedCall(go(slot0_1.liveClearEffect), 2, System.Action(function ()
				slot2_1()
			end))
		end

		return
	end

	slot0_1.gameNoteLeft:step(slot0_1.gameStepTime)
	slot0_1.gameNoteRight:step(slot0_1.gameStepTime)
	slot0_1:scoresliderAcombo_update()

	if slot0_1.drumpFlag and not slot0_1.gameNoteLeft:loopTime() and not slot0_1.gameNoteRight:loopTime() then
		slot0_1.drumpFlag = false
		slot0_1.drupTime = Time.realtimeSinceStartup

		slot0_1:setActionSDmodel("jump")
		LeanTween.delayedCall(go(slot0_1.game_content), 1, System.Action(function ()
			slot0_1:setActionSDmodel("idol")
		end))
	end
end

slot0_0.onStateCallback = function(slot0, slot1)
	slot0:score_update(slot1)
end

slot0_0.onLongTimeCallback = function(slot0, slot1)
	if slot0.drupTime and Time.realtimeSinceStartup - slot0.drupTime < 2 then
		return
	end

	if slot1 > 0.5 then
		slot0.drumpFlag = true
	end
end

return slot0_0
