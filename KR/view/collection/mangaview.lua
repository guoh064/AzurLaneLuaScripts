local slot0_0
slot0_0 = class("MangaView", import("..base.BaseSubView"))
slot0_0.MangaGroupName = "MANGA"

slot0_0.getUIName = function(slot0)
	return "MangaUI"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
	slot0:updateBtnList()
	slot0:Show()
	slot0:updatePanel()
	slot0:tryShowTipMsgBox()
end

slot0_0.OnDestroy = function(slot0)
	slot0.resLoader:Clear()
	slot0:stopUpdateEmpty()
	slot0:stopUpdateDownloadBtnPanel()
end

slot0_0.onBackPressed = function(slot0)
	return true
end

slot0_0.initData = function(slot0)
	slot0.appreciateProxy = getProxy(AppreciateProxy)
	slot0.resLoader = AutoLoader.New()
	slot0.isShowNotRead = false
	slot0.isShowLike = false
	slot0.isUpOrder = false
	slot0.group = GroupHelper.GetGroupMgrByName(slot0_0.MangaGroupName)
	slot0.mangaIDListForShow = slot0:getMangaIDListForShow()
end

slot0_0.initUI = function(slot0)
	setLocalPosition(slot0._tf, Vector2.zero)

	slot0._tf.anchorMin = Vector2.zero
	slot0._tf.anchorMax = Vector2.one
	slot0._tf.offsetMax = Vector2.zero
	slot0._tf.offsetMin = Vector2.zero
	slot1 = slot0._tf:Find("BtnList")
	slot0.likeFilteBtn = slot1:Find("LikeFilterBtn")
	slot0.readFilteBtn = slot1:Find("ReadFilteBtn")
	slot0.orderBtn = slot1:Find("OrderBtn")
	slot0.repairBtn = slot1:Find("RepairBtn")
	slot0.scrollView = slot0._tf:Find("ScrollView")
	slot0.emptyPanel = slot0._tf:Find("EmptyPanel")
	slot0.downloadBtnPanel = slot0._tf:Find("UpdatePanel")
	slot0.mangaContainer = slot0._tf:Find("ScrollView/Content")
	slot0.lScrollRectSC = slot0._tf:Find("ScrollView/Content"):GetComponent("LScrollRect")
	slot0.mangaTpl = slot0._tf:Find("MangaTpl")

	slot0.lScrollRectSC:BeginLayout()
	slot0.lScrollRectSC:EndLayout()
	slot0:initUIText()
end

slot0_0.initUIText = function(slot0)
	local slot2, slot3, slot4
	slot2 = slot0.readFilteBtn:Find("ShowingNotRead/Text")
	slot3 = slot0.mangaTpl:Find("Content/Bottom/BottomNotRead/Tag/Text")
	slot4 = slot0.emptyPanel:Find("Text")

	setText(slot0.readFilteBtn:Find("ShowingAll/Text"), i18n("cartoon_notall"))
	setText(slot2, i18n("cartoon_notall"))
	setText(slot3, i18n("cartoon_notall"))
	setText(slot4, i18n("cartoon_haveno"))
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.likeFilteBtn, function ()
		slot0_1.isShowLike = not slot0_1.isShowLike
		slot0_1.mangaIDListForShow = slot0_1:getMangaIDListForShow()

		slot0_1:updateBtnList()
		slot0_1:updatePanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.readFilteBtn, function ()
		slot0_1.isShowNotRead = not slot0_1.isShowNotRead
		slot0_1.mangaIDListForShow = slot0_1:getMangaIDListForShow()

		slot0_1:updateBtnList()
		slot0_1:updatePanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.orderBtn, function ()
		slot0_1.isUpOrder = not slot0_1.isUpOrder
		slot0_1.mangaIDListForShow = slot0_1:getMangaIDListForShow()

		slot0_1:updateBtnList()
		slot0_1:updatePanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.repairBtn, function ()
		local slot0, slot1
		slot0 = {
			text = i18n("msgbox_repair"),
			onCallback = function ()
				if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-manga.csv") then
					slot0_1.group:StartVerifyForLua()
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
				end
			end
		}

		if IsUnityEditor then
			PlayerPrefs.SetInt("mangaVersion", 0)
		end

		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideYes = true,
			content = i18n("resource_verify_warn"),
			custom = {
				slot0
			}
		})
	end, SFX_PANEL)
