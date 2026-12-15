slot0 = class("MusicCollectionView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "MusicCollectionUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initPlateListPanel()
	slot0:Show()
	slot0:recoverRunData()
	slot0:tryShowTipMsgBox()
end

slot0.OnDestroy = function(slot0)
	slot0.bgmMgr:UnregisterMusicCallback(slot0.__cname)
	slot0.resLoader:Clear()
	slot0:closeAlbumListPanel(true)
end

slot0.onBackPressed = function(slot0)
	if isActive(slot0.albumListPanel) then
		slot0:closeAlbumListPanel()

		return false
	else
		return true
	end
end

slot0.initData = function(slot0)
	slot0.bgmMgr = pg.BgmMgr.GetInstance()
	slot0.appreciateProxy = getProxy(AppreciateProxy)
	slot0.albumNames = underscore.to_array(pg.music_album.all)

	table.sort(slot0.albumNames, CompareFuncs({
		function (slot0)
			return -pg.music_album[slot0].order
		end
	}))

	slot0.albumNames = underscore.map(slot0.albumNames, function (slot0)
		return pg.music_album[slot0].album_name
	end)
	slot0.plateTFList = {}
	slot0.albumTFList = {}
	slot0.likeDic = {}
	slot0.likeIds = {}
	slot0.curMidddleIndex = 1
	slot0.isPlayingAni = false
	slot0.resLoader = AutoLoader.New()
end

slot0.saveRunData = function(slot0)
	slot0.appreciateProxy:updateMusicRunData(slot0.sortValue, slot0.curMidddleIndex, slot0.likeValue)
end

slot0.recoverRunData = function(slot0_1)
	local slot1
	slot1 = slot0_1.appreciateProxy:getMusicRunData()
	slot0_1.sortValue = slot1.sortValue
	slot0_1.curMidddleIndex = slot1.middleIndex
	slot0_1.likeValue = slot1.likeValue
	slot0_1.albumSortValue = "asc"
	slot0_1.likeIds = slot0_1.appreciateProxy:getAlbumMusicList("favor")

	for slot5, slot6 in ipairs(slot0_1.likeIds) do
		slot0_1.likeDic[slot6] = true
	end

	slot0_1.lScrollPageSC.MiddleIndexOnInit = slot0_1.curMidddleIndex - 1

	slot0_1:updatePlateListPanel()

	if getProxy(AppreciateProxy):CanPlayMainMusicPlayer() then
		slot0_1:NewMusicPlayer(slot0_1.appreciateProxy:getMainPlayerAlbumName())
	else
		slot0_1:NewMusicPlayer(slot0_1.tempPlateList[slot0_1.curMidddleIndex])
	end

	slot0_1.bgmMgr:RegisterMusicCallback(slot0_1.__cname, "TempMusicPlayer", {
		startCall = function (slot0)
			if slot0_1.plateTFList[slot0_1.curMidddleIndex] then
				slot0_1:updatePlateList(slot0_1.plateTFList[slot0_1.curMidddleIndex], slot0_1.curMidddleIndex)
			end

			slot0_1:updateAlbumListPanel()
			slot0_1:updatePlayPanel(slot0)
		end,
		progressCall = function (slot0)
			if slot0_1.onDrag then
				return
			end

			slot0_1:updatePlayProgress(slot0)
		end,
		noPlayCall = function ()
			slot0_1:NewMusicPlayer(slot0_1.tempPlateList[slot0_1.curMidddleIndex])
		end
	})
	slot0_1:updateAlbumListPanel()
	slot0_1:updateLikeToggle()
	slot0_1:updatePlayType()
end

slot0.findUI = function(slot0_1)
	setLocalPosition(slot0_1._tf, Vector2.zero)

	slot0_1._tf.anchorMin = Vector2.zero
	slot0_1._tf.anchorMax = Vector2.one
	slot0_1._tf.offsetMax = Vector2.zero
	slot0_1._tf.offsetMin = Vector2.zero
	slot0_1.topPanel = slot0_1._tf:Find("TopPanel")
	slot0_1.likeFilteToggle = slot0_1.topPanel:Find("LikeBtn")

	setActive(slot0_1.likeFilteToggle, true)

	slot0_1.serchInputText = slot0_1.topPanel:Find("serch")

	setText(slot0_1.serchInputText:Find("Placeholder"), i18n("NewMusic_2"))

	slot0_1.plateListPanel = slot0_1._tf:Find("PlateList")
	slot0_1.plateTpl = slot0_1.plateListPanel:Find("Plate")

	setActive(slot0_1.plateTpl, false)
	setText(slot0_1.plateTpl:Find("list/panel/view/empty/icon/Text"), i18n("NewMusic_3"))

	slot0_1.lScrollPageSC = GetComponent(slot0_1.plateListPanel, "LScrollPage")
	slot0_1.playPanel = slot0_1._tf:Find("PLayPanel")
	slot0_1.playPanelNameText = slot0_1.playPanel:Find("NameText")
	slot0_1.likeToggle = slot0_1.playPanel:Find("LikeBtn")
	slot0_1.likeOnImg = slot0_1.likeToggle:Find("On")
	slot0_1.songImg = slot0_1.playPanel:Find("SongImg/face")
	slot0_1.pauseBtn = slot0_1.playPanel:Find("PlayingBtn")
	slot0_1.playBtn = slot0_1.playPanel:Find("StopingBtn")
	slot0_1.playDesc = slot0_1.playPanel:Find("PlayDesc")
	slot0_1.nextBtn = slot0_1.playPanel:Find("NextBtn")
	slot0_1.preBtn = slot0_1.playPanel:Find("PreBtn")
	slot0_1.playProgressBar = slot0_1.playPanel:Find("Progress")
	slot0_1.nowTimeText = slot0_1.playProgressBar:Find("NowTimeText")
	slot0_1.totalTimeText = slot0_1.playProgressBar:Find("TotalTimeText")
	slot0_1.playSliderSC = GetComponent(slot0_1.playProgressBar, "LSlider")
	slot0_1.listBtn = slot0_1.playPanel:Find("ListBtn")

	setActive(slot0_1.listBtn:Find("on"), false)
	setActive(slot0_1.listBtn:Find("off"), true)

	slot0_1.albumListPanel = slot0_1._tf:Find("AlbumListPanel")
	slot0_1.closeBtn = slot0_1.albumListPanel:Find("BG")
	slot0_1.panel = slot0_1.albumListPanel:Find("Panel")

	setText(slot0_1.panel:Find("top/name"), i18n("NewMusic_6"))

	slot0_1.albumToggle = slot0_1.panel:Find("bottom/sort_btn")
	slot0_1.albumInputText = slot0_1.panel:Find("bottom/serch")

	setText(slot0_1.albumInputText:Find("Placeholder"), i18n("NewMusic_2"))

	slot0_1.albumContainer = slot0_1.panel:Find("middle/Content")
	slot0_1.albumItemList = UIItemList.New(slot0_1.albumContainer, slot0_1.albumContainer:GetChild(0))

	slot0_1.albumItemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1.albumTFList[slot1] = slot2

			slot0_1:updateAlbumTF(slot2, slot1)
		end
	end)

	slot0_1.likeFilteOnImg = slot0_1.likeFilteToggle:Find("TextLike/On")
	slot0_1.playLoopBtn = slot0_1.playPanel:Find("PlayTypeBtn")
