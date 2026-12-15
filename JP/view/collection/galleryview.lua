local slot0_0
slot0_0 = class("GalleryView", import("..base.BaseSubView"))
slot0_0.GalleryPicGroupName = "GALLERY_PIC"

slot0_0.getUIName = function(slot0)
	return "GalleryUI"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()

	slot0.galleryScrollView = GalleryScrollView.New(slot0.scrollPanel, slot0)
	slot0.galleryGridView = GalleryGridView.New(slot0.gridPanel, slot0)

	slot0:Show()
	slot0:refreshPicInfoList()
	slot0:tryShowTipMsgBox()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.galleryScrollView then
		slot0.galleryScrollView:dispose()

		slot0.galleryScrollView = nil
	end

	if slot0.galleryGridView then
		slot0.galleryGridView:dispose()

		slot0.galleryGridView = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	return true
end

slot0_0.initData = function(slot0)
	slot0.appreciateProxy = getProxy(AppreciateProxy)

	slot0.appreciateProxy:checkPicFileState()

	slot0.picInfoListForShow = {}
	slot0.isDownloading = false
	slot0.downloadCount = 0
	slot0.downloadTotal = 0
	slot0.downloadFailed = false
	slot0.hasMissingGalleryPic = false
	slot0.hasExistingGalleryPic = false
	slot0.curViewMode = "scroll"
	slot0.curPicLikeValue = GalleryConst.Filte_Normal_Value
	slot0.curPicSetValue = GalleryConst.Filte_Set_Normal_Value
	slot0.curPicSortValue = GalleryConst.Sort_Order_Up
end

slot0_0.findUI = function(slot0)
	setLocalPosition(slot0._tf, Vector2.zero)

	slot0._tf.anchorMin = Vector2.zero
	slot0._tf.anchorMax = Vector2.one
	slot0._tf.offsetMax = Vector2.zero
	slot0._tf.offsetMin = Vector2.zero
	slot0.topPanel = slot0._tf:Find("TopPanel")
	slot0.setFilterToggle = slot0.topPanel:Find("List/SetFilterBtn")

	setText(slot0.setFilterToggle:Find("TextLikeOff"), i18n("loading_pic_btn"))
	setText(slot0.setFilterToggle:Find("TextLikeOn"), i18n("loading_pic_btn"))
	setActive(slot0.setFilterToggle, true)
	setActive(slot0.topPanel:Find("List/TimeFilterBtn"), false)

	slot0.likeFilterToggle = slot0.topPanel:Find("List/LikeFilterBtn")

	setActive(slot0.likeFilterToggle, true)

	slot0.likeNumText = slot0.likeFilterToggle:Find("TextNum")

	setActive(slot0.likeNumText, false)

	slot0.orderToggle = slot0.topPanel:Find("List/OrderBtn")
	slot0.resRepaireBtn = slot0.topPanel:Find("List/RepaireBtn")
	slot0.switchToGridBtn = slot0.topPanel:Find("SwitchToGridBtn")
	slot0.switchToScrollBtn = slot0.topPanel:Find("SwitchToScrollBtn")
	slot0.scrollPanel = slot0._tf:Find("Scroll")
	slot0.gridPanel = slot0._tf:Find("Grid")
	slot0.emptyPanel = slot0._tf:Find("EmptyPanel")
	slot0.updatePanel = slot0._tf:Find("UpdatePanel")
end

