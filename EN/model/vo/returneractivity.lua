local slot0_0
slot0_0 = class("ReturnerActivity", import(".Activity"))
slot0_0.TYPE_INVITER = 1
slot0_0.TYPE_RETURNER = 2

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.roleType = slot0.data1
end

slot0_0.IsPush = function(slot0)
	return slot0.data2_list[1] == 1
end

slot0_0.IsInviter = function(slot0)
	return slot0.roleType == slot0_0.TYPE_INVITER
end

slot0_0.IsReturner = function(slot0)
	return slot0.roleType == slot0_0.TYPE_RETURNER
end

slot0_0.ShouldAcceptTasks = function(slot0)
	if slot0:IsInviter() then
		return slot0:ShouldAcceptTasksIfInviter()
	elseif slot0:IsReturner() then
		return slot0:ShouldAcceptTasksIfReturner()
	end
end

slot0_0.ShouldAcceptTasksIfInviter = function(slot0)
	local slot1, slot4, slot5
	if slot0:IsPush() then
		slot1 = slot0:getDataConfigTable("tasklist")
		slot2 = slot0:getDayIndex()
		slot3 = getProxy(TaskProxy)
		slot4 = 0

		for slot8 = #slot1, 1, -1 do
			if slot0:GetTask(slot1[slot8]) then
				slot4 = slot8

				break
			end
		end

		slot5 = slot0:GetTask(slot1[slot4])

		if (not slot5 or slot5:isReceive()) and slot4 < slot2 and (slot4 ~= #slot1 or not slot5 or not slot5:isReceive()) then
			return true
		end
	end

	return false
end

slot0_0.GetTask = function(slot0, slot1)
	local slot2
	slot2 = getProxy(TaskProxy)

	return slot2:getTaskById(slot1) or slot2:getFinishTaskById(slot1)
end

slot0_0.ShouldAcceptTasksIfReturner = function(slot0_1)
	local slot3, slot5, slot1_1, slot4_1
	slot1_1 = slot0_1.data4

	if slot0_1.data2 == 0 then
		return false
	end

	if slot1_1 == 0 then
		return true
	end

	slot3 = slot0_1:getDataConfigTable("task_list")
	slot4_1 = getProxy(TaskProxy)
	slot5 = _.all(slot3[slot1_1], function (slot0)
		return slot4_1:getFinishTaskById(slot0) ~= nil
	end)

	return _.all(slot3[slot1_1], function (slot0)
		return slot4_1:getTaskById(slot0) == nil and slot4_1:getFinishTaskById(slot0) == nil
	end) or slot5 and not (slot1_1 == #slot3) and (function ()
		return slot1_1 < pg.TimeMgr.GetInstance():DiffDay(slot0_1:getStartTime(), pg.TimeMgr.GetInstance():GetServerTime()) + 1
	end)()
end

slot0_0.getDataConfigTable = function(slot0, slot1)
	if slot0:IsInviter() then
		return pg.activity_template_headhunting[slot0.id][slot1]
	elseif slot0:IsReturner() then
		return pg.activity_template_returnner[slot0.id][slot1]
	end
end

return slot0_0
