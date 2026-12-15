slot0 = class("QuickTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot8, slot3_1, slot5_1, slot6_1, slot7_1
	slot3_1 = slot1:getType()
	slot4 = nil
	slot5_1 = slot1:getBody()
	slot6_1 = getProxy(TaskProxy)
	slot7_1 = slot6_1:getTaskById(slot5_1)

	if not slot7_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("task_is_not_existence", slot5_1))

		if slot3_1 then
			slot3_1(false)
		end

		return
	end

	if getProxy(BagProxy):getItemCountById(Item.QUICK_TASK_PASS_TICKET_ID) < slot7_1:getConfig("quick_finish") then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		if slot3_1 then
			slot3_1(false)
		end

		return
	end

	if slot6_1:isSubmitting(slot5_1) then
		return
	else
		slot6_1:addSubmittingTask(slot5_1)
	end

	slot8 = {}

	if slot7_1:IsOverflowShipExpItem() then
		table.insert(slot8, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("player_expResource_mail_fullBag"),
				onYes = slot0,
				onNo = function ()
					slot6_1:removeSubmittingTask(slot5_1)

					if slot3_1 then
						slot3_1(false)
					end
				end
			})
		end)
	end

	seriesAsync(slot8, function ()
		local slot0, slot1, slot2, slot6
		slot0 = false
		slot1 = nil

		if slot7_1:isActivityTask() then
			slot1 = slot7_1:getActId()

			if table.contains(TotalTaskProxy.normal_task_type, pg.activity_template[slot1].type) then
				slot0 = true
			end
		end

		if slot0 then
			slot2 = pg.ConnectionMgr.GetInstance()
			slot6 = slot7_1

			slot2:Send(20207, {
				act_id = slot1,
				task_id = slot7_1.id,
				item_cost = slot6:getConfig("quick_finish")
			}, 20208, function (slot0)
				QuickTaskCommand.OnQuickTaskComplete(slot0, slot7_1, slot3_1)
			end)
		else
			slot2 = pg.ConnectionMgr.GetInstance()
			slot6 = slot7_1

			slot2:Send(20013, {
				id = slot7_1.id,
				item_cost = slot6:getConfig("quick_finish")
			}, 20014, function (slot0)
				QuickTaskCommand.OnQuickTaskComplete(slot0, slot7_1, slot3_1)
			end)
		end
	end)
end

slot0.OnQuickTaskComplete = function(slot0, slot1, slot2)
	local slot7, slot8, slot9
	getProxy(TaskProxy):removeSubmittingTask(slot1.id)

	if slot0.result == 0 then
		getProxy(BagProxy):removeItemById(tonumber(Item.QUICK_TASK_PASS_TICKET_ID), tonumber(slot1:getConfig("quick_finish")))
		QuickTaskCommand.AddGuildLivness(slot1)

		slot7 = PlayerConst.addTranDrop(slot0.award_list, {
			taskId = slot1.id
		})

		SubmitTaskCommand.OnSubmitSuccess(slot1)
		pg.TipsMgr.GetInstance():ShowTips(i18n("battlepass_task_quickfinish3"))
		pg.m02:sendNotification(GAME.SUBMIT_TASK_DONE, slot7, {
			slot1.id
		})

		slot8 = getProxy(ActivityProxy)
		slot9 = slot8:getActivityByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR)

		if slot9 and not slot9:isEnd() and table.contains(slot9:getConfig("config_data")[1] or {}, slot1.id) then
			slot8:monitorTaskList(slot9)
		end

		if slot2 then
			slot2(true)
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(errorTip("task_submitTask", slot0.result))

		if slot2 then
			slot2(false)
		end
	end
end

slot0.AddGuildLivness = function(slot0)
	local slot1, slot2, slot3, slot5
	if slot0:IsGuildAddLivnessType() then
		slot1 = getProxy(GuildProxy)
		slot2 = slot1:getData()
		slot3 = 0
		slot4 = false

		if slot2 and slot0:isGuildTask() then
			slot2:setWeeklyTaskFlag(1)

			slot5 = slot2:getWeeklyTask()

			if slot5 then
				slot3 = slot5:GetLivenessAddition()
			end

			slot4 = true
		elseif slot0:IsRoutineType() then
			slot3 = pg.guildset.new_daily_task_guild_active.key_value
		elseif slot0:IsWeeklyType() then
			slot3 = pg.guildset.new_weekly_task_guild_active.key_value
		end

		if slot2 and slot3 and slot3 > 0 then
			slot2:getMemberById(getProxy(PlayerProxy):getRawData().id):AddLiveness(slot3)

			slot4 = true
		end

		if slot4 then
			slot1:updateGuild(slot2)
		end
	end
end

return slot0