end

slot0.addListener = function(slot0_1)
	local slot2, slot1_1
	onButton(slot0_1, slot0_1.listBtn, function ()
		slot0_1:openAlbumListPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeAlbumListPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.albumToggle, function ()
		if slot0_1.albumSortValue == "asc" then
			slot0_1.albumSortValue = "desc"
		elseif slot0_1.albumSortValue == "desc" then
			slot0_1.albumSortValue = "asc"
		end

		slot0_1:updateAlbumListPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.likeFilteToggle, function ()
		slot0_1.likeValue = 1 - slot0_1.likeValue
		slot0_1.curMidddleIndex = 1

		slot0_1:saveRunData()
		slot0_1:updateLikeToggle()
		slot0_1:updatePlateListPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.playBtn, function ()
		if not slot0_1.musicPlayer then
			return
		end

		slot0_1.musicPlayer:Resume()
		SetActive(slot0_1.pauseBtn, true)
		SetActive(slot0_1.playBtn, false)
		setActive(slot0_1.playDesc, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.pauseBtn, function ()
		if not slot0_1.musicPlayer then
			return
		end

		slot0_1.musicPlayer:Pause()
		SetActive(slot0_1.pauseBtn, false)
		SetActive(slot0_1.playBtn, true)
		setActive(slot0_1.playDesc, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.preBtn, function ()
		if not slot0_1.musicPlayer then
			return
		end

		if slot0_1.isPlayingAni then
			return
		end

		slot0_1.musicPlayer:Last()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		if not slot0_1.musicPlayer then
			return
		end

		if slot0_1.isPlayingAni then
			return
		end

		slot0_1.musicPlayer:Next()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.likeToggle, function ()
		local slot2
		slot2 = pg.music_collect_config[slot0_1.musicPlayer:GetCurrentMusicId()].id

		pg.m02:sendNotification(GAME.APPRECIATE_MUSIC_LIKE, {
			musicID = slot2,
			isAdd = slot0_1.likeDic[slot2] and 1 or 0
		})
		slot0_1:ChangeLike(slot2)
		slot0_1:updateLikeToggle()
		setActive(slot0_1.likeOnImg, slot0_1.likeDic[slot2])
		slot0_1:updatePlateList(slot0_1.plateTFList[slot0_1.curMidddleIndex], slot0_1.curMidddleIndex)
	end, SFX_PANEL)

	slot1_1 = nil
	slot2 = slot0_1.playSliderSC

	slot2:AddPointDownFunc(function (slot0)
		if slot0_1.onDrag then
			return
		end

		slot0_1.onDrag = true
		slot1_1 = slot0_1.musicPlayer:IsPaused()

		if not slot1_1 then
			slot0_1.musicPlayer:Pause()
		end
	end)

	slot2 = slot0_1.playSliderSC

	slot2:AddPointUpFunc(function (slot0)
		if not slot0_1.onDrag then
			return
		end

		slot0_1.onDrag = false

		slot0_1.musicPlayer:SetProgress(slot0_1.playSliderSC.value)

		if not slot1_1 then
			slot0_1.musicPlayer:Resume()
		end
	end)
	onButton(slot0_1, slot0_1.playLoopBtn, function ()
		local slot0_2
		slot0_2 = getProxy(AppreciateProxy):getMusicPlayerLoopType()

		switch(slot0_2, {
			list = function ()
				slot0_2 = "random"
			end,
			random = function ()
				slot0_2 = "one"
			end,
			one = function ()
				slot0_2 = "list"
			end
		})
		pg.m02:sendNotification(GAME.APPRECIATE_CHANGE_MUSIC_PLAY_LOOP_TYPE, {
			loopType = slot0_2
		})
		slot0_1:updatePlayType(slot0_2)

		if slot0_1.musicPlayer then
			slot0_1.musicPlayer.loopType = slot0_2
		end
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.serchInputText, function (slot0)
		if slot0_1.likeValue ~= MusicCollectionConst.Filte_Like_Value then
			return
		end

		slot0_1:updatePlateList(slot0_1.plateTFList[slot0_1.curMidddleIndex], slot0_1.curMidddleIndex)
	end)
	onInputChanged(slot0_1, slot0_1.albumInputText, function (slot0)
		slot0_1:updateAlbumListPanel()
	end)
end

slot0.tryShowTipMsgBox = function(slot0_1)
	local slot2, slot3
	if slot0_1.appreciateProxy:isMusicHaveNewRes() then
		slot2 = function()
			slot0_1.lScrollPageSC:MoveToItemID(MusicCollectionConst.AutoScrollIndex - 1)
			PlayerPrefs.SetInt("musicVersion", MusicCollectionConst.Version)
			slot0_1:emit(CollectionScene.UPDATE_RED_POINT)
		end

		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			hideNo = true,
			hideClose = true,
			content = i18n("res_music_new_tip", MusicCollectionConst.NewCount),
			onYes = slot2,
			onCancel = slot2,
			onClose = slot2
		})
	end
