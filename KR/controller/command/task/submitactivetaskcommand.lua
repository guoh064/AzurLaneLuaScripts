local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("SubmitActiveTaskCommand", pm.SimpleCommand)
slot1_0 = {
	59599
}

slot0.GetSubmitActivityTaskDone = function(slot0)
	return GAME.SUBMIT_ACTIVITY_TASK_DONE
end

slot0.GetSubMitActivityAwardDown = function(slot0)
	return GAME.SUBMIT_TASK_AWARD_DOWN
end

slot0.execute = function(slot0_1, slot1)
	local slot6, slot7, slot8, slot11, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot2_1 = slot2_1 or {}
	slot3_1 = slot2_1.callback
	slot4_1 = pg.activity_template[slot2_1.act_id].type
	slot5_1 = {}

	if table.contains(TotalTaskProxy.avatar_task_type, slot4_1) then
		-- Nothing
	elseif table.contains(TotalTaskProxy.activity_task_type, slot4_1) then
		for slot9, slot10 in ipairs(slot2_1.task_ids) do
			slot11 = getProxy(ActivityTaskProxy):getTaskVo(slot2_1.act_id, slot10)

			if slot11 then
				table.insert(slot5_1, slot11)
			end
		end
	elseif table.contains(TotalTaskProxy.normal_task_type, slot4_1) then
		for slot9, slot10 in ipairs(slot2_1.task_ids) do
			slot11 = getProxy(TaskProxy):getTaskById(slot10)

			if not getProxy(TaskProxy):isSubmitting(slot10) then
				getProxy(TaskProxy):addSubmittingTask(slot10)
				table.insert(slot5_1, slot11)
			end
		end
	end

	if not slot0_1:InTaskScene() then
		slot6, slot7 = slot0_1:filterOverflowTaskVOList(slot5_1)

		if slot7 then
			slot8 = pg.MsgboxMgr.GetInstance()

			slot8:ShowMsgBox({
				content = i18n("player_expResource_mail_fullBag"),
				onYes = function ()
					slot0_1:submitActivity(slot2_1, slot5_1, slot4_1, slot3_1)
				end,
				onNo = function ()
					if slot3_1 then
						slot3_1(false)
					end
				end
			})

			return
		end
	end

	slot0_1:submitActivity(slot2_1, slot5_1, slot4_1, slot3_1)
end

slot0.submitActivity = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(20205, {
		act_id = slot1_1.act_id,
		task_ids = slot1_1.task_ids
	}, 20206, function (slot0)
		local slot1, slot3, slot4, slot5, slot6
		if slot0.result == 0 then
			slot1 = {}

			if table.contains(TotalTaskProxy.avatar_task_type, slot3_1) then
				slot3 = pg.activity_event_avatarframe[pg.activity_template[slot1_1.act_id].config_id]
				slot4 = Clone(slot3.award_display)[1]
				slot5 = 0

				for slot9, slot10 in ipairs(slot1_1.task_ids) do
					slot5 = slot5 + slot0_1:getAwardNum(slot3, slot10)
				end

				slot6 = getProxy(ActivityProxy):RawGetActivityById(slot1_1.act_id)

				if slot6 then
					slot6.data1 = slot6.data1 + slot5
				end

				slot4[3] = slot5

				table.insert(slot1, Drop.Create(slot4))
				slot0_1:sendNotification(GAME.SUBMIT_AVATAR_TASK_DONE, {
					awards = slot1
				})
			elseif table.contains(TotalTaskProxy.activity_task_type, slot3_1) then
				for slot5, slot6 in ipairs(slot2_1) do
					slot0_1:updateTaskActivityData(slot6.id, slot1_1.act_id)
					slot0_1:updateTaskBagData(slot6.id, slot1_1.act_id)
					SubmitTaskCommand.OnSubmitSuccess(slot6)
				end

				if slot1_1.inIsland then
					slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK_IN_ISLAND_DONE, {
						dropData = IslandDropHelper.AddItems({
							drop_list = slot0.award_list
						}),
						actId = slot1_1.act_id
					})
				else
					slot1 = PlayerConst.addTranDrop(slot0.award_list, {})
					slot4 = slot0_1:GetSubmitActivityTaskDone()

					slot0_1:sendNotification(slot4, {
						awards = slot1,
						callback = slot1_1.awardCallback
					}, slot1_1.task_ids)
				end
			elseif table.contains(TotalTaskProxy.normal_task_type, slot3_1) then
				slot1 = PlayerConst.addTranDrop(slot0.award_list, {})

				for slot5 = #slot1, 1, -1 do
					if table.contains(slot1_0, slot1[slot5].id) then
						table.remove(slot1, slot5)
					end
				end

				for slot5, slot6 in ipairs(slot2_1) do
					slot0_1:updateTaskBagData(slot6.id, slot1_1.act_id)
					SubmitTaskCommand.OnSubmitSuccess(slot6)
					getProxy(TaskProxy):removeSubmittingTask(slot6.id)
				end

				slot4 = slot0_1:GetSubmitActivityTaskDone()

				slot0_1:sendNotification(slot4, {
					awards = slot1,
					callback = slot1_1.awardCallback
				}, slot1_1.task_ids)
			end

			slot4 = slot0_1:GetSubMitActivityAwardDown()

			slot0_1:sendNotification(slot4, {
				awards = slot1
			}, slot1_1.task_ids)

			if slot4_1 then
				slot4_1(true)
			end
		else
			if slot4_1 then
				slot4_1(false)
			end

			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

