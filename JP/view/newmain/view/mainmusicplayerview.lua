local slot0_0
slot0_0 = class("MainMusicPlayerView", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MusicPlayer"
end

slot0_0.OnLoaded = function(slot0)
	slot0.rtPanel = slot0._tf:Find("panel")
	slot0.rtContainer = slot0.rtPanel:Find("view/container")
	slot0.playLoopBtn = slot0.rtContainer:Find("PlayTypeBtn")
	slot0.likeToggle = slot0.rtContainer:Find("LikeBtn")
	slot0.preBtn = slot0.rtContainer:Find("PreBtn")
	slot0.nextBtn = slot0.rtContainer:Find("NextBtn")
	slot0.btnExtend = slot0.rtPanel:Find("extend")
	slot0.btnIcon = slot0.rtContainer:Find("icon")
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.bgmMgr = pg.BgmMgr.GetInstance()

	onButton(slot0_1, slot0_1.btnExtend, function ()
		slot0_1.isOpen = not slot0_1.isOpen

		setActive(slot0_1.btnExtend:Find("on"), not slot0_1.isOpen)
		setActive(slot0_1.btnExtend:Find("off"), slot0_1.isOpen)
		LeanTween.size(slot0_1.rtPanel, Vector2(slot0_1.isOpen and 460 or 130, slot0_1.rtPanel.sizeDelta.y), 0.3)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.preBtn, function ()
		if not slot0_1.musicPlayer then
			return
		end

		slot0_1.musicPlayer:Last()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		if not slot0_1.musicPlayer then
			return
		end

		slot0_1.musicPlayer:Next()
	end, SFX_PANEL)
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
			slot0_1.musicPlayer:ChangeData({
				loopType = slot0_2
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.likeToggle, function ()
		pg.m02:sendNotification(GAME.APPRECIATE_MUSIC_LIKE, {
			musicID = pg.music_collect_config[slot0_1.musicPlayer:GetCurrentMusicId()].id,
			isAdd = slot0_1.isLike and 1 or 0
		})

		slot0_1.isLike = not slot0_1.isLike

		setActive(slot0_1.likeToggle:Find("On"), slot0_1.isLike)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnIcon, function ()
		if not slot0_1.isOpen then
			return
		end

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.COLLECTSHIP, {
			toggle = CollectionScene.MUSIC_INDEX
		})
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1)
	setActive(slot0_1.btnExtend, slot1)

	if slot1 then
		slot0_1.isOpen = false
	else
		slot0_1.isOpen = true
	end

	setActive(slot0_1.btnExtend:Find("on"), not slot0_1.isOpen)
	setActive(slot0_1.btnExtend:Find("off"), slot0_1.isOpen)
	assert(slot0_1.bgmMgr:GetNow() == "MainMusicPlayer")

	slot0_1.musicPlayer = slot0_1.bgmMgr:GetMusicPlayer()
	slot0_1.isLike = getProxy(AppreciateProxy):isLikedByMusicID(slot0_1.musicPlayer:GetCurrentMusicId())

	slot0_1:UpdatePlayerDisplay()
	slot0_1:updatePlayType()
	slot0_1.bgmMgr:RegisterMusicCallback(slot0_1.__cname, "MainMusicPlayer", {
		startCall = function (slot0)
			slot0_1.isLike = getProxy(AppreciateProxy):isLikedByMusicID(slot0_1.musicPlayer:GetCurrentMusicId())

			slot0_1:UpdatePlayerDisplay()
		end
	})
	slot0_0.super.Show(slot0_1)
end

slot0_0.UpdatePlayerDisplay = function(slot0)
	GetImageSpriteFromAtlasAsync(MusicCollectionConst.MUSIC_COVER_PATH_PREFIX .. pg.music_album[pg.music_collect_config[slot0.musicPlayer:GetCurrentMusicId()].album_id].cover, "", slot0.rtContainer:Find("icon/face"), false)
	setActive(slot0.rtContainer:Find("LikeBtn/On"), slot0.isLike)
end

slot0_0.updatePlayType = function(slot0, slot1_1)
	slot1_1 = slot1_1 or getProxy(AppreciateProxy):getMusicPlayerLoopType()

	eachChild(slot0.playLoopBtn, function (slot0, slot1)
		setActive(slot0, slot0.name == slot1_1)
	end)
end

slot0_0.OnDestroy = function(slot0)
	slot0.bgmMgr:UnregisterMusicCallback(slot0.__cname)

	slot0.bgmMgr = nil
	slot0.musicPlayer = nil
end

return slot0_0
