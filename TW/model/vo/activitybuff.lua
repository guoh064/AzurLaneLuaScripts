local slot0_0, slot1_0
slot0_0 = class("ActivityBuff", import(".CommonBuff"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, {
		id = slot2,
		timestamp = slot3
	})

	slot0.activityId = slot1
end

slot0_0.IsActiveType = function(slot0)
	return true
end

slot1_0 = function(slot0, slot1, slot2)
	if slot1 == "<=" then
		return slot0 <= slot2
	elseif slot1 == "<" then
		return slot0 < slot2
	elseif slot1 == "==" then
		return slot0 == slot2
	elseif slot1 == ">=" then
		return slot2 <= slot0
	elseif slot1 == ">" then
		return slot2 < slot0
	end

	return false
end

slot0_0.isActivate = function(slot0)
	local slot1_1, slot2_1, slot4_1
	slot1_1 = getProxy(ActivityProxy)

	if not slot1_1:IsActivityNotEnd(slot0.activityId) then
		return false
	end

	slot2_1 = slot1_1:getActivityById(slot0.activityId)

	if ({
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = true,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = true
	})[slot2_1:getConfig("type")] and not ActivityPtData.New(slot2_1):isInBuffTime() then
		return false
	end

	slot4_1 = slot0_0.GetBenefitCondition(slot0:getConfig("benefit_condition"))

	if not slot4_1 then
		return true
	end

	return switch(slot4_1[1], {
		pt = function ()
			local slot0, slot1, slot2, slot3, slot5
			slot0, slot1, slot2, slot3 = unpack(slot4_1)
			slot5 = getProxy(PlayerProxy):getData()[pg.player_resource[slot1].name]
			slot5 = slot5 or 0

			return slot2 <= slot5 and slot5 < slot3
		end,
		lv = function ()
			return slot1_0(getProxy(PlayerProxy):getRawData().level, slot4_1[2], slot4_1[3])
		end,
		activity = function ()
			if not slot1_1:IsActivityNotEnd(slot4_1[2]) then
				return false
			end

			if slot2_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF or slot2_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2 then
				if slot4_1[3] ~= 0 then
					return true
				end

				return (slot2_1.data1KeyValueList[2][slot4_1[3][1]] or 1) == slot4_1[3][2]
			end

			return true
		end,
		chapter = function (slot0)
			return true
		end,
		dungeon = function (slot0)
			return true
		end
	}, function ()
		return false
	end)
end

slot0_0.checkChaper = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetBenefitCondition(slot0:getConfig("benefit_condition"))

	if not slot2 or slot2[1] ~= "chapter" then
		return true
	else
		return table.contains(slot2[2], slot1)
	end
end

slot0_0.checkDungeon = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.GetBenefitCondition(slot0:getConfig("benefit_condition"))

	if not slot2 or slot2[1] ~= "dungeon" then
		return true
	else
		return table.contains(slot2[2], slot1)
	end
end

slot0_0.getLeftTime = function(slot0)
	local slot1, slot2
	slot1 = pg.TimeMgr.GetInstance():GetServerTime()
	slot2 = getProxy(ActivityProxy)

	print("activityid is " .. slot0.activityId)

	return slot2:getActivityById(slot0.activityId).stopTime - slot1
end

slot0_0.GetBenefitCondition = function(slot0)
	local slot1
	slot1 = noEmptyStr(slot0)

	if not slot1 then
		return nil
	elseif type(slot1) == "string" then
		return {
			"item",
			tonumber(slot1)
		}
	elseif type(slot1) == "table" then
		return slot1
	else
		assert(false)
	end
end

return slot0_0
