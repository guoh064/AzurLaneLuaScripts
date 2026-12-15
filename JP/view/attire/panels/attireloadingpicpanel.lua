local slot0_0
slot0_0 = class("AttireLoadingPicPanel", import("...base.BaseSubView"))
slot0_0.FilterMode = {
	Default = 2,
	All = 0,
	Selected = 1,
	Manga = 4,
	Gallery = 3
}

slot0_0.getUIName = function(slot0)
	return "attireloadingpicui"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initUIText()
	slot0:autoSelectPanel()
	slot0:enterEditMode(false)
end

slot0_0.Update = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0.resLoader:Clear()
end

slot0_0.initData = function(slot0)
	slot0.resLoader = AutoLoader.New()
	slot0.loadingPicProxy = getProxy(LoadingPicProxy)
	slot0.picInfoList = slot0:initPicInfoList()
	slot0.curFilterMode = slot0_0.FilterMode.All
	slot0.curPicInfoListForShow = slot0:getCurPicInfoListForShow()
	slot0.curUsedPicInfoList = slot0:getUsedPicInfoList()
	slot0.isEditMode = false
	slot0.curEditPicInfoList = {}
	slot0.isEditChanged = false
	slot0.returnCount = 0
end

slot0_0.findUI = function(slot0)
	slot0.lScrollRectSC = slot0.listTF:GetComponent("LScrollRect")

	slot0.lScrollRectSC:BeginLayout()
	slot0.lScrollRectSC:EndLayout()
end

slot0_0.addListener = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.openShowBtn, function ()
		pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, {
			diyModeOpenFlag = true,
			callback = function ()
				slot0_1:switchPanel(true, true)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeShowBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("loading_quit_tip"),
			onYes = function ()
				pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, {
					diyModeOpenFlag = false,
					callback = function ()
						slot0_1:switchPanel(false)
					end
				})
			end
		})
		pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, {
			diyModeOpenFlag = diyModeOpenFlag,
			callback = closeFunc
		})
	end, SFX_PANEL)

	slot0_1.lScrollRectSC.onReturnItem = function(slot0, slot1)
		slot0_1:checkReturnCount()
	end

	slot0_1.lScrollRectSC.onInitItem = function(slot0)
	end

	slot0_1.lScrollRectSC.onUpdateItem = function(slot0, slot1_2)
		local slot3, slot2_2
		slot2_2 = slot0_1
		slot2_2 = slot2_2:getCurPicInfoForShowByIndex(slot0 + 1)
		slot3 = slot0_1

		slot3:updatePicTpl(slot1_2, slot2_2)
		onButton(slot0_1, slot1_2, function ()
			if slot0_1.isEditMode then
				if slot0_1:isPicInfoSelected(slot2_2) then
					slot0_1:removePicInfoFromEditList(slot2_2)
				else
					slot0_1:addPicInfoToEditList(slot2_2)
				end

				slot0_1:updatePicTpl(slot1_2, slot2_2)
				slot0_1:updateCountText()
			else
				slot0_1:openPicViewLayer(slot2_2)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.openFilterBtn, function ()
		slot0_1:showFilterPanel(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeFilterBtn, function ()
		slot0_1:showFilterPanel(false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterSelectedBtn, function ()
		slot0_1.curFilterMode = slot0_0.FilterMode.Selected
		slot0_1.curPicInfoListForShow = slot0_1:getCurPicInfoListForShow()

		slot0_1:updateAllPicTplList()
		slot0_1:showFilterPanel(false)
		slot0_1:updateFilterBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterDefaultBtn, function ()
		slot0_1.curFilterMode = slot0_0.FilterMode.Default
		slot0_1.curPicInfoListForShow = slot0_1:getCurPicInfoListForShow()

		slot0_1:updateAllPicTplList()
		slot0_1:showFilterPanel(false)
		slot0_1:updateFilterBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterGalleryBtn, function ()
		slot0_1.curFilterMode = slot0_0.FilterMode.Gallery
		slot0_1.curPicInfoListForShow = slot0_1:getCurPicInfoListForShow()

		slot0_1:updateAllPicTplList()
		slot0_1:showFilterPanel(false)
		slot0_1:updateFilterBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterMangaBtn, function ()
		slot0_1.curFilterMode = slot0_0.FilterMode.Manga
		slot0_1.curPicInfoListForShow = slot0_1:getCurPicInfoListForShow()

		slot0_1:updateAllPicTplList()
		slot0_1:showFilterPanel(false)
		slot0_1:updateFilterBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterAllBtn, function ()
		slot0_1.curFilterMode = slot0_0.FilterMode.All
		slot0_1.curPicInfoListForShow = slot0_1:getCurPicInfoListForShow()

		slot0_1:updateAllPicTplList()
		slot0_1:showFilterPanel(false)
		slot0_1:updateFilterBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.editBtn, function ()
		local slot1
		if not slot0_1.isEditMode then
			slot0_1:enterEditMode(true)
		else
			local slot0_2
			slot0_2 = function()
				slot0_1:enterEditMode(false)
			end

			if slot0_1.isEditChanged then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("loading_pic_tip"),
					onYes = function ()
						slot0_2()
					end
				})
			else
				slot0_2()
			end
		end
	end)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		slot0_1.curEditPicInfoList = slot0_1:getDefaultPicInfoList()
		slot0_1.isEditChanged = true

		slot0_1:updateCurPicTplList()
		slot0_1:updateCountText()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clearBtn, function ()
		slot0_1.curEditPicInfoList = {}
		slot0_1.isEditChanged = true

		slot0_1:updateCurPicTplList()
		slot0_1:updateCountText()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2
		if #slot0_1.curEditPicInfoList == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("loading_pic_min"))

			return
		end

		slot0 = true
		slot1 = {}
		slot2 = {}

		for slot6, slot7 in ipairs(slot0_1.curEditPicInfoList) do
			if slot7.type == AppreciatePicConst.TYPE_GALLERY then
				table.insert(slot1, slot7.id)
			elseif slot7.type == AppreciatePicConst.TYPE_MANGA then
				table.insert(slot2, slot7.id)
			end
		end

		pg.m02:sendNotification(GAME.UPDATE_LOADING_PIC, {
			diyModeOpenFlag = slot0,
			galleryPicIDList = slot1,
			mangaPicIDList = slot2,
			callback = function ()
				slot0_1.isEditChanged = false
				slot0_1.curPicInfoListForShow = slot0_1:getCurPicInfoListForShow()

				slot0_1:enterEditMode(false)
				slot0_1:updateAllPicTplList()
			end
		})
	end, SFX_PANEL)

	slot1 = slot0_1.filterListTF
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetCommonEvent(function (slot0)
		if slot0.stringParameter == "OnFilterMenuPanelClose" then
			setActive(slot0_1.filterPanelTF, false)
		end
	end)
