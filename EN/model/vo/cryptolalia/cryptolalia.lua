local slot0_0, slot1_0
slot0_0 = class("Cryptolalia", import("model.vo.BaseVO"))
slot0_0.STATE_LOCK = 1
slot0_0.STATE_DOWNLOADABLE = 2
slot0_0.STATE_PLAYABLE = 3
slot0_0.STATE_DOWNLOADING = 4
slot0_0.COST_TYPE_GEM = 1
slot0_0.COST_TYPE_TICKET = 2
slot0_0.LANG_TYPE_JP = 0
slot0_0.LANG_TYPE_CH = 1

slot0_0.GetAssetBundlePath = function(slot0)
	return PathMgr.getAssetBundle(slot0_0.BuildCpkPath(slot0))
end

slot0_0.GetSubtitleAssetBundlePath = function(slot0)
	return PathMgr.getAssetBundle(slot0_0.BuildSubtitlePath(slot0))
end

slot0_0.BuildCpkPath = function(slot0)
	return "originsource/cipher/" .. string.lower(slot0) .. ".cpk"
end

slot0_0.BuildSubtitlePath = function(slot0)
	return "originsource/cipher/" .. string.lower(slot0) .. ".txt"
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot1.id
	slot0.lock = true
	slot0.sizes = {}
end

slot0_0.GetState = function(slot0, slot1)
	if not slot0:IsLock() then
		if slot0:IsDownloadRes(slot1) then
			return slot0_0.STATE_PLAYABLE
		else
			return slot0_0.STATE_DOWNLOADABLE
		end
	else
		return slot0_0.STATE_LOCK
	end
end

slot0_0.IsEmpty = function(slot0)
	return slot0 == nil or slot0 == ""
end

slot0_0.GetDefaultLangType = function(slot0)
	if PLATFORM_CODE == PLATFORM_CH or PLATFORM_CHT then
		if not slot0_0.IsEmpty(slot0:GetCnCpkName()) then
			return slot0_0.LANG_TYPE_CH
		end

		if not slot0_0.IsEmpty(slot0:GetJpCpkName()) then
			return slot0_0.LANG_TYPE_JP
		end
	else
		if not slot0_0.IsEmpty(slot0:GetJpCpkName()) then
			return slot0_0.LANG_TYPE_JP
		end

		if not slot0_0.IsEmpty(slot0:GetCnCpkName()) then
			return slot0_0.LANG_TYPE_CH
		end
	end
end

slot0_0.IsDownloadableState = function(slot0, slot1)
	return slot0:GetState(slot1) == slot0_0.STATE_DOWNLOADABLE
end

slot0_0.IsPlayableState = function(slot0, slot1)
	return slot0:GetState(slot1) == slot0_0.STATE_PLAYABLE
end

slot0_0.IsDownloadRes = function(slot0, slot1)
	return pg.CipherGroupMgr.GetInstance():isCipherExist(slot0_0.BuildCpkPath(slot0:GetCpkName(slot1)))
end

slot0_0.IsDownloadAllRes = function(slot0)
	if slot0:IsMultiVersion() then
		return slot0:IsDownloadRes(slot0_0.LANG_TYPE_CH) and slot0:IsDownloadRes(slot0_0.LANG_TYPE_JP)
	elseif slot0:OnlyChVersion() then
		return slot0:IsDownloadRes(slot0_0.LANG_TYPE_CH)
	elseif slot0:OnlyJpVersion() then
		return slot0:IsDownloadRes(slot0_0.LANG_TYPE_JP)
	end
end

slot0_0.IsLockState = function(slot0, slot1)
	return slot0:GetState(slot1) == slot0_0.STATE_LOCK
end

slot0_0.Unlock = function(slot0)
	slot0.lock = false
end

slot0_0.IsLock = function(slot0)
	return slot0.lock
end

slot0_0.bindConfigTable = function(slot0)
	return pg.soundstory_template
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetDescription = function(slot0)
	return slot0:getConfig("overview")
end

slot0_0.GetCnCvAuthor = function(slot0)
	return slot0:getConfig("CV_CN")
end

slot0_0.GetJpCvAuthor = function(slot0)
	return slot0:getConfig("CV_JP")
end

slot0_0.GetCvAuthor = function(slot0, slot1)
	if slot1 == slot0_0.LANG_TYPE_CH then
		return slot0:GetCnCvAuthor()
	elseif slot1 == slot0_0.LANG_TYPE_JP then
		return slot0:GetJpCvAuthor()
	end
end

slot0_0.GetShipGroupId = function(slot0)
	return slot0:getConfig("ship_id")
end

slot0_0.IsSameGroup = function(slot0, slot1)
	return slot0:GetShipGroupId() == slot1
end

slot0_0.GetShipName = function(slot0)
	return HXSet.hxLan(ShipGroup.getDefaultShipConfig(slot0:GetShipGroupId()).name)
end

slot0_0.ShipIcon = function(slot0)
	return pg.ship_skin_template[ShipGroup.getDefaultShipConfig(slot0:GetShipGroupId()).skin_id].prefab
end

slot0_0.GetCnAudition = function(slot0)
	return slot0:getConfig("audition_resource_CN")
