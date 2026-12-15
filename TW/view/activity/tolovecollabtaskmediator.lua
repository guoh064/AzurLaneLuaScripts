local slot0_0
slot0_0 = class("ToLoveCollabTaskMediator", import("view.base.ContextMediator"))
slot0_0.ON_TASK_GO = "event on task go"
slot0_0.ON_TASK_SUBMIT = "event on task submit"
slot0_0.ON_TASK_SUBMIT_ONESTEP = "event on task submit one step"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT, function (slot0, slot1_2, slot2_2)
		seriesAsync({
			function (slot0)
				local slot5
				slot0_1.awardIndex = 0
				slot0_1.showAwards = {}
				slot5 = slot1_2

				slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
					act_id = slot5:getActId(),
					task_ids = {
						slot1_2.id
					}
				}, slot2_2)
			end
		}, function ()
		end)
	end)
	slot0_1:bind(slot0_0.ON_TASK_SUBMIT_ONESTEP, function (slot0, slot1_2)
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot0_1:getSubmitDatas(slot1_2)
				slot0_1.awardIndex = 0
				slot0_1.showAwards = {}

				for slot5, slot6 in pairs(slot1) do
					slot0_1.awardIndex = slot0_1.awardIndex + 1

					slot0_1:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
						act_id = slot5,
						task_ids = slot6
					})
				end
			end
		}, function ()
		end)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		GAME.ACTIVITY_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		if slot0_1.awardIndex > 0 then
			slot0_1.awardIndex = slot0_1.awardIndex - 1
		end

		for slot7, slot8 in ipairs(slot3.awards) do
			table.insert(slot0_1.showAwards, slot8)
		end

		if slot0_1.awardIndex == 0 then
			slot4 = slot0_1.viewComponent

			slot4:emit(BaseUI.ON_ACHIEVE, slot0_1.showAwards, function ()
				slot0_1.viewComponent:Show()
			end)

			slot0_1.showAwards = {}
		end
	elseif slot2 == GAME.ACTIVITY_UPDATED then
		slot0_1.viewComponent:Show()
	end
end

slot0_0.getSubmitDatas = function(slot0, slot1)
	local slot3, slot8, slot9, slot10
	slot2 = getProxy(TaskProxy)
	slot3 = {}

	for slot7 = 1, #slot1 do
		slot8 = slot1[slot7]
		slot9 = slot2:getTaskById(slot8)

		if slot9 and slot9:getActId() then
			slot10 = slot9:getActId()

			if not slot3[slot10] then
				slot3[slot10] = {}
			end

			table.insert(slot3[slot10], slot8)
		end
	end

	return slot3
end

slot0_0.GetTaskRedTip = function()
	local slot0, slot7
	slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.TOLOVE_TASK_ID)

	if slot0 and not slot0:isEnd() then
		for slot5, slot6 in pairs(slot0:getConfig("config_data")) do
			slot7 = getProxy(TaskProxy):getTaskVO(slot6)

			if slot7 and slot7:getTaskStatus() == 1 then
				return true
			end
		end
	end

	return false
end

return slot0_0
