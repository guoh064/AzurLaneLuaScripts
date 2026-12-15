local slot0_0
slot0_0 = class("MiniGameOPCommand", pm.SimpleCommand)
slot0_0.CMD_COMPLETE = 1
slot0_0.CMD_ULTIMATE = 2
slot0_0.CMD_SPECIAL_GAME = 3
slot0_0.CMD_HIGH_SCORE = 4
slot0_0.CMD_PLAY = 5
slot0_0.CMD_SPECIAL_TRACK = 100
slot0_0.CMD_SUCCESS_DATA = 101

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot8, slot9, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot3 = slot3 or 0
	slot4_1 = slot2.hubid
	slot5_1 = slot2.cmd
	slot6_1 = slot2.args1
	slot7 = 3

	if slot5_1 == slot0_0.CMD_COMPLETE and slot7 > #slot6_1 then
		for slot11 = #slot6_1, slot7 - 1 do
			table.insert(slot6_1, 0)
		end

		if slot3 and slot3 > 0 then
			slot6_1[3] = slot3
		end
	end

	slot8 = slot2.cbFunc
	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(26103, {
		hubid = slot4_1,
		cmd = slot5_1,
		args1 = slot6_1
	}, 26104, function (slot0)
		local slot1, slot2, slot4
		if slot0.result == 0 then
			slot1 = getProxy(MiniGameProxy)

			if slot0.hub.id > 0 then
				slot1:UpdataHubData(slot0.hub)
			end

			if slot0.data.id > 0 then
				MiniGameDataCreator.DataCreateFunc(slot5_1, slot6_1, slot0.data.datas, slot0.data.date1_key_value_list)
			end

			slot2 = PlayerConst.addTranDrop(slot0.award_list)

			print(slot2)

			if slot5_1 == slot0_0.CMD_COMPLETE then
				slot4 = slot1:GetHubByHubId(slot4_1):getConfig("reward_target")

				if slot4 ~= "" and slot4 ~= 0 then
					table.insert(slot2, {
						count = 1,
						type = DROP_TYPE_VITEM,
						id = slot4
					})
				end
			end

			slot0_1:sendNotification(GAME.SEND_MINI_GAME_OP_DONE, {
				awards = slot2,
				hubid = slot4_1,
				cmd = slot5_1,
				argList = slot6_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("mini game Error : " .. slot0.result)
		end
	end)
end

return slot0_0
