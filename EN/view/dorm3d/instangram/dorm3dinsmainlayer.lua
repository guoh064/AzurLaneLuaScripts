local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
slot0_0 = class("Dorm3dInsMainLayer", import("...base.BaseUI"))
slot0_0.OPEN_INS = "Dorm3dInsMainLayer.OPEN_INS"
slot0_0.OPEN_CHAT = "Dorm3dInsMainLayer.OPEN_CHAT"
slot0_0.OPEN_PHONE = "Dorm3dInsMainLayer.OPEN_PHONE"
slot0_0.DOWNLOAD_ROOM = "Dorm3dInsMainLayer.DOWNLOAD_ROOM"
slot0_0.DELETE_ROOM = "Dorm3dInsMainLayer.DELETE_ROOM"
slot0_0.FLUSH_LEFT = "Dorm3dInsMainLayer.FLUSH_LEFT"
slot1_0 = 1
slot2_0 = 2
slot3_0 = "PAGE_INS"
slot4_0 = "PAGE_CHAT"
slot5_0 = "PAGE_PHONE"
slot6_0 = "PAGE_MAIN"
slot7_0 = 2
slot8_0 = 1

slot0_0.getUIName = function(slot0)
	return "Dorm3dInsMainUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot4, slot1_1
	slot1_1 = {}

	slot2 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot3 = ipairs
	slot4 = getProxy(Dorm3dInsProxy):GetRoomList() or {}

	for slot6, slot7 in slot3(slot4) do
		slot2(slot7:GetIcon())
		slot2(slot7:GetCard())
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.mainTf = slot1:Find("main")
	slot0_1.mainPages = {
		[slot8_0] = Dorm3dInsPublicPage.New(slot0_1._tf:Find("main/public_page"), slot0_1.event),
		[slot7_0] = Dorm3dInsCharPage.New(slot0_1._tf:Find("main/char_page"), slot0_1.event)
	}
	slot0_1.roomListContainer = slot0_1._tf:Find("left/scroll/mask/list")
	slot0_1.roomItemList = UIItemList.New(slot0_1.roomListContainer, slot0_1.roomListContainer:Find("tpl"))

	slot0_1.roomItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateRoomList(slot1, slot2)
		end
	end)

	slot0_1.expandPanel = slot0_1._tf:Find("expand_panel")
	slot0_1.expandListContainer = slot0_1._tf:Find("expand_panel/scroll/mask/list")
	slot0_1.expandItemList = UIItemList.New(slot0_1.expandListContainer, slot0_1.expandListContainer:Find("tpl"))

	slot0_1.expandItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateRoomList(slot1, slot2)
		end
	end)

	slot0_1.selectPanel = slot0_1._tf:Find("select_panel")
	slot0_1.selectListContainer = slot0_1._tf:Find("select_panel/list")
	slot0_1.selectItemList = UIItemList.New(slot0_1.selectListContainer, slot0_1.selectListContainer:Find("tpl"))

	slot0_1.selectItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitSelectItem(slot1, slot2)
		end
	end)

	slot0_1.selectOpen = false
	slot0_1.downloadTf = slot0_1._tf:Find("main/download")
	slot0_1.download = slot0_1.downloadTf:Find("btns/download")
	slot0_1.downloading = slot0_1.downloadTf:Find("btns/downloading")
	slot0_1.delete = slot0_1.downloadTf:Find("btns/delete")
	slot0_1.downloadProgress = slot0_1.downloadTf:Find("progress")
	slot0_1.slider = slot0_1.downloadProgress:Find("slider")

	slot0_1:BlurPanel(slot0_1._tf)
	slot0_1:InitData()
end

slot0_0.InitData = function(slot0)
	slot0.roomDataDic = {}
	slot0.roomDataList = Clone(getProxy(Dorm3dInsProxy):GetRoomList())

	for slot4, slot5 in ipairs(slot0.roomDataList) do
		slot0.roomDataDic[slot5.id] = slot5
	end

	slot0.selectOptions = {}

	slot0:BuildSelectOptions()
	slot0:FilterRoomList(slot1_0)
	slot0:SortRoomList()
end