end

slot0.initPlateListPanel = function(slot0_1)
	slot0_1.lScrollPageSC.itemInitedCallback = function(slot0, slot1)
		local slot2
		slot2 = slot0 + 1
		slot0_1.plateTFList[slot2] = slot1

		slot1:GetComponent("DftAniEvent"):SetEndEvent(function ()
			slot0_1.animCallback = nil

			existCall(slot0_1.animCallback)
		end)
		slot0_1:updatePlateTF(slot1, slot2)
	end

	slot0_1.lScrollPageSC.itemClickCallback = function(slot0, slot1)
		if slot0_1.curMidddleIndex ~= slot0 + 1 and not slot0_1.isPlayingAni then
			slot0_1:setAniState(true)
			slot0_1:closePlateAni(slot0_1.plateTFList[slot0_1.curMidddleIndex])
			slot0_1.lScrollPageSC:MoveToItemID(slot0)
		end
	end

	slot0_1.lScrollPageSC.itemPitchCallback = function(slot0, slot1)
		local slot2
		slot2 = slot0 + 1
		slot0_1.curMidddleIndex = slot2

		slot0_1:saveRunData()
		slot0_1:updatePlateList(slot1, slot2)
		slot0_1:playPlateAni(slot1, true)
	end

	slot0_1.lScrollPageSC.itemRecycleCallback = function(slot0, slot1)
		slot0_1.plateTFList[slot0 + 1] = nil
	end

	addSlip(SLIP_TYPE_HRZ, slot0_1.plateListPanel, function ()
		if slot0_1.curMidddleIndex > 1 and not slot0_1.isPlayingAni then
			slot0_1:setAniState(true)
			slot0_1.lScrollPageSC:MoveToItemID(slot0_1.curMidddleIndex - 1 - 1)
			slot0_1:closePlateAni(slot0_1.plateTFList[slot0_1.curMidddleIndex])
		end
	end, function ()
		if slot0_1.curMidddleIndex < slot0_1.lScrollPageSC.DataCount and not slot0_1.isPlayingAni then
			slot0_1:setAniState(true)
			slot0_1.lScrollPageSC:MoveToItemID(slot0_1.curMidddleIndex + 1 - 1)
			slot0_1:closePlateAni(slot0_1.plateTFList[slot0_1.curMidddleIndex])
		end
	end)
