local slot0_0
slot0_0 = {}
DownloadConst = slot0_0
slot0_0.NotifyDownloadFinish = "DownloadConst.NotifyDownloadFinish"

slot0_0.GetAllGroup = function()
	return BundleWizard.Inst:GetAllGroups()
end

slot0_0.VerifyFile = function(slot0)
	return GroupHelper.VerifyFile(GroupHelper.GetGroupNameByFilePath(slot0), slot0)
end

slot0_0.IsNeedCheck = function()
	local slot0, slot1, slot3
	slot0 = Application.isEditor
	slot1 = SplitPackHelper.Inst:IsSplitPackMode()

	if EDITOR_TOOL or slot0 and not slot1 then
		return false
	end

	slot2 = GroupHelper.IsAllGroupVerLastest()
	slot3 = GroupHelper.IsAnyGroupWaitToUpdate()

	if not slot1 then
		if slot0 or slot2 or not slot3 then
			return false
		else
			return true
		end
	elseif slot3 then
		return true
	else
		return false
	end
end

slot0_0.CalcListSize = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0) do
		slot1 = slot1 + GroupHelper.CalcSizeWithFileArr(slot5, slot6)
	end

	return slot1, HashUtil.BytesToString(slot1)
end

slot0_0.IndexFileListByGroup = function(slot0)
	local slot1, slot2, slot7, slot8
	slot1 = 0
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot7 = string.lower(slot7)
		slot8 = GroupHelper.GetGroupNameByFilePath(slot7)

		if slot2[slot8] == nil then
			slot2[slot8] = {}
		end

		if slot0_0.VerifyFile(slot7) and not table.contains(slot2[slot8], slot7) then
			table.insert(slot2[slot8], slot7)

			slot1 = slot1 + 1
		end
	end

	return slot2, slot1
end

slot0_0.Download = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot7, slot8
	slot1 = {}

	if slot0_0.IsNeedCheck() then
		local slot6_1
		slot3 = pg.FileDownloadMgr.GetInstance():IsNeedRemind()
		slot4 = IsUsingWifi()
		slot5 = slot0_1.isShowBox and slot3
		slot6_1, slot7 = slot0_0.IndexFileListByGroup(slot0_1.fileList)

		if slot7 > 0 then
			if slot5 then
				local slot9_1
				slot8, slot9_1 = slot0_0.CalcListSize(slot6_1)

				table.insert(slot1, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						modal = true,
						locked = true,
						hideToggle = true,
						type = MSGBOX_TYPE_FILE_DOWNLOAD,
						content = string.format(i18n("file_down_msgbox", slot9_1)),
						onYes = slot0,
						onNo = slot0_1.onNo,
						onClose = slot0_1.onClose
					})
				end)
			end

			table.insert(slot1, function (slot0)
				local slot1
				slot1 = {
					dataList = {},
					onFinish = slot0,
					showMask = slot0_1.showMask == true
				}

				for slot5, slot6 in pairs(slot6_1) do
					table.insert(slot1.dataList, {
						groupName = slot5,
						fileNameList = slot6
					})
				end

				pg.FileDownloadMgr.GetInstance():Main(slot1)
			end)
			table.insert(slot1, function (slot0)
				pg.m02:sendNotification(slot0_0.NotifyDownloadFinish)
				slot0()
			end)
		end
	end

	seriesAsync(slot1, slot0_1.finishFunc)
end

return slot0_0
