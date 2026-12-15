local slot0_0
slot0_0 = class("MainTechnologySequence")
slot0_0.DontNotifyBluePrintTaskAgain = false

slot0_0.Execute = function(slot0, slot1_1)
	local slot3, slot5, slot7, slot13
	slot3 = getProxy(TechnologyProxy):getBuildingBluePrint()

	if not slot3 then
		slot1_1()

		return
	end

	slot5 = false

	for slot9, slot10 in ipairs(slot3:getTaskIds()) do
		if slot3:getTaskOpenTimeStamp(slot10) <= pg.TimeMgr.GetInstance():GetServerTime() then
			slot13 = getProxy(TaskProxy):isFinishPrevTasks(slot10)

			if not (getProxy(TaskProxy):getTaskById(slot10) or getProxy(TaskProxy):getFinishTaskById(slot10)) and slot13 then
				slot5 = true

				slot0:TriggerTask(slot10)
			end
		end
	end

	if slot5 and not slot0_0.DontNotifyBluePrintTaskAgain then
		slot7 = pg.MsgboxMgr.GetInstance()

		slot7:ShowMsgBox({
			content = i18n("blueprint_task_update_tip", slot3:getShipVO():getConfig("name")),
			onYes = function ()
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPBLUEPRINT)
			end,
			onNo = function ()
				slot0_0.DontNotifyBluePrintTaskAgain = true

				slot1_1()
			end
		})
	else
		slot1_1()
	end
end

slot0_0.TriggerTask = function(slot0, slot1)
	if not getProxy(TaskProxy):isFinishPrevTasks(slot1) then
		return
	end

	pg.m02:sendNotification(GAME.TRIGGER_TASK, slot1)
end

return slot0_0