end

slot0.updatePlateListPanel = function(slot0)
	local slot1
	slot1 = slot0.likeValue == MusicCollectionConst.Filte_Like_Value

	if slot1 then
		slot0.tempPlateList = {
			"favor"
		}
	else
		slot0.tempPlateList = slot0.albumNames
	end

	setActive(slot0.serchInputText, slot1)
	setActive(slot0.listBtn, not slot1)

	slot0.lScrollPageSC.DataCount = #slot0.tempPlateList

	slot0.lScrollPageSC:Init(slot0.curMidddleIndex - 1)
end

slot0.updatePlateTF = function(slot0, slot1, slot2)
	local slot5, slot6
	slot5 = slot0.likeValue == MusicCollectionConst.Filte_Like_Value and slot0.likeIds or slot0.appreciateProxy:getAlbumMusicList(slot0.tempPlateList[slot2])
	slot6 = nil

	if #slot5 > 0 then
		slot6 = pg.music_album[pg.music_collect_config[slot5[#slot5]].album_id].cover
	end

	setText(slot1:Find("PlateImg/empty/Text"), i18n("NewMusic_7"))
	setActive(slot1:Find("PlateImg/face"), slot6)
	setActive(slot1:Find("PlateImg/empty"), not slot6)

	if slot6 then
		slot0.resLoader:LoadSprite(MusicCollectionConst.MUSIC_COVER_PATH_PREFIX .. slot6, slot6, slot1:Find("PlateImg/face"), false)
	end

	if slot2 == slot0.curMidddleIndex then
		slot0:updatePlateList(slot1, slot2)
	end
end

slot0.updatePlateList = function(slot0_1, slot1_1, slot2_1)
	local slot7, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1, slot10_1
	slot3_1 = slot0_1.likeValue == MusicCollectionConst.Filte_Like_Value
	slot4_1 = slot0_1.tempPlateList[slot2_1]

	if slot3_1 then
		slot5_1 = slot0_1.likeIds

		if not slot5_1 then
			slot5_1 = slot0_1.appreciateProxy:getAlbumMusicList(slot4_1)
		end
	end

	slot6_1 = slot1_1:Find("list")

	setText(slot6_1:Find("album_name"), slot4_1 == "favor" and i18n("NewMusic_5") or slot4_1)

	slot7 = slot0_1.appreciateProxy:getMainPlayerAlbumName() == slot4_1
	slot8_1 = slot6_1:Find("btn_home")

	setActive(slot8_1:Find("off"), not slot7)
	setActive(slot8_1:Find("on"), slot7)
	onButton(slot0_1, slot8_1, function ()
		if slot0_1.appreciateProxy:getMainPlayerAlbumName() == slot4_1 then
			pg.m02:sendNotification(GAME.APPRECIATE_CHANGE_MAIN_PLAY_ALBUM, {
				albumName = "none"
			})
			setActive(slot8_1:Find("off"), true)
			setActive(slot8_1:Find("on"), false)
		else
			pg.m02:sendNotification(GAME.APPRECIATE_CHANGE_MAIN_PLAY_ALBUM, {
				albumName = slot4_1
			})
			setActive(slot8_1:Find("off"), false)
			setActive(slot8_1:Find("on"), true)
		end

		slot0_1:updateAlbumListPanel()
	end, SFX_CONFIRM)

	slot9_1 = slot6_1:Find("panel/view/container")

	slot10_1 = function(slot0)
		local slot1_2, slot2_2, slot3_2
		slot1_2 = nil

		if not slot3_1 or slot0_1.sortValue == MusicCollectionConst.Sort_Order_Down then
			slot1_2 = underscore.to_array(slot5_1)
		elseif slot0_1.sortValue == MusicCollectionConst.Sort_Order_Up then
			slot1_2 = underscore.reverse(slot5_1)
		else
			assert(false)
		end

		slot2_2 = string.lower(getInputText(slot0_1.serchInputText))

		if slot3_1 then
			slot3_2 = underscore.filter(slot1_2, function (slot0)
				return not slot2_2 or slot2_2 == "" or string.find(string.lower(pg.music_collect_config[slot0].name), slot2_2)
			end)

			if not slot3_2 then
				slot3_2 = underscore.to_array(slot1_2)
			end
		end

		UIItemList.StaticAlign(slot9_1, slot9_1:GetChild(0), #slot3_2, function (slot0, slot1, slot2)
			local slot4
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				local slot3_3
				slot3_3 = pg.music_collect_config[slot3_2[slot1]]

				if slot3_1 and slot0_1.sortValue == MusicCollectionConst.Sort_Order_Up then
					setText(slot2:Find("mark/Text"), string.format("%02d", #slot3_2 - slot1 + 1))
				else
					setText(slot2:Find("mark/Text"), string.format("%02d", slot1))
				end

				changeToScrollText(slot2:Find("name"), slot3_3.name)
				setText(slot2:Find("time"), slot0_1:descTime(slot3_3.music_time))
				setActive(slot2:Find("line"), slot1 < #slot3_2)
				onButton(slot0_1, slot2:Find("like"), function ()
					local slot0
					slot0 = slot3_3.id

					pg.m02:sendNotification(GAME.APPRECIATE_MUSIC_LIKE, {
						musicID = slot0,
						isAdd = slot0_1.likeDic[slot0] and 1 or 0
					})
					slot0_1:ChangeLike(slot0)
					slot0_1:updateLikeToggle()
					slot0_1:updatePlateList(slot1_1, slot2_1)

					if slot0_1.musicPlayer and slot0_1.musicPlayer:GetCurrentMusicId() == slot0 then
						setActive(slot0_1.likeOnImg, slot0_1.likeDic[slot0])
					end
				end, SFX_CONFIRM)
				setActive(slot2:Find("like/off"), not slot0_1.likeDic[slot3_3.id])
				setActive(slot2:Find("like/on"), slot0_1.likeDic[slot3_3.id])

				slot4 = slot0_1.musicPlayer
				slot4 = slot4 and slot0_1.musicPlayer.albumName == slot4_1 and slot0_1.musicPlayer:GetCurrentMusicId() == slot3_3.id

				setActive(slot2:Find("mark/Text"), not slot4)
				setActive(slot2:Find("mark/icon"), slot4)
				setTextColor(slot2:Find("name/subText"), slot4 and Color.NewHex("FF596E") or Color.white)
				setTextColor(slot2:Find("time"), slot4 and Color.NewHex("FF596E") or Color.white)
				onButton(slot0_1, slot2, function ()
					slot0_1:NewMusicPlayer(slot4_1, slot1_2, slot3_3.id)
				end, SFX_CONFIRM)
			end
		end)
		setActive(slot6_1:Find("panel/view/empty"), #slot3_2 == 0)
	end

	setActive(slot6_1:Find("panel/sort"), slot3_1)

	if slot3_1 then
		local slot11_1, slot12_1
		slot11_1 = slot6_1:Find("panel/sort/bg/asc")
		slot12_1 = slot6_1:Find("panel/sort/bg/desc")

		setText(slot11_1:Find("Text"), i18n("word_asc"))
		onToggle(slot0_1, slot11_1, function (slot0)
			if slot0 then
				slot0_1.sortValue = MusicCollectionConst.Sort_Order_Up

				slot0_1:saveRunData()
				slot10_1(not slot0)
			end

			setImageAlpha(slot11_1, slot0 and 1 or 0)
			setCanvasGroupAlpha(slot11_1, slot0 and 1 or 0.3)
		end, SFX_PANEL)
		setText(slot12_1:Find("Text"), i18n("word_desc"))
		onToggle(slot0_1, slot12_1, function (slot0)
			if slot0 then
				slot0_1.sortValue = MusicCollectionConst.Sort_Order_Down

				slot0_1:saveRunData()
				slot10_1(slot0)
			end

			setImageAlpha(slot12_1, slot0 and 1 or 0)
			setCanvasGroupAlpha(slot12_1, slot0 and 1 or 0.3)
		end, SFX_PANEL)

		if slot0_1.sortValue == MusicCollectionConst.Sort_Order_Up then
			triggerToggle(slot11_1, true)
		else
			triggerToggle(slot12_1, true)
		end

		return
	end

	slot10_1(false)
end

slot0.updateAlbumListPanel = function(slot0_1)
	local slot1_1
	slot1_1 = string.lower(getInputText(slot0_1.albumInputText))
	slot0_1.tempAlbumList = underscore.filter(slot0_1.albumNames, function (slot0)
		if string.find(string.lower(slot0), slot1_1) then
			return true
		else
			return underscore.any(slot0_1.appreciateProxy:getAlbumMusicList(slot0), function (slot0)
				return string.find(string.lower(pg.music_collect_config[slot0].name), slot1_1)
			end)
		end
	end)

	slot0_1.albumItemList:align(#slot0_1.tempAlbumList)
	setActive(slot0_1.panel:Find("middle/empty"), #slot0_1.tempAlbumList == 0)
	setActive(slot0_1.albumToggle:Find("asc"), slot0_1.albumSortValue == "asc")
	setActive(slot0_1.albumToggle:Find("desc"), slot0_1.albumSortValue == "desc")
end

slot0.updateAlbumTF = function(slot0_1, slot1, slot2_1)
	local slot3, slot6
	if slot0_1.albumSortValue == "desc" then
		slot2_1 = #slot0_1.tempAlbumList + 1 - slot2_1
	end

	slot3 = slot0_1.tempAlbumList[slot2_1]

	setText(slot1:Find("index"), string.format("%02d", slot2_1))

	slot6 = pg.music_album[pg.music_collect_config[slot0_1.appreciateProxy:getAlbumMusicList(slot3)[1]].album_id].cover

	slot0_1.resLoader:LoadSprite(MusicCollectionConst.MUSIC_COVER_PATH_PREFIX .. slot6, slot6, slot1:Find("icon/face"), false)
	changeToScrollText(slot1:Find("name"), slot3)
	setActive(slot1:Find("icon/main"), slot3 == slot0_1.appreciateProxy:getMainPlayerAlbumName())
	setActive(slot1:Find("playing"), slot0_1.musicPlayer and slot0_1.musicPlayer.albumName == slot3)
	setActive(slot1:Find("line"), slot2_1 < #slot0_1.tempAlbumList)
	onButton(slot0_1, slot1, function ()
		slot0_1:closeAlbumListPanel()

		slot0_1.curMidddleIndex = slot2_1

		if slot0_1.likeValue == MusicCollectionConst.Filte_Like_Value then
			slot0_1.likeValue = MusicCollectionConst.Filte_Normal_Value

			slot0_1:updatePlateListPanel()
		else
			slot0_1.lScrollPageSC:Init(slot0_1.curMidddleIndex - 1)
		end

		slot0_1:saveRunData()
	end, SFX_PANEL)
end

slot0.updateLikeToggle = function(slot0_1)
	setActive(slot0_1.likeFilteOnImg, slot0_1.likeValue == MusicCollectionConst.Filte_Like_Value)
	setText(slot0_1.likeFilteToggle:Find("TextNum"), string.format("(%d)", underscore.reduce(underscore.keys(slot0_1.likeDic), 0, function (slot0, slot1)
		return slot0 + (slot0_1.likeDic[slot1] and 1 or 0)
	end)))
end

slot0.updatePlayPanel = function(slot0, slot1)
	slot3 = pg.music_collect_config[slot0.musicPlayer:GetCurrentMusicId()]
	slot5 = pg.music_album[slot3.album_id].cover

	slot0.resLoader:LoadSprite(MusicCollectionConst.MUSIC_COVER_PATH_PREFIX .. slot5, slot5, slot0.songImg, false)
	changeToScrollText(slot0.playPanelNameText, slot3.name)
	setActive(slot0.likeOnImg, slot0.likeDic[slot3.id])
	setActive(slot0.playBtn, false)
	setActive(slot0.playDesc, true)
	setActive(slot0.pauseBtn, true)
	setSlider(slot0.playProgressBar, 0, slot1, 0)
	setText(slot0.totalTimeText, slot0:descTime(slot1))
	setActive(slot0.nowTimeText, true)
	setActive(slot0.totalTimeText, true)
end

slot0.updatePlayType = function(slot0, slot1_1)
	slot1_1 = slot1_1 or getProxy(AppreciateProxy):getMusicPlayerLoopType()

	eachChild(slot0.playLoopBtn, function (slot0, slot1)
		setActive(slot0, slot0.name == slot1_1)
	end)
end

slot0.updatePlayProgress = function(slot0, slot1)
	slot0.playSliderSC:SetValueWithoutEvent(slot1)
	setText(slot0.nowTimeText, slot0:descTime(slot1))
end

slot0.playPlateAni = function(slot0_1, slot1, slot2, slot3, slot4)
	slot0_1:setAniState(true)
	setActive(slot1:Find("list"), true)

	slot0_1.animCallback = function()
		slot0_1:setAniState(false)
	end

	quickPlayAnimation(slot1, "anim_MusicCollectionUI_Plate_expand")
end

slot0.closePlateAni = function(slot0_1, slot1_1)
	slot0_1:setAniState(true)

	slot0_1.animCallback = function()
		setActive(slot1_1:Find("list"), false)
		slot0_1:setAniState(false)
	end

	quickPlayAnimation(slot1_1, "anim_MusicCollectionUI_Plate_retract")
end

slot0.setAniState = function(slot0, slot1)
	slot0.isPlayingAni = slot1
end

slot0.openAlbumListPanel = function(slot0)
	setActive(slot0.albumListPanel, true)
	setActive(slot0.listBtn:Find("on"), true)
	setActive(slot0.listBtn:Find("off"), false)
end

slot0.closeAlbumListPanel = function(slot0, slot1)
	setActive(slot0.albumListPanel, false)
	setActive(slot0.listBtn:Find("on"), false)
	setActive(slot0.listBtn:Find("off"), true)
end

slot0.checkupdateAlbumTF = function(slot0)
	if #slot0.albumTFList > 0 then
		slot0:updateAlbumTF(slot0.albumTFList[slot0.curMidddleIndex], slot0.curMidddleIndex)
	end
end

slot0.NewMusicPlayer = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = {
		loopType = getProxy(AppreciateProxy):getMusicPlayerLoopType(),
		albumName = slot1,
		list = slot2 or nil,
		index = slot3 and table.indexof(slot2, slot3) or nil
	}

	slot0.bgmMgr:TempPlay("TempMusicPlayer", slot4)

	slot0.musicPlayer = slot0.bgmMgr:GetMusicPlayer()
end

slot0.ChangeLike = function(slot0, slot1)
	slot0.likeDic[slot1] = not slot0.likeDic[slot1]

	if slot0.likeDic[slot1] then
		table.insert(slot0.likeIds, slot1)
	else
		table.removebyvalue(slot0.likeIds, slot1)
	end
end

slot0.tryPlayMusic = function(slot0)
	triggerButton(slot0.playBtn)
end

slot0.tryPauseMusic = function(slot0)
	triggerButton(slot0.pauseBtn)
end

slot0.descTime = function(slot0, slot1)
	local slot3, slot4, slot5
	slot2 = math.floor(slot1 / 1000)
	slot3 = math.floor(slot2 / 3600)
	slot2 = slot2 - slot3 * 3600
	slot4 = math.floor(slot2 / 60)
	slot5 = slot2 % 60

	if slot3 ~= 0 then
		return string.format("%02d:%02d:%02d", slot3, slot4, slot5)
	else
		return string.format("%02d:%02d", slot4, slot5)
	end
end

return slot0
