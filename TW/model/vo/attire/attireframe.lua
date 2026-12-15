local slot0_0
slot0_0 = class("AttireFrame", import("..BaseVO"))
slot0_0.STATE_LOCK = 1
slot0_0.STATE_UNLOCKABLE = 2
slot0_0.STATE_UNLOCK = 3

slot0_0.attireFrameRes = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0.attireInfo[slot2]

	if slot1 then
		slot5 = getProxy(PlayerProxy):getRawData()
		slot3 = slot3 and (not HXSet.isHxPropose() or slot5:GetProposeShipId() == slot5.character)
	else
		slot3 = slot3 and not HXSet.isHxPropose()
	end

	if slot2 == AttireConst.TYPE_ICON_FRAME and slot4 == 0 and slot3 then
		slot5 = pg.ship_data_template[slot0.icon]

		if slot5 and ShipGroup.IsMetaGroup(slot5.group_type) then
			return "meta_propose"
		else
			return "propose"
		end
	elseif slot2 == AttireConst.TYPE_CHAT_FRAME then
		return slot1 and slot4 .. "_self" or slot4 .. "_other"
	else
		return slot4
	end
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot0.id

	slot0:updateData(slot1)
end

slot0_0.isNew = function(slot0)
	return slot0.new == true
end

slot0_0.clearNew = function(slot0)
	slot0.new = nil
end

slot0_0.updateData = function(slot0, slot1)
	slot0.endTime = slot1.end_time or slot1.time or -1
	slot0.new = slot1.isNew
end

slot0_0.getState = function(slot0)
	local slot1, slot2
	slot1 = slot0_0.STATE_LOCK
	slot2 = slot0:isOwned()

	if slot2 then
		slot1 = slot0_0.STATE_UNLOCK
	elseif not slot2 and slot0:canUnlock() then
		slot1 = slot0_0.STATE_UNLOCKABLE
	end

	return slot1
end

slot0_0.canUnlock = function(slot0)
	return false
end

slot0_0.isOwned = function(slot0)
	return slot0.endTime >= 0 and not slot0:isExpired()
end

slot0_0.isExpired = function(slot0)
	local slot1
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()

	return slot0:expiredType() and slot0:getExpiredTime() <= slot1
end

slot0_0.getExpiredTime = function(slot0)
	if slot0:expiredType() then
		return slot0.endTime
	end

	assert(false)
end

slot0_0.updateEndTime = function(slot0, slot1)
	slot0.endTime = slot1
end

slot0_0.expiredType = function(slot0)
	return slot0:getConfig("time_limit_type") == 1
end

slot0_0.getTimerKey = function(slot0)
	return slot0:getType() .. "_" .. slot0.id
end

slot0_0.getType = function(slot0)
	assert(false)
end

slot0_0.bindConfigTable = function(slot0)
	assert(false)
end

slot0_0.getDropType = function(slot0)
	assert(false)
end

return slot0_0
