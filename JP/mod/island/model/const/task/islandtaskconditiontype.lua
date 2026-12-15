local slot0_0
slot0_0 = class("IslandTaskConditionType")
slot0_0.GOT_ACHIEVEMENT = 1
slot0_0.FINISH_TASK = 2
slot0_0.EXIST_ABILITY = 3
slot0_0.MUTEX_TASK = 4
slot0_0.EXIST_ANY_ITEM = 6
slot0_0.EXIST_ALL_ITEM = 7
slot0_0.EXIST_ANY_COMMANDER_DRESS = 8
slot0_0.EXIST_ALL_COMMANDER_DRESS = 9

slot0_0.IsMatch = function(slot0)
	local slot2_1, slot3_1
	slot2_1 = slot0[2]
	slot3_1 = getProxy(IslandProxy)
	slot3_1 = slot3_1:GetIsland()

	return switch(slot0[1], {
		[slot0_0.GOT_ACHIEVEMENT] = function ()
			return slot3_1:GetAchievementAgency():IsGot(slot2_1)
		end,
		[slot0_0.FINISH_TASK] = function ()
			return slot3_1:GetTaskAgency():IsFinishTask(slot2_1)
		end,
		[slot0_0.EXIST_ABILITY] = function ()
			return slot3_1:GetAblityAgency():HasAbility(slot2_1)
		end,
		[slot0_0.MUTEX_TASK] = function ()
			return not slot3_1:GetTaskAgency():IsPassId(slot2_1)
		end,
		[slot0_0.EXIST_ANY_ITEM] = function ()
			local slot0_2
			slot0_2 = slot3_1
			slot0_2 = slot0_2:GetInventoryAgency()

			return underscore.any(slot2_1, function (slot0)
				return slot0_2:OwnItem(slot0)
			end)
		end,
		[slot0_0.EXIST_ALL_ITEM] = function ()
			local slot0_2
			slot0_2 = slot3_1
			slot0_2 = slot0_2:GetInventoryAgency()

			return underscore.all(slot2_1, function (slot0)
				return slot0_2:OwnItem(slot0)
			end)
		end,
		[slot0_0.EXIST_ANY_COMMANDER_DRESS] = function ()
			local slot0_2
			slot0_2 = slot3_1
			slot0_2 = slot0_2:GetDressUpAgency()

			return underscore.any(slot2_1, function (slot0)
				return slot0_2:CheckOwnDress(slot0)
			end)
		end,
		[slot0_0.EXIST_ALL_COMMANDER_DRESS] = function ()
			local slot0_2
			slot0_2 = slot3_1
			slot0_2 = slot0_2:GetDressUpAgency()

			return underscore.all(slot2_1, function (slot0)
				return slot0_2:CheckOwnDress(slot0)
			end)
		end
	}, function ()
		return false
	end)
end

return slot0_0
