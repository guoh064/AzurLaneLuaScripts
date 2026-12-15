local slot0_0
slot0_0 = class("Favorite", import(".BaseVO"))
slot0_0.STATE_AWARD = 1
slot0_0.STATE_WAIT = 2
slot0_0.STATE_LOCK = 3
slot0_0.STATE_FETCHED = 4

slot0_0.Ctor = function(slot0, slot1)
	slot0.configId = slot1.id
	slot0.id = slot0.configId
	slot0.star = slot1.star
end

slot0_0.bindConfigTable = function(slot0)
	return pg.storeup_data_template
end

slot0_0.getStarCount = function(slot0, slot1)
	local slot2
	slot2 = 0
	slot6 = "char_list"

	for slot6, slot7 in pairs(slot0:getConfig(slot6)) do
		if slot1[slot7] then
			slot2 = slot2 + slot1[slot7].star
		end
	end

	return slot2
end

slot0_0.getNextAwardIndex = function(slot0, slot1)
	slot2 = 1

	if slot1[slot0.id] then
		slot2 = slot1[slot0.id] + 1
	end

	return slot2
end

slot0_0.isFetchAll = function(slot0, slot1)
	return (slot1[slot0.id] or 0) >= #slot0:getConfig("level")
end

slot0_0.canGetRes = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getNextAwardIndex(slot2)
	slot5 = slot0:getStarCount(slot1)
	slot6 = false

	if slot3 <= #slot0:getConfig("award_display") then
		slot6 = true

		if slot0:getConfig("level")[slot3] <= slot5 then
			return true
		end
	end

	return false, slot6
end

slot0_0.getState = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot2[slot0.id]
	slot4, slot5 = slot0:canGetRes(slot1, slot2)
	slot6 = slot0:isFetchAll(slot2)

	if slot4 then
		return slot0_0.STATE_AWARD
	elseif slot6 then
		return slot0_0.STATE_FETCHED
	else
		return slot5 and slot0_0.STATE_WAIT or slot0_0.STATE_LOCK
	end
end

slot0_0.getAwardState = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	slot4 = slot2[slot0.id] or 0
	slot6 = slot0:getConfig("award_display")

	if slot0:getConfig("level")[slot3] <= slot0:getStarCount(slot1) then
		return slot4 < slot3 and (slot6[slot3] and slot0_0.STATE_AWARD or slot0_0.STATE_LOCK) or slot0_0.STATE_FETCHED
	else
		return slot6[slot3] and slot0_0.STATE_WAIT or slot0_0.STATE_LOCK
	end
end

slot0_0.containShipGroup = function(slot0, slot1_1)
	return _.any(slot0:getConfig("award_display"), function (slot0)
		if slot0[1] == DROP_TYPE_SHIP and Ship.New({
			configId = slot0[2]
		}):getGroupId() == slot1_1 then
			return true
		end

		return false
	end)
end

return slot0_0