slot0_0.addListener = function(slot0_1)
	onToggle(slot0_1, slot0_1.orderToggle, function (slot0)
		if slot0 == true then
			slot0_1.curPicSortValue = GalleryConst.Sort_Order_Down
		else
			slot0_1.curPicSortValue = GalleryConst.Sort_Order_Up
		end

		slot0_1:refreshPicInfoList(true)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.likeFilterToggle, function (slot0)
		if slot0 == true then
			slot0_1.curPicLikeValue = GalleryConst.Filte_Like_Value
		else
			slot0_1.curPicLikeValue = GalleryConst.Filte_Normal_Value
		end

		slot0_1:refreshPicInfoList(true)
	end)
	onToggle(slot0_1, slot0_1.setFilterToggle, function (slot0)
		if slot0 == true then
			slot0_1.curPicSetValue = GalleryConst.Filte_Set_Value
		else
			slot0_1.curPicSetValue = GalleryConst.Filte_Set_Normal_Value
		end

		slot0_1:refreshPicInfoList(true)
	end)
	onButton(slot0_1, slot0_1.resRepaireBtn, function ()
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideYes = true,
			content = i18n("resource_verify_warn"),
			custom = {
				{
					text = i18n("msgbox_repair"),
					onCallback = function ()
						if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-pic.csv") then
							BundleWizard.Inst:GetGroupMgr(slot0_0.GalleryPicGroupName):StartVerifyForLua()
						else
							pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
						end
					end
				}
			}
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchToGridBtn, function ()
		slot0_1:switchViewMode("grid")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchToScrollBtn, function ()
		slot0_1:switchViewMode("scroll")
	end, SFX_PANEL)
end

slot0_0.refreshPicInfoList = function(slot0)
	slot0:filterPicInfoList()
	slot0:updateViewDisplay()
end

slot0_0.switchViewMode = function(slot0, slot1)
	if slot0.curViewMode == slot1 then
		return
	end

	slot0.curViewMode = slot1

	slot0:resetActiveViewState()
	slot0:updateViewDisplay()
end

slot0_0.resetActiveViewState = function(slot0)
	if slot0.curViewMode == "scroll" and slot0.galleryScrollView then
		slot0.galleryScrollView:resetMiddleDataIndex()
	end
end

slot0_0.updateViewDisplay = function(slot0)
	local slot1, slot2, slot3, slot4
	slot2 = 0
	slot1 = #slot0.picInfoListForShow <= slot2

	if slot1 then
		if not slot0.hasExistingGalleryPic then
			slot2 = slot0.hasMissingGalleryPic

			if slot2 then
				slot2 = slot0:isNeedShowDownBtn()
			end
		else
			slot2 = false
		end
	end

	slot3 = slot0.curViewMode == "scroll"
	slot4 = slot0.curViewMode == "grid"

	setActive(slot0.emptyPanel, slot1 and not slot2)
	setActive(slot0.updatePanel, slot2)
	setActive(slot0.scrollPanel, not slot1 and not slot2 and slot3)
	setActive(slot0.gridPanel, not slot1 and not slot2 and slot4)
	setActive(slot0.switchToGridBtn, slot3)
	setActive(slot0.switchToScrollBtn, slot4)

	if slot2 then
		slot0:initDownBtnPanel()
	elseif not slot1 then
		if slot4 then
			slot0.galleryGridView:refresh(slot0.picInfoListForShow)
		else
			slot0.galleryScrollView:refresh(slot0.picInfoListForShow)
		end
	end
end

slot0_0.initDownBtnPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1.updatePanel:Find("Btn")
	slot2 = slot1:Find("Text")
	slot3 = slot0_1.updatePanel:Find("Progress")

	setActive(slot1, not slot0_1.isDownloading)
	setActive(slot3, slot0_1.isDownloading)

	if slot0_1.downloadFailed then
		setText(slot2, i18n("word_manga_updatefailure"))
	elseif slot0_1.isDownloading then
		slot4, slot5 = slot0_1:getGalleryDownloadProgress()

		setText(slot2, i18n("word_manga_updating", slot4, slot5))
	else
		setText(slot2, i18n("word_manga_checktoupdate"))
	end

	onButton(slot0_1, slot1, function ()
		slot0_1:showDownloadMsgBox()
	end, SFX_PANEL)
end

slot0_0.isGalleryDownloading = function(slot0)
	return slot0.isDownloading
end

slot0_0.isGalleryDownloadFailed = function(slot0)
	return slot0.downloadFailed
end

slot0_0.getGalleryDownloadProgress = function(slot0)
	return slot0.downloadCount, slot0.downloadTotal
end

