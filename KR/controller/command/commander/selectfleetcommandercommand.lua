slot0 = class("SelectFleetCommanderCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot6, slot7, slot8, slot10, slot11, slot12, slot14, slot16, slot3_1, slot4_1, slot5_1, slot9_1, slot13_1, slot15_1, slot17_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.fleetId
	slot4_1 = slot2.pos
	slot5_1 = slot2.commanderId
	slot6 = slot2.callback
	slot7 = getProxy(FleetProxy):getFleetById(slot3_1)
	slot8 = slot7:getCommanderByPos(slot4_1)
	slot9_1 = slot7:getCommanders()

	if not slot8 or slot8.id ~= slot5_1 then
		slot10 = getProxy(CommanderProxy):getCommanderById(slot5_1)

		for slot14, slot15_1 in pairs(slot9_1) do
			if slot15_1.groupId == slot10.groupId and slot14 ~= slot4_1 and slot5_1 ~= slot15_1.id then
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_select_same_group"))

				return
			end
		end
	end

	slot11 = function(slot0)
		local slot1, slot2
		slot1 = slot4_1 == 2 and 1 or 2
		slot2 = slot9_1[slot1]

		if slot2 and slot2.id == slot0 then
			return true, slot1
		end

		return false
	end

	slot12 = {}
	slot13_1 = true
	slot14, slot15_1 = (function (slot0)
		for slot5, slot6 in ipairs(getProxy(FleetProxy):getCommanders()) do
			if slot6.fleetId ~= slot3_1 and slot6.commanderId == slot0 then
				return true, slot6
			end
		end

		return false
	end)(slot5_1)

	if slot14 then
		table.insert(slot12, function (slot0_2)
			local slot3
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("comander_repalce_tip", Fleet.DEFAULT_NAME[slot15_1.fleetId], slot15_1.pos == 1 and i18n("commander_main_pos") or i18n("commander_assistant_pos")),
				onYes = function ()
					pg.m02:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
						commanderId = 0,
						fleetId = slot15_1.fleetId,
						pos = slot15_1.pos,
						callback = slot0_2
					})
				end,
				onNo = function ()
					slot13_1 = false

					slot0_2()
				end
			})
		end)
	end

	slot16, slot17_1 = slot11(slot5_1)

	if slot16 then
		table.insert(slot12, function (slot0)
			pg.m02:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
				commanderId = 0,
				fleetId = slot3_1,
				pos = slot17_1,
				callback = slot0
			})
		end)
	end

	table.insert(slot12, function (slot0_2)
		if slot13_1 then
			pg.m02:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
				fleetId = slot3_1,
				pos = slot4_1,
				commanderId = slot5_1,
				callback = function (slot0)
					slot0_2()
				end
			})
		else
			slot0_2()
		end
	end)
	seriesAsync(slot12, slot6)
end

return slot0