slot0_0.BuildSelectOptions = function(slot0)
	local slot4, slot5
	slot5 = "dorm3d_privatechat_screen_all"
	slot4 = i18n(slot5)

	table.insert(slot0.selectOptions, {
		mode = slot1_0,
		label = slot4
	})

	for slot4, slot5 in pairs(pg.dorm3d_rooms.get_id_list_by_in_map) do
		table.insert(slot0.selectOptions, {
			mode = slot2_0,
			arg = slot4,
			label = i18n("dorm3d_privatechat_screen_" .. slot4)
		})
	end
end

slot0_0.FilterRoomList = function(slot0, slot1_1, slot2_1)
	slot0.roomIdList = _.map(_.select(slot0.roomDataList, function (slot0_2)
		return switch(slot1_1, {
			[slot1_0] = function ()
				return true
			end,
			[slot2_0] = function ()
				return slot0_2:GetInMap() == slot2_1
			end
		})
	end), function (slot0)
		return slot0.id
	end)
end

slot0_0.SortRoomList = function(slot0_1)
	table.sort(slot0_1.roomIdList, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0_1.roomDataDic[slot0]:IsCare() and 1 or 0
		slot3 = slot0_1.roomDataDic[slot1]:IsCare() and 1 or 0

		if slot2 ~= slot3 then
			return slot3 < slot2
		end

		slot4 = slot0_1.roomDataDic[slot0]:GetType()
		slot5 = slot0_1.roomDataDic[slot1]:GetType()

		if slot4 ~= slot5 then
			return slot5 < slot4
		end

		return slot0 < slot1
	end)
end