end

slot0_0.updateMangaTpl = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19
	slot3 = tf(slot2)
	slot4 = slot0_1.mangaIDListForShow[slot1_1]

	assert(slot4, "null mangaID")
	setActive(slot3:Find("Update"), false)

	slot6 = slot3:Find("Content/Mask/Pic")
	slot7 = slot3:Find("Content/Bottom/BottomNew")
	slot8 = slot3:Find("Content/Bottom/BottomNotRead")
	slot9 = slot3:Find("Content/Bottom/BottomNormal")
	slot11 = slot3:Find("TopSpecial")
	slot12 = slot7:Find("NumText")
	slot13 = slot8:Find("NumText")
	slot14 = slot9:Find("NumText")
	slot15 = MangaConst.isMangaEverReadByID(slot4)
	slot16 = MangaConst.isMangaNewByID(slot4)

	setActive(slot3:Find("Content/Bottom/BottomTip"), false)
	setActive(slot7, not slot15)
	setActive(slot8, false)
	setActive(slot9, slot15)
	setActive(slot11, not slot15)
	setText(slot12, "#" .. pg.cartoon[slot4].cartoon_id)
	setText(slot13, "#" .. pg.cartoon[slot4].cartoon_id)
	setText(slot14, "#" .. pg.cartoon[slot4].cartoon_id)
	removeOnButton(slot3)
	onButton(slot0_1, slot3, function ()
		slot0_1:openMangaViewLayer(slot1_1)
	end, SFX_PANEL)

	slot17 = pg.cartoon[slot4].resource
	slot18 = MangaConst.MANGA_PATH_PREFIX .. slot17
	slot19 = GetComponent(slot6, "Image").sprite

	if not IsNil(slot19) then
		if slot19.name ~= slot17 then
			slot0_1.resLoader:LoadSprite(slot18, slot17, slot6, false)
		end
	else
		slot0_1.resLoader:LoadSprite(slot18, slot17, slot6, false)
	end
end

slot0_0.initEmpty = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot19, slot20
	slot2 = tf(slot1)

	setActive(slot2:Find("TopSpecial"), false)

	slot5 = slot2:Find("Content/Bottom/BottomNotRead")
	slot6 = slot2:Find("Content/Bottom/BottomNormal")
	slot7 = slot2:Find("Content/Bottom/BottomTip")

	setActive(slot2:Find("Content/Bottom/BottomNew"), false)
	setActive(slot5, false)
	setActive(slot6, false)
	setActive(slot7, true)

	slot8 = slot2:Find("Update")
	slot9 = slot8:Find("Btn")
	slot10 = slot8:Find("Progress")
	slot11 = slot10:Find("Slider")

	setActive(slot8, true)
	setActive(slot9, true)
	setActive(slot10, false)

	slot12, slot13 = nil

	for slot17, slot18 in ipairs(pg.cartoon.all) do
		slot19 = pg.cartoon[slot18].resource
		slot20 = MangaConst.MANGA_PATH_PREFIX .. slot19

		if checkABExist(slot20) then
			slot12 = slot19
			slot13 = slot20

			break
		end
	end

	slot0_1.resLoader:LoadSprite(slot13, slot12, slot2:Find("Content/Mask/Pic"), false)
	setText(slot7:Find("Text"), "")
	onButton(slot0_1, slot9, function ()
		local slot0, slot2, slot3
		slot0 = slot0_1.group.state

		if slot0 == DownloadState.None or slot0 == DownloadState.CheckFailure then
			slot0_1.group:CheckD()
		elseif slot0 == DownloadState.CheckToUpdate or slot0 == DownloadState.UpdateFailure then
			slot2 = HashUtil.BytesToString(GroupHelper.GetGroupSize(slot0_0.MangaGroupName))
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				type = MSGBOX_TYPE_NORMAL,
				content = string.format(i18n("group_download_tip", slot2)),
				onYes = function ()
					slot0_1.group:UpdateD()
				end
			})
		end
	end, SFX_PANEL)
	slot0_1:startUpdateEmpty(slot1)
