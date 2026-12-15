local slot0_0
slot0_0 = class("SkinShopDownloadRequest")
slot0_0.Live2DGroupName = "L2D"

slot0_0.CalcListSize = function(slot0)
	local slot2
	slot2 = GroupHelper.CalcSizeWithFileArr(slot0_0.Live2DGroupName, GroupHelper.CreateArrByLuaFileList(slot0_0.Live2DGroupName, slot0))

	return slot2, HashUtil.BytesToString(slot2)
end

slot0_0.Ctor = function(slot0)
end

slot0_0.Start = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot6, slot7
	slot0_1.filePath = slot1
	slot0_1.fileList = {
		slot1
	}
	slot0_1.onSuccess = slot2
	slot3, slot4 = slot0_0.CalcListSize({
		slot1
	})

	if slot3 > 0 then
		slot6 = function()
			slot0_1:success()
		end

		slot7 = pg.MsgboxMgr.GetInstance()

		slot7:ShowMsgBox({
			modal = true,
			locked = true,
			type = MSGBOX_TYPE_NORMAL,
			content = string.format(i18n("group_download_tip", slot4)),
			onYes = function ()
				slot0_1:Download()
			end,
			onNo = slot6,
			onClose = slot6
		})
	else
		slot0_1:success()
	end
end

slot0_0.Download = function(slot0_1)
	local slot1, slot4
	slot1 = BundleWizardUpdateInfo.New()

	slot1:AddGroup(slot0_0.Live2DGroupName, slot0_1.fileList)

	slot1.infoName = slot0_1.filePath

	if BundleWizardUpdater.Inst:GetFileList(slot1).Count > 0 then
		slot4 = BundleWizardUpdater.Inst

		slot4:StartUpdate(slot1, nil, function (slot0, slot1)
			if slot0 then
				slot0_1:success()
			else
				slot0_1:error(slot0_1.filePath, "")
			end
		end, nil)
	else
		slot0_1:success()
	end
end

slot0_0.success = function(slot0)
	if slot0.onSuccess then
		slot0.onSuccess(checkABExist(slot0.filePath))
	end
end

slot0_0.error = function(slot0_1, slot1, slot2)
	local slot4, slot5
	slot4 = function()
		slot0_1:success()
	end

	slot5 = pg.MsgboxMgr.GetInstance()

	slot5:ShowMsgBox({
		modal = true,
		locked = true,
		content = i18n("file_down_mgr_error", slot1, slot2),
		onYes = function ()
			slot0_1:Download()
		end,
		onNo = slot4,
		onClose = slot4
	})
end

slot0_0.Refresh = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = BundleWizard.Inst:GetGroupMgr("L2D")
	slot5 = slot4.state

	if slot5 == DownloadState.None or slot5 == DownloadState.CheckFailure then
		slot4:CheckD()
	end

	slot6 = false
	slot7 = false
	slot8 = slot4:CheckF(slot2_1)

	if slot8 == DownloadState.None then
		-- Nothing
	elseif slot8 == DownloadState.Checking then
		-- Nothing
	elseif slot8 == DownloadState.CheckToUpdate and slot1 then
		VersionMgr.Inst:RequestUIForUpdateF("L2D", slot2_1, true)
	elseif slot8 == DownloadState.CheckToUpdate and not isActive(slot0_1.downloadui) then
		slot7 = true
	elseif slot8 == DownloadState.CheckOver then
		-- Nothing
	elseif slot8 == DownloadState.CheckFailure then
		slot7 = true
	elseif slot8 == DownloadState.Updating then
		-- Nothing
	elseif slot8 == DownloadState.UpdateFailure then
		slot7 = true
	elseif slot8 == DownloadState.UpdateSuccess then
		slot7 = true
		slot6 = checkABExist(slot2_1)
	end

	if slot0_1.live2dTimer then
		slot0_1.live2dTimer:Stop()

		slot0_1.live2dTimer = nil
	end

	if slot8 == DownloadState.CheckToUpdate or slot8 == DownloadState.UpdateFailure or slot8 == DownloadState.Updating then
		slot0_1.live2dTimer = Timer.New(function ()
			slot0_1:Refresh(false, slot2_1, slot3_1)
		end, 0.5, 1)

		slot0_1.live2dTimer:Start()
	end

	if slot7 then
		slot3_1(slot6)
	end
end

slot0_0.Dispose = function(slot0)
	if slot0.live2dTimer then
		slot0.live2dTimer:Stop()

		slot0.live2dTimer = nil
	end
end

return slot0_0
