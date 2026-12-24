local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = {
	DormGroupName = "DORM",
	DormMgr = nil
}

slot0_0.GetDormMgr = function()
	if not slot0_0.DormMgr then
		slot0_0.DormMgr = BundleWizard.Inst:GetGroupMgr(slot0_0.DormGroupName)
	end

	return slot0_0.DormMgr
end

slot0_0.NotifyDormDownloadStart = "DormGroupConst.NotifyDormDownloadStart"
slot0_0.NotifyDormDownloadProgress = "DormGroupConst.NotifyDormDownloadProgress"
slot0_0.NotifyDormDownloadFinish = "DormGroupConst.NotifyDormDownloadFinish"

slot0_0.VerifyDormFileName = function(slot0)
	return GroupHelper.VerifyFile(slot0_0.DormGroupName, slot0)
end

slot0_0.CalcDormListSize = function(slot0)
	local slot2
	slot2 = GroupHelper.CalcSizeWithFileArr(slot0_0.DormGroupName, GroupHelper.CreateArrByLuaFileList(slot0_0.DormGroupName, slot0))

	return slot2, HashUtil.BytesToString(slot2)
end

slot0_0.IsDormNeedCheck = function()
	if Application.isEditor then
		return false
	end

	if GroupHelper.IsGroupVerLastest(slot0_0.DormGroupName) then
		return false
	end

	if not GroupHelper.IsGroupWaitToUpdate(slot0_0.DormGroupName) then
		return false
	end

	return true
end

slot0_0.DormDownload = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot7
	slot1 = {}

	if slot0_0.IsDormNeedCheck() then
		local slot6_1
		slot3 = pg.FileDownloadMgr.GetInstance():IsNeedRemind()
		slot4 = IsUsingWifi()
		slot5 = slot0_1.isShowBox and slot3
		slot6_1 = slot0_1.fileList

		if #slot6_1 > 0 then
			if slot5 then
				local slot8_1
				slot7, slot8_1 = slot0_0.CalcDormListSize(slot6_1)

				if slot7 > 0 then
					table.insert(slot1, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							modal = true,
							locked = true,
							hideToggle = true,
							type = MSGBOX_TYPE_FILE_DOWNLOAD,
							content = string.format(i18n("file_down_msgbox", slot8_1)),
							onYes = slot0,
							onNo = slot0_1.onNo,
							onClose = slot0_1.onClose
						})
					end)
				end
			end

			table.insert(slot1, function (slot0)
				slot0_0.DormDownloadLock = {
					curSize = 0,
					totalSize = 1,
					roomId = slot0_1.roomId
				}

				slot0_0.ExtraDownload({
					dataList = {
						{
							groupName = slot0_0.DormGroupName,
							fileNameList = slot6_1
						}
					},
					onFinish = slot0
				})
			end)
			table.insert(slot1, function (slot0, slot1)
				slot0_0.DormDownloadLock = nil

				pg.m02:sendNotification(slot0_0.NotifyDormDownloadFinish, slot0_0.DormDownloadLock.roomId)
				slot0(slot1)
			end)
		end
	end

	seriesAsync(slot1, slot0_1.finishFunc)
end

slot0_0.ExtraDownload = function(slot0_1)
	local slot2, slot3, slot4, slot8, slot9, slot10, slot1_1
	slot1_1 = slot0_1.onFinish
	slot2 = slot0_1.dataList[1]
	slot3 = slot2.groupName
	slot4 = #slot2.fileNameList > 0 and GroupHelper.CreateArrByLuaFileList(slot3, slot2.fileNameList)
	slot4 = slot4 or nil

	if not slot4 or slot4.Length == 0 then
		slot1_1()

		return
	end

	slot8 = pg.m02

	slot8:sendNotification(slot0_0.NotifyDormDownloadStart)

	slot8 = BundleWizardUpdater.Inst
	slot9 = BundleWizardUpdater.Inst
	slot10 = BundleWizardUpdater.Inst

	slot10:StartUpdate(slot9:CreateListInfo(slot2.groupName, slot8:GetFileList(slot2.groupName, slot2.fileNameList), function (slot0, slot1, slot2)
	end, function (slot0, slot1)
		local slot3, slot4
		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataDownload(slot0_0.DormDownloadLock.roomId, slot0 and 1 or 2))

		if slot0 then
			slot1_1(true)
		else
			slot3 = function()
				slot1_1()
			end

			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				modal = true,
				locked = true,
				content = i18n("file_down_mgr_error", "", ""),
				onYes = function ()
					slot0_0.ExtraDownload(slot0_1)
				end,
				onNo = slot3,
				onClose = slot3
			})
		end
	end, function (slot0, slot1, slot2, slot3, slot4, slot5)
		local slot6, slot7
		slot6 = tonumber(tostring(slot3))
		slot7 = tonumber(tostring(slot4))

		if slot0_0.DormDownloadLock.curSize ~= slot6 then
			slot0_0.DormDownloadLock.curSize = slot6
			slot0_0.DormDownloadLock.totalSize = slot7

			pg.m02:sendNotification(slot0_0.NotifyDormDownloadProgress)
		end
	end))
end

