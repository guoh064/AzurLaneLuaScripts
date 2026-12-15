local slot0_0
slot0_0 = class("CryptolaliaDownloadMgr")
slot0_0.PROGRESS_FINISH = -99
slot0_0.PROGRESS_ERROR = -100

slot0_0.Ctor = function(slot0_1)
	slot0_1.callbacks = {}
	slot0_1.mgr = pg.CipherGroupMgr.GetInstance()

	slot0_1.mgr:SetCallBack({
		progressCB = function (slot0, slot1)
			if slot0_1.callbacks[slot0] then
				slot0_1.callbacks[slot0](slot0, slot1)
			end
		end,
		allFinishCB = function (slot0, slot1)
			warning("全部完成")
		end,
		singleFinshCB = function (slot0, slot1, slot2)
			if slot0_1.callbacks[slot0] then
				slot0_1.callbacks[slot0](slot0, slot0_0.PROGRESS_FINISH)

				slot0_1.callbacks[slot0] = nil
			end
		end,
		errorCB = function (slot0)
			warning(string.format("出错文件:%s", slot0))

			if slot0_1.callbacks[slot0] then
				slot0_1.callbacks[slot0](slot0, slot0_0.PROGRESS_ERROR)

				slot0_1.callbacks[slot0] = nil
			end
		end
	})
end

slot0_0.Request = function(slot0, slot1, slot2)
	slot0.callbacks[string.lower(slot1[#slot1])] = slot2
	slot4 = GroupHelper.GetGroupMgrByName("CIPHER")
	slot6 = table.concat(slot1, ",")

	if slot0.mgr:IsAnyFileInProgress() then
		slot0.mgr:AddFileList(slot1)
	else
		slot0.mgr:StartWithFileList(slot1)
	end
end

slot0_0.ReConnection = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1[#slot1]

	if slot0:IsDownloadState(slot3) then
		slot0.callbacks[string.lower(slot3)] = slot2
	end
end

slot0_0.IsDownloadState = function(slot0, slot1)
	local slot2, slot3
	slot1 = string.lower(slot1)
	slot2 = slot0.mgr.downloadList
	slot3 = slot0.mgr.curIndex

	for slot7 = slot3, #slot2 do
		if slot2[slot7] == slot1 then
			return true
		end
	end

	return false
end

slot0_0.Dispose = function(slot0)
	slot0.callbacks = {}

	slot0.mgr:SetCallBack({})
end

return slot0_0
