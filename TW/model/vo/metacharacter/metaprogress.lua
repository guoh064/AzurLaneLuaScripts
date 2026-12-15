local slot0_0
slot0_0 = class("MetaProgress", import("..BaseVO"))
slot0_0.STATE_LESS_PT = 1
slot0_0.STATE_LESS_STORY = 2
slot0_0.STATE_CAN_AWARD = 3
slot0_0.STATE_CAN_FINISH = 4
slot0_0.STATE_GOT_SHIP = 5

slot0_0.bindConfigTable = function(slot0)
	return pg.ship_strengthen_meta
end

slot0_0.Ctor = function(slot0, slot1)
	local slot2, slot8
	slot0.id = slot1.id
	slot0.configId = slot0.id
	slot0.metaType = slot0:getConfig("type")
	slot0.actID = slot0:getConfig("activity_id")
	slot0.metaShipVO = nil

	if slot0:isPtType() then
		slot0.unlockPTNum = slot0:getConfig("synchronize")
		slot0.unlockPTLevel = nil
		slot0.metaPtData = MetaPTData.New({
			group_id = slot0.id
		})
		slot2 = nil

		for slot6, slot7 in ipairs(pg.world_joint_boss_template.all) do
			slot8 = pg.world_joint_boss_template[slot7]

			if slot8.meta_id == slot0.id then
				slot2 = slot8

				break
			end
		end

		if slot2 then
			slot0.timeConfig = slot2.state
		end
	end
end

slot0_0.updateMetaPtData = function(slot0, slot1)
	if slot0.metaPtData then
		slot0.metaPtData:Update(slot1)
	end
end

slot0_0.getSynRate = function(slot0)
	slot1, slot2, slot3 = slot0.metaPtData:GetResProgress()

	return slot1 / slot0.unlockPTNum
end

slot0_0.getStoryIndexList = function(slot0)
	return slot0:getConfig("unlock_story") or {
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	}
end

slot0_0.getCurLevelStoryIndex = function(slot0)
	slot1, slot2, slot3 = slot0.metaPtData:GetLevelProgress()

	return slot0:getStoryIndexList()[slot1]
end

slot0_0.isFinishCurLevelStory = function(slot0)
	local slot1
	slot1 = slot0:getCurLevelStoryIndex()
	slot2 = false

	if slot1 == 0 then
		slot2 = true
	else
		slot3 = pg.NewStoryMgr.GetInstance()

		if slot3:IsPlayed(slot3:StoryName2StoryId(slot1)) then
			slot2 = true
		end
	end

	return slot2
end

slot0_0.getCurLevelStoryName = function(slot0)
	return pg.memory_template[slot0:getCurLevelStoryIndex()].title
end

slot0_0.isCanGetAward = function(slot0)
	local slot2, slot4
	slot1 = slot0.metaPtData:CanGetAward()
	slot2 = slot0:getCurLevelStoryIndex()
	slot3 = false

	if slot2 == 0 then
		slot3 = true
	else
		slot4 = pg.NewStoryMgr.GetInstance()
		slot6 = slot4:GetStoryByName("index")[slot2]

		if slot4:IsPlayed(slot2) then
			slot3 = true
		end
	end

	return slot1 and slot3
end

slot0_0.getMetaProgressPTState = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0.metaPtData:CanGetAward()
	slot2 = slot0:isFinishCurLevelStory()
	slot3 = slot0:isUnlocked()
	slot4 = slot0.metaPtData.level + 1

	if slot4 < slot0.unlockPTLevel then
		if not slot1 then
			return slot0_0.STATE_LESS_PT
		elseif slot2 == false then
			return slot0_0.STATE_LESS_STORY
		elseif slot2 == true then
			return slot0_0.STATE_CAN_AWARD
		end
	elseif slot4 == slot0.unlockPTLevel then
		if not slot1 then
			return slot0_0.STATE_LESS_PT
		elseif slot2 == false then
			return slot0_0.STATE_LESS_STORY
		elseif slot2 == true then
			return slot0_0.STATE_CAN_FINISH
		end
	elseif slot0.unlockPTLevel < slot4 then
		return slot0_0.STATE_GOT_SHIP
	end
end

slot0_0.IsGotAllAwards = function(slot0)
	return slot0:isInAct() and slot0:isInArchive() and not slot0.metaPtData:CanGetNextAward()
end