slot0_0.IsDownloading = function()
	local slot0
	slot0 = GroupHelper.GetGroupMgrByName(slot0_0.DormGroupName)

	return slot0_0.DormDownloadLock or GroupHelper.GetGroupMgrByName(slot0_0.DormGroupName).state == DownloadState.Updating
end

slot0_0.GetDownloadList = function()
	local slot0, slot2
	slot0 = {}
	slot2 = GroupHelper.GetGroupMgrByName(slot0_0.DormGroupName).toUpdate

	if slot2 then
		for slot7 = 0, slot2.Count - 1 do
			table.insert(slot0, slot2[slot7][0])
		end
	end

	return slot0
end

slot1_0 = {
	room = "dorm3d/scenesres/scenes/",
	apartment = "dorm3d/character/"
}
slot2_0, slot3_0 = nil

slot0_0.WithDownloadResourceSnapshot = function(slot0)
	local slot1, slot2
	if slot3_0 then
		slot0()

		return
	end

	slot3_0 = {}
	slot1, slot2 = xpcall(slot0, debug.traceback)
	slot3_0 = nil

	if not slot1 then
		error(slot2, 0)
	end
end

slot0_0.GetDownloadResourceDic = function()
	local slot0, slot5, slot6, slot12, slot13, slot14
	if slot3_0 and slot3_0.resourceDic then
		return slot3_0.resourceDic
	end

	if not slot2_0 then
		slot2_0 = {}

		for slot3, slot4 in ipairs(pg.dorm3d_rooms.all) do
			slot5 = pg.dorm3d_rooms[slot4]

			if slot5.is_common ~= 1 then
				slot2_0[string.lower(slot5.resource_name)] = true
			end
		end
	end

	slot0 = {}

	for slot4, slot5 in ipairs(DormGroupConst.GetDownloadList()) do
		slot6 = "common"

		for slot10, slot11 in pairs(slot1_0) do
			slot12, slot13 = string.find(slot5, slot11)

			if slot13 then
				slot14 = string.split(string.sub(slot5, slot13 + 1), "/")[1]

				if slot2_0[slot14] then
					slot6 = slot10 .. "_" .. slot14
				end

				break
			end
		end

		slot0[slot6] = slot0[slot6] or {}

		table.insert(slot0[slot6], slot5)
	end

	if slot3_0 then
		slot3_0.resourceDic = slot0
	end

	return slot0
end

slot0_0.GetFilePathList = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = Application.persistentDataPath .. "/AssetBundles/"
	slot2 = slot1 .. slot0

	if not slot1:match("/$") then
		slot1 = slot1 .. "/"
	end

	originalPrint("fullCacheDirPath", tostring(slot1))
	originalPrint("shortDirPath:", tostring(slot0))
	originalPrint("fullDirPath", tostring(slot2))

	slot3 = {}
	slot4 = System.IO.Directory
	slot5 = ReflectionHelp.RefGetField(typeof("System.IO.SearchOption"), "AllDirectories", nil)

	originalPrint("fullDirPath Exist:", tostring(slot4.Exists(slot2)))

	if slot4.Exists(slot2) then
		for slot10, slot11 in ipairs(slot4.GetFiles(slot2, "*", slot5):ToTable()) do
			table.insert(slot3, string.sub(slot11:gsub("\\", "/"), #slot1 + 1))
		end
	end

	originalPrint("filePathList first:", tostring(slot3[1]))
	originalPrint("filePathList last:", tostring(slot3[#slot3]))

	return slot3
end

slot0_0.DelDir = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.GetFilePathList(slot0)
	slot2 = #slot1

	if slot2 > 0 then
		slot3 = System.Array.CreateInstance(typeof(System.String), slot2)

		for slot7 = 0, slot2 - 1 do
			slot3[slot7] = slot1[slot7 + 1]
		end

		HotfixHelper.DeleteFileByShortPathArr(slot0_0.DormGroupName, slot3)
	end
end

slot4_0 = function(slot0, slot1)
	local slot2, slot3, slot5, slot12
	if not slot1 or #slot1 == 0 then
		return 0
	end

	slot2 = slot0.cachedHashPath

	if not slot2 or not PathMgr.FileExists(slot2) then
		return 0
	end

	slot3 = {}

	for slot8, slot9 in ipairs(PathMgr.ReadAllLines(slot2):ToTable()) do
		slot10, slot11 = string.match(slot9, "^([^,]+),([^,]+)")

		if slot10 then
			slot12 = tonumber(slot11)

			if slot12 then
				slot3[slot10] = slot12
			end
		end
	end

	slot5 = 0

	for slot9, slot10 in ipairs(slot1) do
		slot5 = slot5 + (slot3[slot10] or 0)
	end

	return slot5
end

slot0_0.GetDelRoomSize = function(slot0, slot1)
	local slot2, slot3
	slot2 = 0
	slot3 = slot0_0.GetDormMgr()

	for slot7, slot8 in ipairs(slot1) do
		slot2 = slot2 + slot4_0(slot3, slot0_0.GetFilePathList(slot1_0[slot8] .. slot0))
	end

	return HashUtil.BytesToString(slot2)
end

slot0_0.DelRoom = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0_0.DelDir(slot1_0[slot6] .. slot0)
	end
end

return slot0_0
