local slot0_0
slot0_0 = class("ActivityMedalGroup", import("model.vo.BaseVO"))
slot0_0.STATE_EXPIRE = -1
slot0_0.STATE_CLOSE = 0
slot0_0.STATE_ACTIVE = 1

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_medal_group
end

slot0_0.GetConfigID = function(slot0)
	return slot0.configId
end

slot0_0.Ctor = function(slot0, slot1)
	local slot2
	slot0.configId = slot1
	slot2 = slot0:GetMedalIds()
	slot0.medalList = {}

	for slot6, slot7 in ipairs(slot2) do
		slot0.medalList[slot7] = {
			id = slot7
		}
	end
end

slot0_0.GetMedalIds = function(slot0)
	return pg.activity_medal_template.get_id_list_by_group[slot0.configId]
end

slot0_0.IsMedalGroupCollectionGrey = function(slot0)
	return not getProxy(PlayerProxy):getData():getActivityMedalGroup()[slot0]
end

slot0_0.GetMedalGroupStateByID = function(slot0)
	local slot1, slot2, slot3, slot10
	slot1 = pg.activity_medal_group[slot0]
	slot2 = slot1.is_out_of_print

	if slot2 == 1 then
		return slot0_0.STATE_EXPIRE
	elseif slot2 == 0 then
		slot3 = false

		for slot7, slot8 in ipairs(slot1.activity_link) do
			slot10 = getProxy(ActivityProxy):getActivityById(slot8[2])

			if slot10 and not slot10:isEnd() then
				slot3 = true

				break
			end
		end

		if slot3 then
			return slot0_0.STATE_ACTIVE
		else
			return slot0_0.STATE_CLOSE
		end
	end
end

slot0_0.GetMedalGroupState = function(slot0)
	local slot1
	slot1 = slot0:getConfig("is_out_of_print")

	if slot1 == 1 then
		return slot0_0.STATE_EXPIRE
	elseif slot1 == 0 then
		if slot0:GetMedalGroupActivityConfig() then
			return slot0_0.STATE_ACTIVE
		else
			return slot0_0.STATE_CLOSE
		end
	end
end

slot0_0.GetMedalGroupActivityConfig = function(slot0)
	local slot7
	slot4 = "activity_link"

	for slot4, slot5 in ipairs(slot0:getConfig(slot4)) do
		slot7 = getProxy(ActivityProxy):getActivityById(slot5[2])

		if slot7 and not slot7:isEnd() then
			return slot5
		end
	end
end

slot0_0.GetMedalList = function(slot0)
	return slot0.medalList
end

slot0_0.UpdateMedal = function(slot0, slot1, slot2)
	slot0.medalList[slot1].timeStamp = slot2
end

slot0_0.GetAll = function(slot0_1)
	return underscore.all(slot0_1:GetMedalIds(), function (slot0)
		return slot0_1:OwnMedel(slot0)
	end)
end

slot0_0.OwnMedel = function(slot0, slot1)
	return slot0.medalList[slot1] and slot0.medalList[slot1].timeStamp and slot0.medalList[slot1].timeStamp ~= 0
end

slot0_0.GetGroupIDByMedalID = function(slot0)
	return pg.activity_medal_group[slot0].group
end

slot0_0.showTip = function(slot0)
	local slot1, slot4, slot5, slot6, slot10, slot13, slot14
	slot1 = pg.activity_medal_group[slot0]
	slot2 = slot1 and slot1.activity_link or {}
	slot3 = nil

	for slot7, slot8 in ipairs(slot2) do
		slot10 = getProxy(ActivityProxy):getActivityById(slot8[2])

		if slot10 and not slot10:isEnd() then
			slot3 = slot8[3]

			break
		end
	end

	if not slot3 then
		return false
	end

	slot4 = getProxy(TaskProxy)
	slot5 = 0
	slot6 = 0
	slot7 = #slot3

	for slot11, slot12 in ipairs(slot3) do
		slot13 = slot4:getTaskById(slot12)
		slot13 = slot13 or slot4:getFinishTaskById(slot12)

		if slot13 then
			slot14 = slot13:getTaskStatus()

			if slot14 == 1 then
				slot6 = slot6 + 1
				slot5 = slot5 + 1
			elseif slot14 == 2 then
				slot5 = slot5 + 1
			end
		end
	end

	return slot6 > 0
end

return slot0_0
