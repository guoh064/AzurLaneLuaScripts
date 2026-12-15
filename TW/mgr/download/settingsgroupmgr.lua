local slot0, slot1_0
pg = pg or {}
slot0 = pg
slot0.SettingsGroupMgr = singletonClass("SettingsGroupMgr")
slot1_0 = slot0.SettingsGroupMgr
slot1_0.State = {
	Success = 3,
	Updating = 2,
	Fail = 4,
	None = 1
}

slot1_0.Init = function(slot0, slot1)
	slot0.infoDict = {}
end

slot1_0.StartDownload = function(slot0_1, slot1_1, slot2)
	BundleWizardUpdater.Inst:StartUpdate(BundleWizardUpdater.Inst:CreateListInfo(slot1_1, BundleWizardUpdater.Inst:GetFileList(slot2), nil, function (slot0, slot1)
		slot0_1:onFinish(slot1_1, slot0, slot1)
	end, function (slot0, slot1, slot2, slot3, slot4, slot5)
		slot0_1:onProgress(slot1_1, slot0, slot1, slot2)
	end))
end

slot1_0.GetState = function(slot0, slot1)
	local slot2
	slot2 = slot0.infoDict[slot1]

	if slot2 == nil then
		return slot1_0.State.None
	else
		return slot2.state
	end
end

slot1_0.GetCountProgress = function(slot0, slot1)
	local slot2
	slot2 = slot0.infoDict[slot1]

	if slot2 == nil then
		return 0, 0
	else
		return slot2.curCount, slot2.totalCount
	end
end

slot1_0.GetTotalSize = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot1) do
		slot2 = slot2 + GroupHelper.GetGroupSize(slot7)
	end

	return slot2
end

slot1_0.beforeStart = function(slot0, slot1)
	local slot2
	slot2 = slot0.infoDict[slot1]

	if slot2 == nil then
		slot2 = {}
		slot0.infoDict[slot1] = slot2
	end

	slot2.state = slot1_0.State.Updating
end

slot1_0.onProgress = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot0.infoDict[slot1]

	if slot5 == nil then
		slot5 = {}
		slot0.infoDict[slot1] = slot5
	end

	slot5.state = slot1_0.State.Updating
	slot5.successCount = slot2
	slot5.failCount = slot3
	slot5.totalCount = slot4
	slot5.curCount = slot2 + slot3
end

slot1_0.onFinish = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0.infoDict[slot1]

	if slot4 == nil then
		slot4 = {}
		slot0.infoDict[slot1] = slot4
	end

	if slot2 then
		slot4.state = slot1_0.State.Success
	else
		slot4.state = slot1_0.State.Fail
	end
end

slot1_0.CheckGroupUpdateTip = function(slot0)
	slot1 = BundleWizard.Inst:GetGroupMgr(slot0)

	slot1:CheckD()

	if slot1.state == DownloadState.CheckToUpdate then
		return false
	else
		return not GroupHelper.IsGroupVerLastest(slot0)
	end
end
