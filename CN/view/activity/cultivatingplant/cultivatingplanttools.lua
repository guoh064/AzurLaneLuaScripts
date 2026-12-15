local slot0_0
slot0_0 = {
	GetTaskIDList = function ()
		local slot0
		slot0 = {}

		for slot4, slot5 in ipairs(pg.task_data_template.get_id_list_by_sub_type[1070]) do
			if table.keyof(pg.task_data_template.get_id_list_by_type[6], slot5) then
				table.insert(slot0, slot5)
			end
		end

		for slot4, slot5 in ipairs(pg.task_data_template.get_id_list_by_sub_type[1071]) do
			if table.keyof(pg.task_data_template.get_id_list_by_type[6], slot5) then
				table.insert(slot0, slot5)
			end
		end

		table.sort(slot0, function (slot0, slot1)
			return slot0 < slot1
		end)

		return slot0
	end
}

slot0_0.NeedShowRedPoint = function()
	local slot1, slot7, slot8
	slot1 = getProxy(TaskProxy)

	for slot5, slot6 in ipairs(slot0_0.GetTaskIDList()) do
		slot7 = slot1:getTaskVO(slot6)

		if slot7 then
			slot8 = slot7:isReceive()

			if slot7:isFinish() and not slot8 then
				return true
			end
		end
	end

	return false
end

slot0_0.IsPopActivity = function(slot0)
	local slot2, slot8, slot9
	slot2 = getProxy(TaskProxy)

	for slot6, slot7 in ipairs(slot0_0.GetTaskIDList()) do
		slot8 = slot2:getTaskVO(slot7)

		if slot8 and tonumber(slot8:getConfig("target_id")) == slot0 then
			slot9 = slot8:isReceive()

			if slot8:isFinish() and not slot9 then
				return true
			end
		end
	end

	return false
end

return slot0_0