end

slot0_0.updateEmpty = function(slot0, slot1)
	local slot4, slot5, slot6, slot8
	slot3 = tf(slot1):Find("Update")
	slot4 = slot3:Find("Btn")
	slot5 = slot4:Find("Text")
	slot6 = slot3:Find("Progress")
	slot7 = slot6:Find("Slider")
	slot8 = slot0.group.state

	if slot8 == DownloadState.None then
		setText(slot5, "None")
		setActive(slot4, true)
		setActive(slot6, false)
	elseif slot8 == DownloadState.Checking then
		setText(slot5, i18n("word_manga_checking"))
		setActive(slot4, true)
		setActive(slot6, false)
	elseif slot8 == DownloadState.CheckToUpdate then
		setText(slot5, i18n("word_manga_checktoupdate"))
		setActive(slot4, true)
		setActive(slot6, false)
	elseif slot8 == DownloadState.CheckOver then
		setText(slot5, "Latest Ver")
		setActive(slot4, true)
		setActive(slot6, false)
	elseif slot8 == DownloadState.CheckFailure then
		setText(slot5, i18n("word_manga_checkfailure"))
		setActive(slot4, true)
		setActive(slot6, false)
	elseif slot8 == DownloadState.Updating then
		setText(slot5, i18n("word_manga_updating", slot0.group.downloadCount, slot0.group.downloadTotal))
		setActive(slot4, false)
		setActive(slot6, true)
		setSlider(slot7, 0, slot0.group.downloadTotal, slot0.group.downloadCount)
	elseif slot8 == DownloadState.UpdateSuccess then
		setText(slot5, i18n("word_manga_updatesuccess"))
		setActive(slot4, true)
		setActive(slot6, false)

		slot0.mangaIDListForShow = slot0:getMangaIDListForShow()

		slot0:updatePanel()
	elseif slot8 == DownloadState.UpdateFailure then
		setText(slot5, i18n("word_manga_updatefailure"))
		setActive(slot4, true)
		setActive(slot6, false)
	end
end

slot0_0.startUpdateEmpty = function(slot0_1, slot1_1)
	if slot0_1.timer then
		slot0_1.timer:Stop()
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:updateEmpty(slot1_1)
	end, 0.5, -1)

	slot0_1.timer:Start()
	slot0_1:updateEmpty(slot1_1)
end

slot0_0.stopUpdateEmpty = function(slot0, slot1)
	if slot0.timer then
		slot0.timer:Stop()
	end
end

slot0_0.updateMangaList = function(slot0_1)
	slot0_1.resLoader:Clear()

	slot0_1.lScrollRectSC.onReturnItem = function(slot0, slot1)
		if slot0_1.mangaIDListForShow[slot0 + 1] == false then
			slot0_1:stopUpdateEmpty(slot1)
		end
	end

	slot0_1.lScrollRectSC.onUpdateItem = function(slot0, slot1)
		slot0 = slot0 + 1

		if slot0_1.mangaIDListForShow[slot0] == false then
			slot0_1:initEmpty(slot1)
			slot0_1:updateEmpty(slot1)
		else
			slot0_1:updateMangaTpl(slot0, slot1)
		end
	end

	slot0_1.lScrollRectSC:SetTotalCount(#slot0_1.mangaIDListForShow)
end

slot0_0.initDownloadBtnPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1.downloadBtnPanel:Find("Btn")
	slot2 = slot1:Find("Text")
	slot3 = slot0_1.downloadBtnPanel:Find("Progress")
	slot4 = slot3:Find("Slider")

	setActive(slot1, true)
	setActive(slot3, false)
	onButton(slot0_1, slot1, function ()
		local slot0, slot2, slot3
		slot0 = slot0_1.group.state

		if slot0 == DownloadState.None or slot0 == DownloadState.CheckFailure then
			slot0_1.group:CheckD()
		elseif slot0 == DownloadState.CheckToUpdate or slot0 == DownloadState.UpdateFailure then
			slot2 = HashUtil.BytesToString(GroupHelper.GetGroupSize(slot0_0.MangaGroupName))
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				type = MSGBOX_TYPE_NORMAL,
				content = string.format(i18n("group_download_tip", slot2)),
				onYes = function ()
					slot0_1.group:UpdateD()
				end
			})
		end
	end, SFX_PANEL)
	slot0_1:startUpdateDownloadBtnPanel()
