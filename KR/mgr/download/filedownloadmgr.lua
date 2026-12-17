local slot2, slot0_0, slot1_0
pg = pg or {}
slot0_0 = pg
slot0_0.FileDownloadMgr = singletonClass("FileDownloadMgr")
slot1_0 = slot0_0.FileDownloadMgr
slot2 = FileDownloadConst

slot1_0.Init = function(slot0_1, slot1_1)
	print("initializing filedownloadmgr manager...")
	LoadAnyAsync("ui/FileDownloadUI", "", typeof(GameObject), function (slot0)
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)

		slot0_1._tf = slot0_1._go.transform

		slot0_1._tf:SetParent(slot0_0.UIMgr.GetInstance().OverlayMain, false)
		slot0_1:initUI()
		slot0_1:initUITextTips()
		slot1_1()
	end, true, true)
end

slot1_0.Main = function(slot0, slot1)
	slot0.requestQueue = slot0.requestQueue or {}

	table.insert(slot0.requestQueue, slot1)
	slot0:processNext()
end

slot1_0.processNext = function(slot0)
	local slot1
	if slot0.currentRequest then
		return
	end

	slot0.requestQueue = slot0.requestQueue or {}
	slot1 = table.remove(slot0.requestQueue, 1)

	if not slot1 then
		slot0:hide()

		return
	end

	slot0.currentRequest = slot1

	slot0:setData(slot1)
	slot0:startDownload()
end

slot1_0.IsRunning = function(slot0)
	return slot0.currentRequest ~= nil or #(slot0.requestQueue or {}) > 0 or isActive(slot0._go)
end

slot1_0.KEY_STOP_REMIND = "File_Download_Remind_Time"

slot1_0.SetRemind = function(slot0, slot1)
	slot0.isStopRemind = slot1
end

slot1_0.IsNeedRemind = function(slot0)
	if slot0.isStopRemind == true then
		return false
	else
		return true
	end
end

slot1_0.show = function(slot0)
	setActive(slot0.maskTF, slot0.showMask)
	slot0._go:SetActive(true)
end

slot1_0.hide = function(slot0)
	slot0._go:SetActive(false)
end

slot1_0.initUI = function(slot0)
	slot0.mainTF = slot0._tf:Find("Main")
	slot0.maskTF = slot0._tf:Find("Mask")
	slot0.titleText = slot0.mainTF:Find("Title")
	slot0.progressText = slot0.mainTF:Find("ProgressText")
	slot0.progressBar = slot0.mainTF:Find("ProgressBar")

	setActive(slot0.maskTF, false)
end

slot1_0.initUITextTips = function(slot0)
	setText(slot0.titleText, i18n("file_down_mgr_title"))
end

slot1_0.initData = function(slot0)
	slot0.curGroupIndex = 0
	slot0.curGroupMgr = nil
	slot0.dataList = nil
	slot0.onFinish = nil
	slot0.showMask = false
end

slot1_0.setData = function(slot0, slot1)
	slot0.dataList = slot1.dataList
	slot0.onFinish = slot1.onFinish
	slot0.showMask = slot1.showMask == true
end

slot1_0.fileProgress = function(slot0, slot1, slot2)
	setText(slot0.progressText, i18n("file_down_mgr_progress", HashUtil.BytesToString(slot1), HashUtil.BytesToString(slot2)))
	setSlider(slot0.progressBar, 0, tonumber(tostring(slot2)), tonumber(tostring(slot1)))
end

slot1_0.allComplete = function(slot0, slot1)
	local slot2
	slot2 = slot1 or slot0.onFinish

	slot0:initData()

	slot0.currentRequest = nil

	slot0:hide()

	if slot2 then
		slot2()
	end

	slot0:processNext()
end

slot1_0.error = function(slot0_1, slot1, slot2)
	local slot4, slot5
	slot4 = function()
		Application.Quit()
	end

	slot0_1:hide()

	slot5 = slot0_0.MsgboxMgr.GetInstance()

	slot5:ShowMsgBox({
		modal = true,
		locked = true,
		content = i18n("file_down_mgr_error", slot1, slot2),
		onYes = function ()
			slot0_1:startDownload()
		end,
		onNo = slot4,
		onClose = slot4
	})
end

slot1_0.download = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.onFinish

	BundleWizardUpdater.Inst:StartUpdate(slot0_1.info, nil, function (slot0, slot1)
		if slot0 then
			slot0_1:allComplete(slot2_1)
		else
			slot0_1:error("", "")
		end
	end, function (slot0, slot1, slot2, slot3, slot4, slot5)
		slot0_1:fileProgress(slot3, slot4)
	end)
end

slot1_0.startDownload = function(slot0)
	if slot0:verifyValidData() then
		slot0:show()
		slot0:download()
	else
		slot0:allComplete()
	end
end

slot1_0.verifyValidData = function(slot0)
	slot0.info = slot1_0.createDownloadFileInfo(slot0.dataList)

	return BundleWizardUpdater.Inst:GetFileList(slot0.info).Count > 0
end

slot1_0.createDownloadFileInfo = function(slot0)
	local slot1, slot2
	slot1 = BundleWizardUpdateInfo.New()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		slot1:AddGroup(slot7.groupName, slot7.fileNameList)
		table.insert(slot2, slot7.groupName)
	end

	slot1.infoName = table.concat(slot2, "_")

	return slot1
end