end

slot0_0.initUIText = function(slot0)
	setText(slot0.emptyTitieText, i18n("loading_title"))
	setText(slot0.emptyTipText, i18n("loading_picture_lack"))
	setText(slot0.openShowBtnText, i18n("loading_start_set"))
	setText(slot0.closeShowBtnText, i18n("loading_start_set"))
	setText(slot0.showTitieText, i18n("loading_title"))
	setText(slot0.countTipText, i18n("loading_pic_chosen"))
	setText(slot0.emptyViewTipText, i18n("loading_chosen_blank"))
end

slot0_0.autoSelectPanel = function(slot0)
	if slot0.loadingPicProxy:getDiyModeOpenFlag() then
		slot0:switchPanel(true)
	else
		slot0:switchPanel(false)
	end
end

slot0_0.switchPanel = function(slot0, slot1, slot2)
	if not slot1 then
		setActive(slot0.emptyPanelTF, true)
		setActive(slot0.showPanelTF, false)
		quickPlayAnimation(slot0._tf, "anim_AttireLoadingPicUI_not_select")
	elseif slot1 and slot2 then
		setActive(slot0.emptyPanelTF, true)
		setActive(slot0.showPanelTF, true)
		quickPlayAnimation(slot0._tf, "anim_AttireLoadingPicUI_open")
	elseif slot1 then
		setActive(slot0.emptyPanelTF, false)
		setActive(slot0.showPanelTF, true)
		quickPlayAnimation(slot0._tf, "anim_AttireLoadingPicUI_select")
	end

	if slot1 then
		slot0:updateCountText()
		slot0:updateAllPicTplList()
		slot0:updateFilterBtn()
	end