slot0_0.refreshDownloadStateViews = function(slot0)
	if slot0.galleryScrollView then
		slot0.galleryScrollView:updateEmptyCardDownloadStateList()
	end

	if slot0.galleryGridView then
		slot0.galleryGridView:updateEmptyCardDownloadStateList()
	end

	if slot0.updatePanel and isActive(slot0.updatePanel) then
		slot0:initDownBtnPanel()
	end
end

slot0_0.showDownloadMsgBox = function(slot0_1)
	local slot2, slot3
	slot2 = HashUtil.BytesToString(GroupHelper.GetGroupSize(slot0_0.GalleryPicGroupName))
	slot3 = pg.MsgboxMgr.GetInstance()

	slot3:ShowMsgBox({
		type = MSGBOX_TYPE_NORMAL,
		content = string.format(i18n("group_download_tip", slot2)),
		onYes = function ()
			slot0_1:startDownloadGroup()
		end
	})
end

slot0_0.startDownloadGroup = function(slot0_1)
	local slot1, slot5, slot6, slot7
	if slot0_1.isDownloading or slot0_1.exited then
		return
	end

	slot0_1.isDownloading = true
	slot0_1.downloadFailed = false
	slot0_1.downloadCount = 0
	slot0_1.downloadTotal = 0

	slot0_1:refreshDownloadStateViews()

	slot1 = {
		slot0_0.GalleryPicGroupName
	}
	slot5 = BundleWizardUpdater.Inst
	slot6 = BundleWizardUpdater.Inst
	slot7 = BundleWizardUpdater.Inst

	slot7:StartUpdate(slot6:CreateListInfo(table.concat(slot1, "_"), slot5:GetFileList(slot1), nil, function (slot0, slot1)
		slot0_1:onDownloadFinish(slot0, slot1)
	end, function (slot0, slot1, slot2)
		slot0_1:onDownloadProgress(slot0, slot1, slot2)
	end))
end

slot0_0.onDownloadProgress = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot0.exited then
		return
	end

	slot4 = (slot1 or 0) + (slot2 or 0)
	slot0.downloadCount = slot4
	slot0.downloadTotal = slot3 or 0

	slot0:refreshDownloadStateViews()
end

slot0_0.onDownloadFinish = function(slot0, slot1, slot2)
	slot0.isDownloading = false
	slot0.downloadFailed = not slot1

	if slot0.exited then
		return
	end

	if slot1 then
		slot0.downloadCount = slot0.downloadTotal

		slot0.appreciateProxy:checkPicFileState()
		slot0:refreshDownloadStateViews()
		slot0:refreshPicInfoList()
	else
		slot0:refreshDownloadStateViews()
		slot0:showDownloadRetryMsgBox(slot2)
	end
end

slot0_0.showDownloadRetryMsgBox = function(slot0_1, slot1)
	local slot2, slot4
	if slot1 then
		warning("gallery download failed:", tostring(slot1))
	end

	slot2 = function()
		if not slot0_1.exited then
			slot0_1.downloadFailed = false
			slot0_1.downloadCount = 0
			slot0_1.downloadTotal = 0

			slot0_1:refreshDownloadStateViews()
		end
	end

	slot4 = pg.MsgboxMgr.GetInstance()

	slot4:ShowMsgBox({
		type = MSGBOX_TYPE_NORMAL,
		content = i18n("file_down_mgr_error", "", tostring(slot1 or "")),
		onYes = function ()
			if not slot0_1.exited then
				slot0_1:startDownloadGroup()
			end
		end,
		onNo = slot2,
		onClose = slot2
	})
end

slot0_0.tryShowTipMsgBox = function(slot0_1)
	local slot2, slot3
	if slot0_1.appreciateProxy:isGalleryHaveNewRes() then
		slot2 = function()
			PlayerPrefs.SetInt("galleryVersion", GalleryConst.Version)
			slot0_1:emit(CollectionScene.UPDATE_RED_POINT)
		end

		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			hideNo = true,
			hideClose = true,
			content = i18n("res_pic_new_tip", GalleryConst.NewCount),
			onYes = slot2,
			onCancel = slot2,
			onClose = slot2
		})
	end