end

slot0_0.updateDownloadBtnPanel = function(slot0)
	local slot1, slot2, slot3, slot5
	slot1 = slot0.downloadBtnPanel:Find("Btn")
	slot2 = slot1:Find("Text")
	slot3 = slot0.downloadBtnPanel:Find("Progress")
	slot4 = slot3:Find("Slider")
	slot5 = slot0.group.state

	if slot5 == DownloadState.None then
		setText(slot2, "None")
		setActive(slot1, true)
		setActive(slot3, false)
	elseif slot5 == DownloadState.Checking then
		setText(slot2, i18n("word_manga_checking"))
		setActive(slot1, true)
		setActive(slot3, false)
	elseif slot5 == DownloadState.CheckToUpdate then
		setText(slot2, i18n("word_manga_checktoupdate"))
		setActive(slot1, true)
		setActive(slot3, false)
	elseif slot5 == DownloadState.CheckOver then
		setText(slot2, "Latest Ver")
		setActive(slot1, true)
		setActive(slot3, false)
	elseif slot5 == DownloadState.CheckFailure then
		setText(slot2, i18n("word_manga_checkfailure"))
		setActive(slot1, true)
		setActive(slot3, false)
	elseif slot5 == DownloadState.Updating then
		setText(slot2, i18n("word_manga_updating", slot0.group.downloadCount, slot0.group.downloadTotal))
		setActive(slot1, false)
		setActive(slot3, true)
		setSlider(slot4, 0, slot0.group.downloadTotal, slot0.group.downloadCount)
	elseif slot5 == DownloadState.UpdateSuccess then
		setText(slot2, i18n("word_manga_updatesuccess"))
		setActive(slot1, true)
		setActive(slot3, false)

		slot0.mangaIDListForShow = slot0:getMangaIDListForShow()

		slot0:updatePanel()
	elseif slot5 == DownloadState.UpdateFailure then
		setText(slot2, i18n("word_manga_updatefailure"))
		setActive(slot1, true)
		setActive(slot3, false)
	end
end

slot0_0.startUpdateDownloadBtnPanel = function(slot0_1)
	if slot0_1.timer then
		slot0_1.timer:Stop()
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:updateDownloadBtnPanel()
	end, 0.5, -1)

	slot0_1.timer:Start()
	slot0_1:updateDownloadBtnPanel()
end

slot0_0.stopUpdateDownloadBtnPanel = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()
	end
end

slot0_0.updatePanel = function(slot0)
	local slot1, slot2
	slot1 = #slot0.mangaIDListForShow <= 0
	slot2 = #slot0.mangaIDListForShow == 1 and slot0.mangaIDListForShow[1] == false

	setActive(slot0.emptyPanel, slot1)
	setActive(slot0.downloadBtnPanel, slot2)
	setActive(slot0.scrollView, not slot1 and not slot2)
	slot0:stopUpdateEmpty()
	slot0:stopUpdateDownloadBtnPanel()

	if not slot1 and not slot2 then
		slot0:updateMangaList()
	elseif slot2 then
		slot0:initDownloadBtnPanel()
	end
end

slot0_0.updateBtnList = function(slot0)
	local slot3, slot5
	setActive(slot0.likeFilteBtn:Find("On"), slot0.isShowLike)

	slot3 = slot0.readFilteBtn:Find("ShowingNotRead")

	setActive(slot0.readFilteBtn:Find("ShowingAll"), not slot0.isShowNotRead)
	setActive(slot3, slot0.isShowNotRead)

	slot5 = slot0.orderBtn:Find("Down")

	setActive(slot0.orderBtn:Find("Up"), slot0.isUpOrder)
	setActive(slot5, not slot0.isUpOrder)
end

