slot0 = class("ActivityDrawAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)

	if not slot3_1 or slot3_1:isEnd() then
		return
	end

	slot4 = switch(slot2_1.op, {
		set_list = function ()
			if not slot3_1:CheckList(slot2_1.list) then
				return nil
			end

			return {
				cmd = 1,
				arg1 = 0,
				arg2 = 0,
				activity_id = slot2_1.activity_id,
				arg_list = underscore.to_array(slot2_1.list)
			}
		end,
		do_draw = function ()
			if slot3_1:GetDrawTimes() < slot2_1.count then
				return nil
			end

			return {
				cmd = 2,
				arg2 = 0,
				activity_id = slot2_1.activity_id,
				arg1 = slot2_1.count,
				arg_list = {}
			}
		end,
		count_award = function ()
			if not slot3_1:CanCountAward(slot2_1.target_id) then
				return nil
			end

			return {
				cmd = 3,
				arg2 = 0,
				activity_id = slot2_1.activity_id,
				arg1 = slot2_1.target_id,
				arg_list = {}
			}
		end
	}, function ()
		assert(false, "error draw award activity cmd:" .. slot2_1.op)
	end)

	if not slot4 then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, slot4, 11203, function (slot0_2)
		local slot1
		if slot0_2.result == 0 then
			local slot2_2, slot3_2
			slot1 = IslandDropHelper.AddItems({
				drop_list = slot0_2.award_list
			})
			slot2_2 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)
			slot3_2 = {}

			switch(slot2_1.op, {
				set_list = function ()
					slot2_2:SetList(slot2_1.list)
				end,
				do_draw = function ()
					slot3_2 = underscore.to_array(slot0_2.number)

					slot2_2:ResultDraw(slot3_2)
				end,
				count_award = function ()
					slot3_2 = {
						slot2_1.target_id
					}

					slot2_2:CountAward(slot2_1.target_id)
				end
			}, function ()
				assert(false, "error draw award activity cmd:" .. slot2_1.op)
			end)
			getProxy(ActivityProxy):updateActivity(slot2_2)
			slot0_1:sendNotification(GAME.ACTIVITY_DRAW_AWARD_OPERATION_DONE, {
				op = slot2_1.op,
				dropData = slot1,
				awards = slot3_2
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0_2.result] .. slot0_2.result)
	end)
end

return slot0