end

slot0_0.updateCountText = function(slot0)
	slot1 = nil

	setText(slot0.countNumText, string.format("%d/%d", #((not slot0.isEditMode or slot0.curEditPicInfoList) and slot0.curUsedPicInfoList), AppreciatePicConst.MAX_COUNT))
end

slot0_0.updateAllPicTplList = function(slot0)
	slot0.resLoader:Clear()
	setActive(slot0.emptyViewTF, #slot0.curPicInfoListForShow == 0)
	setActive(slot0.scrollViewTF, #slot0.curPicInfoListForShow > 0)

	if #slot0.curPicInfoListForShow > 0 then
		slot0.lScrollRectSC:SetTotalCount(#slot0.curPicInfoListForShow)
	end
end

slot0_0.enterEditMode = function(slot0, slot1)
	slot0.isEditMode = slot1

	if slot1 then
		slot0.curEditPicInfoList = Clone(slot0.curUsedPicInfoList)
	else
		slot0.curEditPicInfoList = {}
		slot0.curUsedPicInfoList = slot0:getUsedPicInfoList()
	end

	slot0.isEditChanged = false

	setActive(slot0.clearBtn, slot1)
	setActive(slot0.confirmBtn, slot1)
	setActive(slot0.resetBtn, slot1)
	slot0:updateCurPicTplList()
	slot0:updateCountText()
end

slot0_0.updatePicTpl = function(slot0, slot1, slot2)
	slot0:updatePicTplForImg(slot1, slot2)
	slot0:updatePicTplForTag(slot1, slot2)
	slot0:updatePicTplForSelect(slot1, slot2)
end

slot0_0.updatePicTplForImg = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = findTF(slot1, "Pic/Gallery")
	slot4 = findTF(slot1, "Pic/Manga/Image")

	setActive(slot3, slot2.type == AppreciatePicConst.TYPE_GALLERY)
	setActive(slot4, slot2.type == AppreciatePicConst.TYPE_MANGA)

	if slot2.type == AppreciatePicConst.TYPE_GALLERY then
		slot0:setImage(slot3, slot2)
		setActive(findTF(slot1, "Pic/Gallery"), true)
		setActive(findTF(slot1, "Pic/Manga"), false)
	elseif slot2.type == AppreciatePicConst.TYPE_MANGA then
		slot0:setImage(slot4, slot2)
		setActive(findTF(slot1, "Pic/Gallery"), false)
		setActive(findTF(slot1, "Pic/Manga"), true)
	end
end

slot0_0.updatePicTplForTag = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = findTF(slot1, "Tag/Used")
	slot4 = findTF(slot1, "Tag/New")

	if slot0.isEditMode then
		setActive(slot3, slot0:isPicInfoSelected(slot2))
	else
		setActive(slot3, slot0:isPicInfoUsed(slot2))
	end

	if isActive(slot3) then
		setActive(slot4, false)
	else
		setActive(slot4, slot0:isNewPicInfo(slot2))
	end
end

slot0_0.updatePicTplForSelect = function(slot0, slot1, slot2)
	local slot3
	slot3 = findTF(slot1, "Pic/Selected")

	if slot0.isEditMode then
		setActive(slot3, slot0:isPicInfoSelected(slot2))
	else
		setActive(slot3, slot0:isPicInfoUsed(slot2))
	end
end

slot0_0.setImage = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot2.path
	slot4 = GetFileName(slot3)
	slot5 = GetComponent(slot1, typeof(Image)).sprite

	if not IsNil(slot5) then
		if string.lower(slot5.name) ~= string.lower(slot4) then
			slot0.resLoader:LoadSprite(slot3, slot4, slot1, false)
		end
	else
		slot0.resLoader:LoadSprite(slot3, slot4, slot1, false)
	end
end

slot0_0.showFilterPanel = function(slot0, slot1)
	setActive(slot0.filterPanelTF, true)

	if slot1 then
		quickPlayAnimation(slot0.filterListTF, "anim_FilterMenuPanel_open")
	else
		quickPlayAnimation(slot0.filterListTF, "anim_FilterMenuPanel_close")
	end
end

slot0_0.openPicViewLayer = function(slot0_1, slot1)
	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = AppreciatePicViewMediator,
		viewComponent = AppreciatePicViewLayer,
		data = {
			curPicInfo = slot1,
			picInfoList = slot0_1.curPicInfoListForShow
		},
		onRemoved = function ()
			slot0_1.curUsedPicInfoList = slot0_1:getUsedPicInfoList()

			slot0_1:updateCurPicTplList()
			slot0_1:updateCountText()
		end
	}))
end

slot0_0.updateCurPicTplList = function(slot0)
	local slot5, slot6
	for slot4 = 1, slot0.listTF.childCount do
		slot5 = slot0.listTF:GetChild(slot4 - 1)
		slot6 = go(slot5).name

		if slot6 ~= "-1" then
			slot0:updatePicTpl(slot5, slot0:getCurPicInfoForShowByIndex(tonumber(slot6) + 1))
		end
	end
end

slot0_0.checkReturnCount = function(slot0)
end

slot0_0.updateFilterBtn = function(slot0)
	local slot2, slot3, slot4, slot5
	slot2 = findTF(slot0.openFilterBtn, "Default")
	slot3 = findTF(slot0.openFilterBtn, "Gallery")
	slot4 = findTF(slot0.openFilterBtn, "Manga")
	slot5 = findTF(slot0.openFilterBtn, "Selected")

	setActive(findTF(slot0.openFilterBtn, "ALL"), slot0.curFilterMode == slot0_0.FilterMode.All)
	setActive(slot2, slot0.curFilterMode == slot0_0.FilterMode.Default)
	setActive(slot3, slot0.curFilterMode == slot0_0.FilterMode.Gallery)
	setActive(slot4, slot0.curFilterMode == slot0_0.FilterMode.Manga)
	setActive(slot5, slot0.curFilterMode == slot0_0.FilterMode.Selected)
end

slot0_0.initPicInfoList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(pg.gallery_config.all) do
		if checkABExist(GalleryConst.GetGalleryPicPathByID(slot6)) and GalleryConst.isUnlocked(slot6) then
			table.insert(slot1, AppreciatePicConst.createPicInfo(AppreciatePicConst.TYPE_GALLERY, slot6))
		end
	end

	for slot5, slot6 in ipairs(pg.cartoon.all) do
		if checkABExist(MangaConst.GetMangaPicPathByID(slot6)) then
			table.insert(slot1, AppreciatePicConst.createPicInfo(AppreciatePicConst.TYPE_MANGA, slot6))
		end
	end

	return slot1
end

slot0_0.getUsedPicInfoList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.picInfoList) do
		if slot0:isPicInfoUsed(slot6) then
			table.insert(slot1, slot6)
		end
	end

	slot0.curUsedPicInfoList = slot1

	return slot1
end

slot0_0.isPicInfoUsed = function(slot0, slot1)
	return AppreciatePicConst.isUsedPicInfo(slot1)
end

slot0_0.isNewPicInfo = function(slot0, slot1)
	return AppreciatePicConst.isNewPicInfo(slot1)
end

slot0_0.isDefaultPicInfo = function(slot0, slot1)
	local slot3, slot4
	slot4 = AppreciatePicConst.getDefaultGalleryPicIDList()
	slot3 = table.contains(slot4, slot1.id)

	return slot0:isGalleryPic(slot1) and slot3
end

slot0_0.isGalleryPic = function(slot0, slot1)
	return slot1.type == AppreciatePicConst.TYPE_GALLERY
end

slot0_0.isMangaPic = function(slot0, slot1)
	return slot1.type == AppreciatePicConst.TYPE_MANGA
end

slot0_0.getPicInfoTypeSortWeight = function(slot0, slot1)
	if slot0:isGalleryPic(slot1) and not slot0:isDefaultPicInfo(slot1) then
		return 3
	elseif slot0:isDefaultPicInfo(slot1) then
		return 2
	elseif slot0:isMangaPic(slot1) then
		return 1
	end

	return 0
end

slot0_0.isPicInfoSelected = function(slot0, slot1)
	slot2 = nil
	slot2 = (not slot0.isEditMode or slot0.curEditPicInfoList) and slot0.curUsedPicInfoList

	for slot6, slot7 in ipairs(slot2) do
		if slot7.id == slot1.id and slot7.type == slot1.type then
			return true
		end
	end

	return false
end

slot0_0.sortPicInfoList = function(slot0_1, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6
		slot2 = slot0_1:isNewPicInfo(slot0)
		slot3 = slot0_1:isNewPicInfo(slot1)

		if slot2 ~= slot3 then
			return slot2
		end

		slot4 = slot0_1:getPicInfoTypeSortWeight(slot0)
		slot5 = slot0_1:getPicInfoTypeSortWeight(slot1)

		if slot2 and slot3 then
			if slot4 ~= slot5 then
				return slot5 < slot4
			end

			return slot1.id < slot0.id
		end

		slot6 = slot0_1:isPicInfoUsed(slot0)

		if slot6 ~= slot0_1:isPicInfoUsed(slot1) then
			return slot6
		end

		if slot4 ~= slot5 then
			return slot5 < slot4
		end

		return slot1.id < slot0.id
	end)

	return slot1
end

slot0_0.getCurPicInfoListForShow = function(slot0)
	local slot1, slot2
	slot1 = {}

	if slot0.curFilterMode == slot0_0.FilterMode.All then
		slot1 = Clone(slot0.picInfoList)
	elseif slot0.curFilterMode == slot0_0.FilterMode.Selected then
		for slot5, slot6 in ipairs(slot0.picInfoList) do
			if slot0:isPicInfoSelected(slot6) then
				table.insert(slot1, slot6)
			end
		end
	elseif slot0.curFilterMode == slot0_0.FilterMode.Gallery then
		slot2 = AppreciatePicConst.getOldLoadingPicIDList()

		for slot6, slot7 in ipairs(slot0.picInfoList) do
			if slot0:isGalleryPic(slot7) and not table.contains(slot2, slot7.id) then
				table.insert(slot1, slot7)
			end
		end
	elseif slot0.curFilterMode == slot0_0.FilterMode.Manga then
		for slot5, slot6 in ipairs(slot0.picInfoList) do
			if slot0:isMangaPic(slot6) then
				table.insert(slot1, slot6)
			end
		end
	elseif slot0.curFilterMode == slot0_0.FilterMode.Default then
		slot2 = AppreciatePicConst.getOldLoadingPicIDList()

		for slot6, slot7 in ipairs(slot0.picInfoList) do
			if slot0:isGalleryPic(slot7) and table.contains(slot2, slot7.id) then
				table.insert(slot1, slot7)
			end
		end
	end

	slot1 = slot0:sortPicInfoList(slot1)
	slot0.curPicInfoListForShow = slot1

	return slot1
end

slot0_0.getDefaultPicInfoList = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(AppreciatePicConst.getDefaultGalleryPicIDList()) do
		if checkABExist(GalleryConst.GetGalleryPicPathByID(slot7)) then
			table.insert(slot2, AppreciatePicConst.createPicInfo(AppreciatePicConst.TYPE_GALLERY, slot7))
		end
	end

	return slot2
end

slot0_0.getCurPicInfoForShowByIndex = function(slot0, slot1)
	return slot0.curPicInfoListForShow[slot1]
end

slot0_0.getPicInfoIndexInShowList = function(slot0, slot1)
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.curPicInfoListForShow) do
		if slot7.id == slot1.id and slot7.type == slot1.type then
			return slot6
		end
	end

	return 0
end

slot0_0.removePicInfoFromEditList = function(slot0, slot1)
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.curEditPicInfoList) do
		if slot7.id == slot1.id and slot7.type == slot1.type then
			table.remove(slot0.curEditPicInfoList, slot6)

			break
		end
	end

	slot0.isEditChanged = true
end

slot0_0.addPicInfoToEditList = function(slot0, slot1)
	if AppreciatePicConst.MAX_COUNT <= #slot0.curEditPicInfoList then
		pg.TipsMgr.GetInstance():ShowTips(i18n("loading_pic_max"))

		return
	end

	table.insert(slot0.curEditPicInfoList, slot1)

	slot0.isEditChanged = true
end

return slot0_0