slot0.updateTaskActivityData = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(ActivityProxy):getActivityById(slot2)

	if slot3 then
		getProxy(ActivityTaskProxy):finishActTask(slot2, slot1)
		slot0:sendNotification(ActivityProxy.ACTIVITY_UPDATED, slot3)
	end
end

slot2_0 = {
	{
		6,
		1006
	},
	{
		16,
		1006
	}
}
slot3_0 = {
	{
		6,
		1007
	},
	{
		16,
		1007
	}
}

slot0.updateTaskBagData = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot12, slot13, slot15
	slot3 = pg.task_data_template[slot1]
	slot4 = tonumber(slot3.target_id)
	slot5 = slot3.type
	slot6 = slot3.sub_type

	if pg.activity_drop_type[slot4] then
		for slot10, slot11 in ipairs(slot2_0) do
			if slot5 == slot11[1] and slot6 == slot11[2] then
				slot12 = tonumber(slot3.target_id_2)
				slot13 = slot3.target_num
				slot15 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[slot4].activity_id)

				if slot15 then
					slot15:subVitemNumber(slot12, slot13)
					getProxy(ActivityProxy):updateActivity(slot15)
				end
			end
		end

		for slot10, slot11 in ipairs(slot3_0) do
			if slot5 == slot11[1] and slot6 == slot11[2] then
				slot13 = getProxy(ActivityProxy):getActivityById(pg.activity_drop_type[slot4].activity_id)

				if slot13 then
					for slot18, slot19 in ipairs(slot3.target_id_2) do
						slot13:subVitemNumber(slot19[1], slot19[2])
					end

					getProxy(ActivityProxy):updateActivity(slot13)
				end
			end
		end
	end
end

slot0.filterOverflowTaskVOList = function(slot0, slot1)
	local slot2, slot17
	slot2 = {}
	slot3 = getProxy(PlayerProxy):getData()
	slot5 = slot3.gold
	slot6 = slot3.oil
	slot7 = not LOCK_UR_SHIP and getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]) or 0
	slot8 = pg.gameset.max_gold.key_value
	slot9 = pg.gameset.max_oil.key_value
	slot10 = not LOCK_UR_SHIP and pg.gameset.urpt_chapter_max.description[2] or 0
	slot11 = false

	for slot15, slot16 in pairs(slot1) do
		slot17 = slot16:judgeOverflow(slot5, slot6, slot7)

		if not slot17 then
			table.insert(slot2, slot16)
		end

		if slot17 then
			slot11 = true
		end
	end

	return slot2, slot11
end

slot0.getAwardNum = function(slot0, slot1, slot2)
	local slot7
	for slot6 = 1, #AvatarFrameTask.fillter_task_type do
		slot7 = AvatarFrameTask.fillter_task_type[slot6]

		for slot12, slot13 in ipairs(slot1[slot7]) do
			if slot2 == slot13[1] then
				if slot7 == AvatarFrameTask.type_task_level then
					return slot13[6]
				elseif slot7 == AvatarFrameTask.type_task_ship then
					return slot13[4]
				end
			end
		end
	end

	print("找不到taskId:" .. slot2)

	return 0
end

slot0.InTaskScene = function(slot0)
	return getProxy(ContextProxy):getCurrentContext().mediator == TaskMediator
end

return slot0
