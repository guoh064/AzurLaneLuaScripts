local slot0, slot1_0
pg = pg or {}
slot0 = pg
slot0.SplitPackDownloadMgr = singletonClass("SplitPackDownloadMgr")
slot1_0 = slot0.SplitPackDownloadMgr
slot1_0.State = {
	Success = 2,
	Fail = 3,
	None = 1
}

slot1_0.Init = function(slot0)
	slot0.isDownloading = false
	slot0.state = slot1_0.State.None
	slot0.hasShownTip = false
	slot0.message = ""
	slot0.progress = {
		curSize = 0,
		successCount = 0,
		failCount = 0,
		speed = "",
		totalSize = 0,
		totalCount = 0
	}
end

slot1_0.StartMainDownload = function(slot0_1)
	local slot1, slot3
	if not SplitPackHelper.Inst:IsSplitPackMode() then
		return
	end

	if slot0_1.progress == nil then
		slot0_1:Init()
	end

	if slot0_1.isDownloading then
		return
	end

	slot0_1.isDownloading = true
	slot0_1.state = slot1_0.State.None
	slot0_1.message = ""
	slot1 = GroupMainHelper.DefaultGroupName
	slot3 = BundleWizardUpdater.Inst:GetFileList({
		slot1
	})
	slot0_1.progress.successCount = 0
	slot0_1.progress.failCount = 0
	slot0_1.progress.totalCount = slot3.Count
	slot0_1.progress.curSize = 0
	slot0_1.progress.totalSize = GroupHelper.GetGroupSize(slot1)
	slot0_1.progress.speed = ""

	BundleWizardUpdater.Inst:StartUpdate(BundleWizardUpdater.Inst:CreateListInfo(slot1, slot3, nil, function (slot0, slot1)
		local slot3
		slot0_1.isDownloading = false
		slot3 = slot0 and slot1_0.State.Success or slot1_0.State.Fail
		slot0_1.state = slot3
		slot0_1.message = slot1 or ""
	end, function (slot0, slot1, slot2, slot3, slot4, slot5)
		slot0_1.isDownloading = true
		slot0_1.progress.successCount = slot0
		slot0_1.progress.failCount = slot1
		slot0_1.progress.totalCount = slot2
		slot0_1.progress.curSize = slot3
		slot0_1.progress.totalSize = slot4
		slot0_1.progress.speed = slot5 or ""
	end))
end

slot1_0.IsDownloading = function(slot0)
	return slot0.isDownloading
end

slot1_0.GetState = function(slot0)
	return slot0.state
end

slot1_0.GetProgress = function(slot0)
	return slot0.progress
end

slot1_0.GetTotalSize = function(slot0)
	return slot0.progress and slot0.progress.totalSize or 0
end

slot1_0.ShouldShowTip = function(slot0)
	return slot0.isDownloading and not slot0.hasShownTip
end

slot1_0.MarkTipShown = function(slot0)
	slot0.hasShownTip = true
end
