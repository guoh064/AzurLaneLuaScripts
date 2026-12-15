slot0 = class("MangaFullScreenLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "MangaViewUI"
end

slot0.init = function(slot0)
	slot0:findUI()
	slot0:initData()
	slot0:addListener()
end

slot0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:readManga()
	slot0:updatePicImg()
	slot0:updateLikeBtn()
	slot0:updateLoadingBtn()
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0.resLoader:Clear()

	if slot0.contextData.mangaContext then
		slot0.contextData.mangaContext:updateToMangaID(slot0.mangaIDLIst[slot0.curMangaIndex])
	end
end

slot0.onBackPressed = function(slot0)
	if not slot0.isShowing then
		slot0:closeView()
	end
end

slot0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.picImg = slot0._tf:Find("Manga/Pic")
	slot0.indexText = slot0._tf:Find("Manga/Index")
	slot0.preBtn = slot0._tf:Find("LeftBtn")
	slot0.rightBtn = slot0._tf:Find("RightBtn")
	slot0.tipText = slot0._tf:Find("Tip")
	slot0.likeOnBtn = slot0._tf:Find("Manga/LikeOn")
	slot0.likeOffBtn = slot0._tf:Find("Manga/LikeOff")
	slot0.addLoadingBtn = slot0._tf:Find("Manga/LoadingBtn/Off")
	slot0.removeLoadingBtn = slot0._tf:Find("Manga/LoadingBtn/On")

	setText(slot0.tipText, i18n("world_collection_back"))
end

slot0.initData = function(slot0)
	slot0.resLoader = AutoLoader.New()
	slot0.curMangaIndex = slot0.contextData.mangaIndex
	slot0.mangaIDLIst = slot0.contextData.mangaIDLIst
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		if not slot0_1.isShowing then
			slot0_1:closeView()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.preBtn, function ()
		if slot0_1.curMangaIndex > 1 then
			slot0_1.curMangaIndex = slot0_1.curMangaIndex - 1

			slot0_1:readManga()
			slot0_1:updatePicImg()
			slot0_1:updateLikeBtn()
			slot0_1:updateLoadingBtn()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rightBtn, function ()
		if slot0_1.curMangaIndex < #slot0_1.mangaIDLIst then
			slot0_1.curMangaIndex = slot0_1.curMangaIndex + 1

			slot0_1:readManga()
			slot0_1:updatePicImg()
			slot0_1:updateLikeBtn()
			slot0_1:updateLoadingBtn()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.likeOnBtn, function ()
		pg.m02:sendNotification(GAME.APPRECIATE_MANGA_LIKE, {
			mangaID = slot0_1.mangaIDLIst[slot0_1.curMangaIndex],
			action = MangaConst.CANCEL_MANGA_LIKE
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.likeOffBtn, function ()
		pg.m02:sendNotification(GAME.APPRECIATE_MANGA_LIKE, {
			mangaID = slot0_1.mangaIDLIst[slot0_1.curMangaIndex],
			action = MangaConst.SET_MANGA_LIKE
		})
	end, SFX_PANEL)
	addSlip(SLIP_TYPE_HRZ, slot0_1.picImg, function ()
		triggerButton(slot0_1.preBtn)
	end, function ()
		triggerButton(slot0_1.rightBtn)
	end)
	addSlip(SLIP_TYPE_HRZ, slot0_1.bg, function ()
		triggerButton(slot0_1.preBtn)
	end, function ()
		triggerButton(slot0_1.rightBtn)
	end)
	onButton(slot0_1, slot0_1.addLoadingBtn, function ()
		slot0_1:addLoadingPic(slot0_1.mangaIDLIst[slot0_1.curMangaIndex])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.removeLoadingBtn, function ()
		slot0_1:removeLoadingPic(slot0_1.mangaIDLIst[slot0_1.curMangaIndex])
	end, SFX_PANEL)
end

slot0.updatePicImg = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = slot0_1.mangaIDLIst[slot0_1.curMangaIndex]
	slot2 = pg.cartoon[slot1].resource

	slot0_1.resLoader:LoadSprite(MangaConst.MANGA_PATH_PREFIX .. slot2, slot2, slot0_1.picImg, false)

	slot4 = nil

	setText(slot0_1.indexText, slot0_1.contextData.isShowingNotRead and "#" .. pg.cartoon[slot1].cartoon_id or "#" .. pg.cartoon[slot1].cartoon_id .. "/" .. #slot0_1.mangaIDLIst)

	slot0_1.isShowing = true

	slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.picImg), 0, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		setImageAlpha(slot0_1.picImg, slot0)
	end)):setOnComplete(System.Action(function ()
		slot0_1.isShowing = false

		setImageAlpha(slot0_1.picImg, 1)
	end))
	setActive(slot0_1.preBtn, slot0_1.curMangaIndex > 1)
	setActive(slot0_1.rightBtn, slot0_1.curMangaIndex < #slot0_1.mangaIDLIst)
end

slot0.updateLikeBtn = function(slot0)
	slot2 = MangaConst.isMangaLikeByID(slot0.mangaIDLIst[slot0.curMangaIndex])

	setActive(slot0.likeOnBtn, slot2)
	setActive(slot0.likeOffBtn, not slot2)
end

slot0.updateLoadingBtn = function(slot0)
	slot2 = slot0:isPicUsed(slot0.mangaIDLIst[slot0.curMangaIndex])

	setActive(slot0.addLoadingBtn, not slot2)
	setActive(slot0.removeLoadingBtn, slot2)
end

slot0.readManga = function(slot0)
	local slot1
	slot1 = slot0.mangaIDLIst[slot0.curMangaIndex]

	if not MangaConst.isMangaEverReadByID(slot1) then
		pg.m02:sendNotification(GAME.APPRECIATE_MANGA_READ, {
			mangaID = slot1
		})
	end
end

slot0.isPicUsed = function(slot0, slot1)
	return table.contains(getProxy(LoadingPicProxy):getMangaPicIDList(true), slot1)
end

slot0.removeLoadingPic = function(slot0, slot1)
	local slot3
	slot2 = {}
	slot3 = getProxy(LoadingPicProxy):getMangaPicIDList()

	for slot7, slot8 in ipairs(slot3) do
		if slot8 == slot1 then
			table.remove(slot3, slot7)

			break
		end
	end

	slot2.mangaPicIDList = slot3

	pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, slot2)
end

slot0.addLoadingPic = function(slot0, slot1)
	if slot0:isPicUsed(slot1) then
		warning("already used.", slot1)

		return
	end

	slot3 = getProxy(LoadingPicProxy):getMangaPicIDList()

	table.insert(slot3, slot1)
	pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, {
		mangaPicIDList = slot3
	})
end

return slot0
