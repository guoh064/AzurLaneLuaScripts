slot0 = class("ChangePlayerNameCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot7
	slot2 = slot1:getBody()
	slot3 = slot2.name
	slot4 = slot2.type
	slot4 = slot4 or 1
	slot5 = slot2.onSuccess

	if not slot3 or slot3 == "" then
		return
	end

	slot7 = getProxy(PlayerProxy):getData()

	if not slot7 then
		return
	end

	if slot3 == slot7.name then
		pg.TipsMgr.GetInstance():ShowTips(i18n("same_player_name_tip"))

		return
	end

	if not nameValidityCheck(slot3, 4, 14, {
		"spece_illegal_tip",
		"login_newPlayerScene_name_tooShort",
		"login_newPlayerScene_name_tooLong",
		"login_newPlayerScene_invalideName"
	}) then
		return
	end

	if slot4 == 1 then
		slot0:ModifyNameByItem(slot7, slot3, slot5)
	elseif slot4 == 2 then
		slot0:ForceModifyName(slot7, slot3, slot5)
	end
end

slot0.ModifyNameByItem = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5, slot8, slot9, slot12, slot6_1, slot7_1, slot10_1, slot11_1
	slot4, slot5 = slot1_1:canModifyName()

	if not slot4 then
		pg.TipsMgr.GetInstance():ShowTips(slot5)

		return
	end

	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot1_1:getModifyNameComsume()
	slot8 = getProxy(BagProxy)
	slot9 = nil

	if slot7_1[1] == DROP_TYPE_RESOURCE then
		if slot1_1:getResById(slot7_1[2]) < slot7_1[3] then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

			return
		end

		slot9 = Drop.New({
			type = DROP_TYPE_ITEM,
			id = id2ItemId(slot7_1[2]),
			count = slot7_1[3]
		})
	elseif slot7_1[1] == DROP_TYPE_ITEM then
		slot10_1 = slot8:getItemById(slot7_1[2])

		if not slot10_1 or slot10_1.count < slot7_1[3] then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

			return
		end

		slot9 = Drop.New({
			type = DROP_TYPE_ITEM,
			id = slot7_1[2],
			count = slot7_1[3]
		})
	else
		assert(false, "type is not supported >> " .. slot7_1[1])

		return
	end

	slot10_1 = pg.gameset.player_name_cold_time.key_value

	slot11_1 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(11007, {
			type = 1,
			name = slot2_1
		}, 11008, function (slot0)
			if slot0.result == 0 then
				slot1_1.name = slot2_1

				slot1_1:updateModifyNameColdTime(pg.TimeMgr.GetInstance():GetServerTime() + slot10_1)
				slot6_1:updatePlayer(slot1_1)
				slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.Create(slot7_1))

				if slot3_1 then
					slot3_1()
				end

				slot0_1:sendNotification(GAME.CHANGE_PLAYER_NAME_DONE)
				pg.TipsMgr.GetInstance():ShowTips(i18n("player_changePlayerName_ok"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("player_changePlayerName", slot0.result))
			end
		end)
	end

	slot12 = pg.MsgboxMgr.GetInstance()

	slot12:ShowMsgBox({
		content = i18n("player_name_change_warning", slot9.count, slot9:getConfig("name"), slot2_1),
		onYes = function ()
			slot11_1()
		end
	})
end

slot0.ForceModifyName = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot5, slot4_1
	slot4_1 = getProxy(PlayerProxy)
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11007, {
		type = 2,
		name = slot2_1
	}, 11008, function (slot0)
		if slot0.result == 0 then
			slot1_1.name = slot2_1

			slot1_1:UpdateCommonFlag(ILLEGALITY_PLAYER_NAME, false)
			slot4_1:updatePlayer(slot1_1)

			if slot3_1 then
				slot3_1()
			end

			slot0_1:sendNotification(GAME.CHANGE_PLAYER_NAME_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("player_changePlayerName_ok"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("player_changePlayerName", slot0.result))
		end
	end)
end

return slot0