slot0_0.tryShowTipMsgBox = function(slot0_1)
	local slot2, slot3
	if slot0_1.appreciateProxy:isMangaHaveNewRes() then
		slot2 = function()
			PlayerPrefs.SetInt("mangaVersion", MangaConst.Version)
			slot0_1:emit(CollectionScene.UPDATE_RED_POINT)
		end

		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			hideNo = true,
			hideClose = true,
			content = i18n("res_cartoon_new_tip", MangaConst.NewCount),
			onYes = slot2,
			onCancel = slot2,
			onClose = slot2
		})
	end
end

slot0_0.openMangaViewLayer = function(slot0, slot1)
	slot7 = slot0.readFilteBtn

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = MangaFullScreenMediator,
		viewComponent = MangaFullScreenLayer,
		data = {
			mangaIndex = slot1,
			mangaIDLIst = slot0.mangaIDListForShow,
			mangaContext = slot0,
			isShowingNotRead = isActive(slot7:Find("ShowingNotRead"))
		},
		onRemoved = function ()
		end
	}))
end

slot0_0.updateLineAfterRead = function(slot0, slot1)
	local slot3, slot5, slot6, slot7, slot8, slot9
	slot3 = slot0.mangaContainer:Find(tostring(table.indexof(slot0.mangaIDListForShow, slot1) - 1))

	if slot3 then
		slot5 = slot3:Find("Content/Bottom/BottomNotRead")
		slot6 = slot3:Find("Content/Bottom/BottomNormal")
		slot7 = slot3:Find("TopSpecial")
		slot8 = MangaConst.isMangaEverReadByID(slot1)
		slot9 = MangaConst.isMangaNewByID(slot1)

		setActive(slot3:Find("Content/Bottom/BottomNew"), slot9 and not slot8)
		setActive(slot5, not slot9 and not slot8)
		setActive(slot6, slot8)
		setActive(slot7, not slot8)
	end
end

slot0_0.updateToMangaID = function(slot0, slot1)
	slot0.lScrollRectSC:SetTotalCount(#slot0.mangaIDListForShow, defaultValue(slot0.lScrollRectSC:HeadIndexToValue(table.indexof(slot0.mangaIDListForShow, slot1) - 1), -1))
end

slot0_0.getMangaIDListForShow = function(slot0_1, slot1)
	local slot2, slot8, slot9
	slot2 = {}

	for slot6, slot7 in ipairs(pg.cartoon.all) do
		if slot0_1:isMangaExist(slot7) then
			slot8 = MangaConst.isMangaEverReadByID(slot7)
			slot9 = MangaConst.isMangaLikeByID(slot7)

			if slot0_1.isShowNotRead and slot0_1.isShowLike then
				if not slot8 and slot9 then
					table.insert(slot2, slot7)
				end
			elseif slot0_1.isShowNotRead and not slot0_1.isShowLike then
				if not slot8 then
					table.insert(slot2, slot7)
				end
			elseif not slot0_1.isShowNotRead and slot0_1.isShowLike then
				if slot9 then
					table.insert(slot2, slot7)
				end
			else
				table.insert(slot2, slot7)
			end
		end
	end

	table.sort(slot2, function (slot0, slot1)
		local slot4, slot5
		slot4 = pg.cartoon[slot0].cartoon_id
		slot5 = pg.cartoon[slot1].cartoon_id

		if slot5 < slot4 then
			return not slot0_1.isUpOrder
		elseif slot4 == slot5 then
			return slot0 < slot1
		elseif slot4 < slot5 then
			return slot0_1.isUpOrder
		end
	end)

	if slot0_1:isNeedShowDownBtn() then
		table.insert(slot2, 1, false)
	end

	return slot2
end

slot0_0.isMangaExist = function(slot0, slot1)
	local slot3
	slot3 = slot0.group:CheckF(MangaConst.MANGA_PATH_PREFIX .. slot1)

	return slot3 == DownloadState.None or slot3 == DownloadState.UpdateSuccess
end

slot0_0.isNeedShowDownBtn = function(slot0)
	if Application.isEditor then
		return false
	end

	if GroupHelper.IsGroupVerLastest(slot0_0.MangaGroupName) then
		return false
	end

	if not GroupHelper.IsGroupWaitToUpdate(slot0_0.MangaGroupName) then
		return false
	end

	return true
end

return slot0_0