slot0_0.ClosePrePage = function(slot0_1)
	switch(slot0_1.curPage, {
		[slot3_0] = function ()
			slot0_1:emit(Dorm3dInsMainMediator.CLOSE_JUUS)
		end,
		[slot4_0] = function ()
			slot0_1:emit(Dorm3dInsMainMediator.CLOSE_CHAT)
		end,
		[slot5_0] = function ()
			slot0_1:emit(Dorm3dInsMainMediator.CLOSE_PHONE)
		end,
		[slot6_0] = function ()
			setActive(slot0_1.mainTf, false)
		end
	})

	slot0_1.curPage = nil
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1.bg, function ()
		if slot0_1.curPage then
			slot0_1:ClosePrePage()
		end

		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("left/btn_select"), function ()
		slot0_1:OpenOrCloseSelectPanel()
	end)
	onButton(slot0_1, slot0_1.selectPanel:Find("back"), function ()
		slot0_1:OpenOrCloseSelectPanel()
	end)
	onButton(slot0_1, slot0_1._tf:Find("left/btn_expand"), function ()
		DormGroupConst.WithDownloadResourceSnapshot(function ()
			slot0_1.expandItemList:align(#slot0_1.roomIdList)
		end)
		setActive(slot0_1.expandPanel, true)
		slot0_1.expandPanel:SetAsLastSibling()
	end)
	onButton(slot0_1, slot0_1.expandPanel:Find("btn_close"), function ()
		setActive(slot0_1.expandPanel, false)
	end)
	onButton(slot0_1, slot0_1.downloadTf, function ()
		slot0_1:OnClickDownload(slot0_1.selectedId)
	end)

	slot1_1 = function(slot0)
		if not slot0_1.roomDataDic[slot0_1.selectedId]:IsDownloaded() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_privatechat_room_unlock"))
		else
			existCall(slot0)
		end
	end

	slot0_1:bind(slot0_0.OPEN_INS, function (slot0)
		slot1_1(function ()
			slot0_1:ClosePrePage()

			slot0_1.curPage = slot3_0

			slot0_1:emit(Dorm3dInsMainMediator.OPEN_JUUS, slot0_1.roomDataDic[slot0_1.selectedId].groupId)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_CHAT, function (slot0)
		slot1_1(function ()
			slot0_1:ClosePrePage()

			slot0_1.curPage = slot4_0

			slot0_1:emit(Dorm3dInsMainMediator.OPEN_CHAT, slot0_1.roomDataDic[slot0_1.selectedId].groupId)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_PHONE, function (slot0)
		slot1_1(function ()
			if DORM_LOCK_INS_PHONE then
				pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_privatechat_telephone"))

				return
			end

			slot0_1:ClosePrePage()

			slot0_1.curPage = slot5_0

			slot0_1:emit(Dorm3dInsMainMediator.OPEN_PHONE, slot0_1.roomDataDic[slot0_1.selectedId].groupId)
		end)
	end)
	slot0_1:bind(slot0_0.FLUSH_LEFT, function (slot0)
		slot0_1:SortRoomList()
		slot0_1:FlushLeft()
	end)

	slot0_1.selectedId = slot0_1.roomIdList[1]

	slot0_1.selectItemList:align(#slot0_1.selectOptions)

	slot0_1.curPage = slot6_0

	slot0_1:Flush()

	if slot0_1.contextData.isPhone then
		-- Nothing
	end
end

slot0_0.UpdateRoomList = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.roomDataDic[slot0_1.roomIdList[slot1 + 1]]

	setActive(slot2:Find("selected"), slot3_1.id == slot0_1.selectedId)
	setActive(slot2:Find("like"), slot3_1:IsCare())
	GetImageSpriteFromAtlasAsync(slot3_1:GetIcon(), "", slot2:Find("mask/icon"), true)
	setActive(slot2:Find("tip"), slot3_1:ShouldTip())
	onButton(slot0_1, slot2, function ()
		slot0_1.selectedId = slot3_1.id

		if slot0_1.curPage ~= slot6_0 then
			slot0_1:OpenMain()
		end

		slot0_1:Flush()
	end)
end

slot0_0.OpenMain = function(slot0)
	slot0:ClosePrePage()
	setActive(slot0.mainTf, true)
	slot0:Flush()

	slot0.curPage = slot6_0
end

slot0_0.Flush = function(slot0_1)
	DormGroupConst.WithDownloadResourceSnapshot(function ()
		local slot1
		slot1 = slot0_1.roomDataDic[slot0_1.selectedId]:GetType()

		slot0_1.mainPages[(function (slot0)
			return #slot0_1.mainPages - slot0 + 1
		end)(slot1)]:Hide()
		slot0_1.mainPages[slot1]:Show()
		slot0_1.mainPages[slot1]:Flush(slot0_1.roomDataDic[slot0_1.selectedId])
		slot0_1:FlushLeft()
		slot0_1:FlushDownload()
	end)
end

slot0_0.FlushLeft = function(slot0_1)
	DormGroupConst.WithDownloadResourceSnapshot(function ()
		slot0_1.roomItemList:align(#slot0_1.roomIdList)

		if isActive(slot0_1.expandPanel) then
			slot0_1.expandItemList:align(#slot0_1.roomIdList)
		end
	end)
end

slot0_0.InitSelectItem = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.selectOptions[slot1 + 1]

	setText(slot2:Find("label"), slot3_1.label)
	onButton(slot0_1, slot2, function ()
		slot0_1:FilterRoomList(slot3_1.mode, slot3_1.arg)
		slot0_1:SortRoomList()
		slot0_1:FlushLeft()
	end)
end

slot0_0.OpenOrCloseSelectPanel = function(slot0)
	slot0.selectOpen = not slot0.selectOpen

	setActive(slot0.selectPanel, slot0.selectOpen)

	if slot0.selectOpen then
		slot0.selectPanel:SetAsLastSibling()
	end
end

slot9_0 = 1
slot10_0 = 2
slot11_0 = 3

slot0_0.CheckCurrentDownloadState = function(slot0, slot1)
	if DormGroupConst.DormDownloadLock and DormGroupConst.DormDownloadLock.roomId == slot1 then
		return slot11_0
	end

	return slot0.roomDataDic[slot1]:IsDownloaded() and slot10_0 or slot9_0
end

slot0_0.FlushDownload = function(slot0, slot1)
	slot1 = slot1 or slot0:CheckCurrentDownloadState(slot0.selectedId)

	setActive(slot0.download, slot1 == slot9_0)
	setActive(slot0.delete, slot1 == slot10_0)
	setActive(slot0.downloading, slot1 == slot11_0)
	slot0:FlushDownloadSlider(slot1)
end

slot0_0.FlushDownloadSlider = function(slot0, slot1)
	local slot2
	setActive(slot0.downloadProgress, slot1 == slot11_0)

	if slot1 == slot11_0 then
		slot2 = DormGroupConst.DormDownloadLock

		setSlider(slot0.slider, 0, slot2.totalSize, slot2.curSize)
	end
end

slot0_0.DownloadUpdate = function(slot0_1, slot1, slot2)
	if slot1 ~= slot0_1.selectedId then
		return
	end

	switch(slot2, {
		start = function ()
			slot0_1:FlushDownload(slot11_0)
		end,
		loading = function ()
			slot0_1:FlushDownloadSlider(slot11_0)
		end,
		finish = function ()
			slot0_1:FlushDownload(slot10_0)
		end,
		delete = function ()
			slot0_1:FlushDownload(slot9_0)
		end
	})
end

slot0_0.OnClickDownload = function(slot0_1, slot1_1)
	local slot4
	if not getProxy(ApartmentProxy):getRoom(1) or not pg.NewStoryMgr.GetInstance():IsPlayed("DORM3D_GUIDE_02") then
		pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_guide_tip"))

		return
	end

	slot4 = slot0_1:CheckCurrentDownloadState(slot1_1)

	switch(slot4, {
		[slot10_0] = function ()
			slot0_1:DeleteRoom(slot1_1)
		end,
		[slot9_0] = function ()
			if not getProxy(ApartmentProxy):getRoom(slot1_1) then
				if slot0_1.roomDataDic[slot1_1]:GetType() == 1 then
					slot0_1:emit(Dorm3dInsMainMediator.OPEN_ROOM_UNLOCK_WINDOW, slot1_1)
				elseif slot0_1.roomDataDic[slot1_1]:GetType() == 2 then
					slot0_1:emit(Dorm3dInsMainMediator.ON_UNLOCK_DORM_ROOM, slot1_1)
				end
			else
				slot0_1:TryDownloadResource({
					roomId = slot1_1
				})
			end
		end,
		[slot11_0] = function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_now_is_downloading"))
		end
	})
end

slot0_0.TryDownloadResource = function(slot0, slot1, slot2)
	local slot3, slot4
	if DormGroupConst.IsDownloading() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_now_is_downloading"))

		return
	end

	slot3 = getProxy(ApartmentProxy):getRoom(slot1.roomId)
	slot4 = slot3:getDownloadNameList()

	if #slot4 > 0 then
		DormGroupConst.DormDownload({
			isShowBox = true,
			fileList = slot4,
			finishFunc = function (slot0)
				if slot0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_resource_download_complete"))
				end
			end,
			roomId = slot3.configId
		})
	else
		existCall(slot2)
	end
end

slot0_0.DeleteRoom = function(slot0_1, slot1_1)
	slot0_1:TryDownloadResource({
		roomId = slot1_1
	}, function ()
		local slot1, slot2, slot3, slot0_2
		slot0_2 = getProxy(ApartmentProxy):getRoom(slot1_1)
		slot1 = slot0_2:getConfig("room")

		if slot0_2:isPersonalRoom() then
			slot1 = ShipGroup.getDefaultShipNameByGroupID(slot0_2:getPersonalGroupId())
		end

		slot2 = nil
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("dorm3d_role_assets_delete", slot1, (not slot0_2:isPersonalRoom() or DormGroupConst.GetDelRoomSize(string.lower(slot0_2:getConfig("resource_name")), {
				"room",
				"apartment"
			})) and DormGroupConst.GetDelRoomSize(string.lower(slot0_2:getConfig("resource_name")), {
				"room"
			})),
			onYes = function ()
				if IsUnityEditor then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_open"))

					return
				end

				if slot0_2:isPersonalRoom() then
					DormGroupConst.DelRoom(string.lower(slot0_2:getConfig("resource_name")), {
						"room",
						"apartment"
					})
				else
					DormGroupConst.DelRoom(string.lower(slot0_2:getConfig("resource_name")), {
						"room"
					})
				end

				pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_delete_finish"))
				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataDownload(slot0_2.id, 3))
				slot0_1:emit(Dorm3dInsMainMediator.NotifyDormDelete, slot1_1)
			end
		})
	end)
end

return slot0_0
