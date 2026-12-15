local slot0_0
slot0_0 = class("SenrankaguraMedalMediator", import("..base.ContextMediator"))
slot0_0.SUBMIT_TASK_ALL = "activity submit task all"
slot0_0.SUBMIT_TASK = "activity submit task "
slot0_0.TASK_GO = "task go "

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SUBMIT_TASK, function (slot0, slot1)
		local slot2
		slot0_1.displayAwards = {}
		slot2 = slot0_1

		slot2:sendNotification(GAME.SUBMIT_TASK, slot1, function (slot0)
			if not slot0 then
				-- Nothing
			end
		end)
	end)
	slot0_1:bind(slot0_0.SUBMIT_TASK_ALL, function (slot0, slot1)
		local slot2, slot3, slot9, slot10, slot4_2
		slot2 = getProxy(TaskProxy)
		slot3 = false
		slot4_2 = {}

		for slot8 = 1, #slot1 do
			slot9 = slot2:getTaskById(slot1[slot8])

			table.insert(slot4_2, slot9)

			if not slot9 then
				return
			end

			if not slot3 and slot9:IsOverflowShipExpItem() then
				slot3 = true
				slot10 = pg.MsgboxMgr.GetInstance()

				slot10:ShowMsgBox({
					content = i18n("player_expResource_mail_fullBag"),
					onYes = function ()
						slot0_1.displayAwards = {}

						slot0_1:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
							resultList = slot4_2
						})
					end,
					onNo = function ()
					end
				})
			end
		end

		if not slot3 then
			slot0_1.displayAwards = {}

			slot0_1:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
				resultList = slot4_2
			})
		end
	end)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_TASK_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		ActivityProxy.ACTIVITY_SHOW_AWARDS,
		GAME.MEMORYBOOK_UNLOCK_DONE,
		GAME.MEMORYBOOK_UNLOCK_AWARD_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_TASK_DONE then
		if #slot3 > 0 then
			for slot7 = 1, #slot3 do
				if slot3[slot7].configId ~= slot0.viewComponent.ptId then
					table.insert(slot0.displayAwards, slot3[slot7])
				end
			end
		end

		slot0:checkShowTaskAward()
	elseif slot2 == GAME.ACTIVITY_UPDATED then
		-- Nothing
	elseif slot2 == GAME.MEMORYBOOK_UNLOCK_DONE then
		slot0.viewComponent:updateUI()
	elseif slot2 == ActivityProxy.ACTIVITY_SHOW_AWARDS then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards, slot3.callback)
		slot0.viewComponent:updateUI()
	elseif slot2 == GAME.MEMORYBOOK_UNLOCK_AWARD_DONE then
		-- Nothing
	end
end

slot0_0.checkShowTaskAward = function(slot0)
	if #slot0.displayAwards > 0 then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot0.displayAwards)
	end

	slot0.viewComponent:updateUI()

	slot0.displayAwards = {}
end

return slot0_0