end

slot0_0.GetJpAudition = function(slot0)
	return slot0:getConfig("audition_resource_JP")
end

slot0_0.GetAudition = function(slot0, slot1)
	if slot1 == slot0_0.LANG_TYPE_CH then
		return slot0:GetCnAudition()
	elseif slot1 == slot0_0.LANG_TYPE_JP then
		return slot0:GetJpAudition()
	end
end

slot0_0.GetAuditionVoice = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetAudition(slot1)

	if slot1 == slot0_0.LANG_TYPE_CH then
		return slot2 .. "-CN"
	elseif slot1 == slot0_0.LANG_TYPE_JP then
		return slot2 .. "-JP"
	end
end

slot0_0.GetAuditionTitle = function(slot0)
	return slot0:getConfig("audition_text")
end

slot0_0.GetCnCpkName = function(slot0)
	return slot0:getConfig("story_resource_CN")
end

slot0_0.GetJpCpkName = function(slot0)
	return slot0:getConfig("story_resource_JP")
end

slot0_0.GetCpkName = function(slot0, slot1)
	if slot1 == slot0_0.LANG_TYPE_CH then
		return slot0:GetCnCpkName()
	elseif slot1 == slot0_0.LANG_TYPE_JP then
		return slot0:GetJpCpkName()
	end
end

slot0_0.IsMultiVersion = function(slot0)
	return not slot0_0.IsEmpty(slot0:GetCnCpkName()) and not slot0_0.IsEmpty(slot0:GetJpCpkName())
end

slot0_0.OnlyChVersion = function(slot0)
	return not slot0_0.IsEmpty(slot0:GetCnCpkName()) and slot0_0.IsEmpty(slot0:GetJpCpkName())
end

slot0_0.OnlyJpVersion = function(slot0)
	return not slot0_0.IsEmpty(slot0:GetJpCpkName()) and slot0_0.IsEmpty(slot0:GetCnCpkName())
end

slot0_0.ExistLang = function(slot0, slot1)
	return not slot0_0.IsEmpty(slot0:GetCpkName(slot1))
end

slot0_0.GetIcon = function(slot0)
	return slot0:getConfig("story_pic")
end

slot0_0.GetCost = function(slot0, slot1)
	return slot0:GetCostList()[slot1]
end

slot0_0.GetCostList = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("cost" .. slot0_0.COST_TYPE_GEM)
	slot2 = slot0:getConfig("cost" .. slot0_0.COST_TYPE_TICKET)

	return {
		[slot0_0.COST_TYPE_GEM] = {
			type = slot1[1],
			id = slot1[2],
			count = slot1[3]
		},
		[slot0_0.COST_TYPE_TICKET] = {
			type = slot2[1],
			id = slot2[2],
			count = slot2[3]
		}
	}
end

slot0_0.InTime = function(slot0)
	return pg.TimeMgr.GetInstance():inTime(slot0:getConfig("time"))
end

slot0_0.IsExpired = function(slot0)
	return not slot0:InTime()
end

slot0_0.GetSortIndex = function(slot0)
	return slot0:getConfig("order")
end

slot0_0.IsForever = function(slot0)
	local slot1
	slot1 = slot0:getConfig("time")

	return type(slot1) == "string" and slot1 == "always"
end

slot0_0.GetExpiredTimeStr = function(slot0)
	local slot5
	if slot0:InTime() and not slot0:IsForever() then
		slot5 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0:getConfig("time")[3]) - pg.TimeMgr.GetInstance():GetServerTime()

		return slot5 <= 0 and "" or skinTimeStamp(slot5)
	else
		return ""
	end
end

slot1_0 = function(slot0)
	local slot1, slot2
	slot1 = io.open(slot0, "rb")

	if slot1 then
		slot2 = slot1:seek("end")

		slot1:close()

		return slot2
	else
		return nil
	end
end

slot0_0.ExistLocalFile = function(slot0, slot1)
	return PathMgr.FileExists(slot0_0.GetAssetBundlePath(slot0:GetCpkName(slot1)))
end

slot0_0.ExistLocalSubtitleFile = function(slot0, slot1)
	return PathMgr.FileExists(slot0_0.GetSubtitleAssetBundlePath(slot0:GetCpkName(slot1)))
end

slot0_0.GetResSize = function(slot0, slot1)
	local slot2, slot4, slot5
	if not slot0:IsDownloadRes(slot1) then
		return ""
	end

	if not slot0.sizes[slot1] and slot0:ExistLocalFile(slot1) then
		slot2 = slot0:GetCpkName(slot1)
		slot4 = slot1_0(slot0_0.GetAssetBundlePath(slot2))
		slot5 = 0

		if slot0:ExistLocalSubtitleFile(slot1) then
			slot5 = slot1_0(slot0_0.GetSubtitleAssetBundlePath(slot2))
		end

		slot0.sizes[slot1] = HashUtil.BytesToString(slot4 + slot5)
	end

	return slot0.sizes[slot1] or 0
end

slot0_0.GetCaptionsColor = function(slot0)
	return slot0:getConfig("captions_color")
end

return slot0_0
