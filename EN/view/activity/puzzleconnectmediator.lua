local slot0_0
slot0_0 = class("PuzzleConnectMediator", import("..base.ContextMediator"))
slot0_0.CMD_ACTIVITY = "PuzzleConnectMediator:cmd_activity"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CMD_ACTIVITY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
			activity_id = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLE_CONNECT).id,
			cmd = slot1.index,
			arg1 = slot1.config_id
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_OPERATION_DONE,
		ActivityProxy.ACTIVITY_SHOW_AWARDS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
		slot0.viewComponent:updateActivity()
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
	end
end

slot0_0.state_collection = 1
slot0_0.state_puzzle = 2
slot0_0.state_connection = 3
slot0_0.state_complete = 4

slot0_0.GetPuzzleActivityState = function(slot0, slot1)
	local slot3, slot4
	if not slot1 then
		return slot0_0.state_puzzle
	end

	slot3 = slot1.data2_list
	slot4 = slot1.data3_list

	if not table.contains(slot1.data1_list, slot0) then
		return slot0_0.state_collection
	elseif not table.contains(slot3, slot0) then
		return slot0_0.state_puzzle
	elseif not table.contains(slot4, slot0) then
		return slot0_0.state_connection
	else
		return slot0_0.state_complete
	end
end

slot0_0.GetRedTip = function()
	local slot0, slot1, slot3, slot5, slot7, slot12
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLE_CONNECT)

	if slot0 then
		slot1 = slot0:getConfig("config_data")
		slot2 = getProxy(PlayerProxy)
		slot3 = slot0.data1_list
		slot4 = slot0.data2_list
		slot5 = slot0.data3_list
		slot6 = slot0:getDayIndex()
		slot7 = 0

		for slot11 = 1, #slot1 do
			slot12 = slot1[slot11]

			if slot11 <= slot6 then
				if not table.contains(slot5, slot12) then
					if not table.contains(slot3, slot12) and slot11 == slot7 + 1 and pg.activity_tolove_jigsaw[slot12].need[3] <= slot2:getData():getResource(pg.activity_tolove_jigsaw[slot12].need[2]) then
						return true
					end
				elseif slot7 < slot11 then
					slot7 = slot11 or slot7
				end
			end
		end

		if #slot3 > #slot4 or #slot3 > #slot5 then
			return true
		end
	end

	return false
end

return slot0_0