slot0_0.getRepairRateFromMetaCharacter = function(slot0)
	assert(slot0.metaShipVO, "metaShipVO is null")

	slot1 = slot0.metaShipVO.metaCharacter

	assert(slot1, "metaCharacterVO is null")

	return slot1:getRepairRate()
end

slot0_0.isPtType = function(slot0)
	return slot0.metaType == MetaCharacterConst.Meta_Type_Act_PT
end

slot0_0.isPassType = function(slot0)
	return slot0.metaType == MetaCharacterConst.Meta_Type_Pass
end

slot0_0.isBuildType = function(slot0)
	return slot0.metaType == MetaCharacterConst.Meta_Type_Build
end

slot0_0.isInAct = function(slot0)
	local slot2, slot3
	if slot0:isPtType() then
		return WorldBossConst.IsCurrBoss(slot0.id)
	elseif slot0:isPassType() or slot0:isBuildType() then
		slot2 = getProxy(ActivityProxy)
		slot3 = slot2
		slot2 = slot2.getActivityById(slot3, slot0:getConfig("activity_id"))

		return slot2 and not slot2:isEnd()
	end
end

slot0_0.isInArchive = function(slot0)
	return WorldBossConst.IsAchieveBoss(slot0.id)
end

slot0_0.isUnlocked = function(slot0)
	return slot0.metaShipVO ~= nil
end

slot0_0.isShow = function(slot0)
	slot1 = slot0:isInAct()
	slot2 = slot0:isInArchive()
	slot4 = true

	if slot0:isUnlocked() then
		return true
	elseif slot2 then
		return true
	elseif slot1 then
		if slot0:isPtType() and slot4 then
			return true
		elseif slot0:isPassType() or slot0:isBuildType() then
			return true
		else
			return false
		end
	else
		return false
	end
end

slot0_0.getMetaShipFromBayProxy = function(slot0)
	slot1 = getProxy(BayProxy):getMetaShipByGroupId(slot0.configId)
	slot0.metaShipVO = slot1

	return slot1
end

slot0_0.getShip = function(slot0)
	return slot0.metaShipVO
end

slot0_0.updateShip = function(slot0, slot1)
	assert(slot1, "metaShipVO can not be null!")

	slot0.metaShipVO = slot1
end

slot0_0.setDataBeforeGet = function(slot0)
	local slot2
	slot0.metaShipVO = slot0:getMetaShipFromBayProxy()

	if slot0:isPtType() and slot0.metaPtData and not slot0.unlockPTLevel then
		for slot5, slot6 in ipairs(slot0.metaPtData.targets) do
			if slot6 == slot0.unlockPTNum then
				slot0.unlockPTLevel = slot5

				break
			end
		end
	end

	if (slot0:isPassType() or slot0:isBuildType()) and not slot0.timeConfig then
		slot2 = getProxy(ActivityProxy):getActivityById(slot0:getConfig("activity_id"))

		if slot2 then
			slot0.timeConfig = {
				slot2:getConfig("time")[2],
				slot2:getConfig("time")[3]
			}
		end
	end
end

slot0_0.updateDataAfterAddShip = function(slot0)
	slot0.metaShipVO = slot0:getMetaShipFromBayProxy()
end

slot0_0.addPT = function(slot0, slot1)
	if slot0:isPtType() and slot0.metaPtData then
		slot0.metaPtData:addPT(slot1)
	end
end

slot0_0.updatePTLevel = function(slot0, slot1)
	if slot0:isPtType() and slot0.metaPtData then
		slot0.metaPtData:updateLevel(slot1)
	end
end

slot0_0.getPaintPathAndName = function(slot0)
	slot2, slot3 = MetaCharacterConst.GetMetaCharacterPaintPath(slot0.configId, slot0:isUnlocked())

	return slot2, slot3
end

slot0_0.getBannerPathAndName = function(slot0)
	slot1, slot2 = MetaCharacterConst.GetMetaCharacterBannerPath(slot0.configId)

	return slot1, slot2
end

slot0_0.getBGNamePathAndName = function(slot0)
	slot1, slot2 = MetaCharacterConst.GetMetaCharacterNamePath(slot0.configId)

	return slot1, slot2
end

slot0_0.getPtIconPath = function(slot0)
	assert(slot0:isPtType() and slot0.metaPtData)

	return Item.getConfigData(slot0.metaPtData.resId).icon
end

return slot0_0
