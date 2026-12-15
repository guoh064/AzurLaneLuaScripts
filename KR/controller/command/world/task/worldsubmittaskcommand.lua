slot0 = class("WorldSubmitTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot9_1
	slot3_1 = slot1:getBody().taskId
	slot4_1 = nowWorld()
	slot5_1 = slot4_1:GetInventoryProxy()
	slot6_1 = slot4_1:GetTaskProxy()
	slot7_1 = slot6_1:getTaskById(slot3_1)

	if not slot7_1 then
		return
	end

	slot8 = {}

	table.insert(slot8, function (slot0)
		local slot1, slot2
		slot1, slot2 = slot7_1:canSubmit()

		if slot1 then
			slot0()
		else
			pg.TipsMgr.GetInstance():ShowTips(slot2)
		end
	end)

	slot9_1 = slot7_1.config.complete_condition == WorldConst.TaskTypeSubmitItem and slot7_1.config.item_retrieve == 1

	if not slot7_1:IsAutoSubmit() and slot9_1 then
		table.insert(slot8, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("sub_item_warning"),
				items = {
					{
						type = DROP_TYPE_WORLD_ITEM,
						id = slot7_1.config.complete_parameter[1],
						count = slot7_1:getMaxProgress()
					}
				},
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot8, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(33207, {
			taskId = slot3_1
		}, 33208, function (slot0)
			local slot1, slot2, slot3, slot4, slot6, slot11
			if slot0.result == 0 then
				slot1 = function(slot0, slot1, slot2)
					local slot4, slot5
					slot3 = getProxy(BayProxy)
					slot4 = {}
					slot5 = {}

					for slot10, slot11 in ipairs(slot0:GetShipVOs()) do
						table.insert(slot4, slot11)

						slot12 = slot3:getShipById(slot11.id)

						slot12:setIntimacy(slot12:getIntimacy() + slot2)
						slot12:addExp(slot1)
						slot3:updateShip(slot12)
						table.insert(slot5, WorldConst.FetchShipVO(slot11.id))
					end

					return {
						oldships = slot4,
						newships = slot5
					}
				end

				slot2 = {}
				slot3 = slot0.exp
				slot4 = slot0.intimacy

				for slot9, slot10 in pairs(slot4_1:GetFleets()) do
					slot11 = slot1(slot10, slot3, slot4)

					if slot3 > 0 then
						table.insert(slot2, slot11)
					end
				end

				slot6 = PlayerConst.addTranDrop(slot0.drops)

				slot7_1:commited()
				slot6_1:updateTask(slot7_1)
				slot6_1:riseTaskFinishCount()
				slot4_1:UpdateProgress(slot7_1.config.complete_stage)

				if slot9_1 then
					slot5_1:RemoveItem(slot7_1.config.complete_parameter[1], slot7_1:getMaxProgress())
				end

				slot0_1:sendNotification(GAME.WORLD_SUMBMIT_TASK_DONE, {
					task = slot7_1,
					drops = slot6,
					expfleets = slot2
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("task_submitTask", slot0.result))
			end
		end)
	end)
end

return slot0