end

slot0_0.getPicInfoForShowByIndex = function(slot0, slot1)
	local slot2
	slot2 = slot0.picInfoListForShow[slot1]

	if slot2 then
		return slot2
	elseif slot2 == false then
		return false
	else
		assert(false, "不存在的Index:" .. tostring(slot1))
	end
end

slot0_0.sortPicInfoListForShow = function(slot0)
	local slot1_1
	slot1_1 = slot0.curPicSortValue == GalleryConst.Sort_Order_Up

	table.sort(slot0.picInfoListForShow, function (slot0, slot1)
		local slot2, slot3
		slot2 = GalleryConst.isUnlocked(slot0.id)
		slot3 = GalleryConst.isUnlocked(slot1.id)

		if slot2 ~= slot3 then
			if slot1_1 then
				return slot2
			else
				return slot3
			end
		end

		if slot0.id == slot1.id then
			return false
		end

		if slot1_1 then
			return slot0.id < slot1.id
		else
			return slot1.id < slot0.id
		end
	end)
end

slot0_0.filterPicInfoForShow = function(slot0)
	local slot1
	slot1 = {}
	slot0.hasMissingGalleryPic = false

	for slot5, slot6 in ipairs(pg.gallery_config.all) do
		if not GalleryConst.isHidden(slot6) then
			slot7 = GalleryConst.isUnlocked(slot6)

			if slot0.appreciateProxy:getPicExistStateByID(slot6) or not slot7 then
				slot1[#slot1 + 1] = AppreciatePicConst.createPicInfo(AppreciatePicConst.TYPE_GALLERY, slot6)
			else
				slot0.hasMissingGalleryPic = true
			end
		end
	end

	slot0.hasExistingGalleryPic = #slot1 > 0

	return slot1
end

slot0_0.filterPicInfoForShowByLike = function(slot0)
	local slot2
	if slot0.curPicLikeValue == GalleryConst.Filte_Normal_Value then
		return slot0.picInfoListForShow
	end

	slot2 = {}

	for slot6, slot7 in ipairs(slot0.picInfoListForShow) do
		if GalleryConst.isGalleryLikeByID(slot7.id) then
			slot2[#slot2 + 1] = slot7
		end
	end

	return slot2
end

slot0_0.filterPicInfoForShowBySet = function(slot0)
	local slot2
	if slot0.curPicSetValue == GalleryConst.Filte_Set_Normal_Value then
		return slot0.picInfoListForShow
	end

	slot2 = {}
	slot3 = getProxy(LoadingPicProxy):getDiyModeOpenFlag()
	slot4 = AppreciatePicConst.getOldLoadingPicIDList()

	for slot8, slot9 in ipairs(slot0.picInfoListForShow) do
		slot10 = nil

		if (not slot3 or AppreciatePicConst.isUsedPicInfo(slot9)) and table.contains(slot4, slot9.id) then
			slot2[#slot2 + 1] = slot9
		end
	end

	return slot2
end

slot0_0.filterPicInfoList = function(slot0)
	slot0.picInfoListForShow = slot0:filterPicInfoForShow()
	slot0.picInfoListForShow = slot0:filterPicInfoForShowByLike(slot0.curPicLikeValue)
	slot0.picInfoListForShow = slot0:filterPicInfoForShowBySet(slot0.curPicSetValue)

	slot0:sortPicInfoListForShow()

	if #slot0.picInfoListForShow > 0 and slot0.hasMissingGalleryPic and slot0:isNeedShowDownBtn() then
		table.insert(slot0.picInfoListForShow, 1, false)
	end
end

slot0_0.isNeedShowDownBtn = function(slot0)
	if Application.isEditor then
		return false
	end

	if GroupHelper.IsGroupVerLastest(slot0_0.GalleryPicGroupName) then
		return false
	end

	if not GroupHelper.IsGroupWaitToUpdate(slot0_0.GalleryPicGroupName) then
		return false
	end

	return true
end

return slot0_0
