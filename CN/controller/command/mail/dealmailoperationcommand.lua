slot0 = class("DealMailOperationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot9, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.cmd
	slot4_1 = slot2.filter
	slot5_1 = slot2.ignoreTips
	slot6 = slot2.noAttachTip
	slot7_1 = switch(slot4_1.type, {
		all = function ()
			return {}
		end,
		ids = function ()
			return {
				{
					type = 1,
					arg_list = underscore.to_array(slot4_1.list)
				}
			}
		end,
		drops = function ()
			local slot0, slot1
			slot0 = {}
			slot1 = {}

			for slot5, slot6 in ipairs(slot4_1.list) do
				if slot6.type == DROP_TYPE_RESOURCE then
					table.insert(slot0, slot6.id)
				elseif slot6.type == DROP_TYPE_ITEM then
					table.insert(slot1, slot6.id)
				else
					assert(false)
				end
			end

			return {
				{
					type = 2,
					arg_list = slot0
				},
				{
					type = 3,
					arg_list = slot1
				}
			}
		end
	})

	slot8_1 = function(slot0_2, slot1_2)
		local slot2
		slot2 = pg.ConnectionMgr.GetInstance()

		slot2:Send(30006, {
			cmd = table.indexof(MailProxy.DEAL_CMD_LIST, slot0_2),
			match_list = slot7_1
		}, 30007, function (slot0)
			local slot1, slot2, slot6, slot7
			if slot0.result == 0 then
				slot1 = getProxy(MailProxy)
				slot2 = underscore.to_array(slot0.mail_id_list)
				slot6 = {}

				slot7 = function(slot0)
					return -slot0
				end

				slot6[1] = slot7

				table.sort(slot2, CompareFuncs(slot6))

				for slot6, slot7 in ipairs(slot2) do
					slot1:DealMailOperation(slot7, slot0_2)
				end

				slot1:unpdateUnreadCount(slot0.unread_number)
				slot1_2(slot0)
			elseif slot0.result == 6 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("mail_moveto_markroom_max"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			end
		end)
	end

	slot9 = {}

	if slot3_1 == "attachment" or slot3_1 == "move" then
		local slot10_1
		slot10_1 = {}

		table.insert(slot10_1, function (slot0_2, slot1)
			local slot2, slot4, slot6, slot5_2
			slot2 = CheckEquipLimit(slot1)
			slot4, slot5_2 = CheckOverflow(GetItemsOverflowDic(slot1), true)

			if not slot4 then
				switch(slot5_2, {
					gold = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))
					end,
					oil = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title"))
					end,
					equip = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("mail_takeAttachment_error_magazine_full"))
					end,
					ship = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("mail_takeAttachment_error_dockYrad_full"))
					end
				})
			else
				if slot2 then
					slot6 = {}

					for slot10, slot11 in ipairs(slot2) do
						table.insert(slot6, Drop.New({
							type = DROP_TYPE_EQUIP,
							id = slot11[1],
							count = slot11[2]
						}))
					end

					slot0_1:sendNotification(GAME.MAIL_DOUBLE_CONFIREMATION_MSGBOX, {
						content = "mail_takeAttachment_error_equipment_overlimit",
						type = MailProxy.MailMessageBoxType.ReDropConfirm,
						onYes = function ()
							slot0_2(slot5_2)
						end,
						dropList = slot6
					})

					return
				end

				slot0_2(slot5_2)
			end
		end)
		table.insert(slot10_1, function (slot0, slot1_2)
			if slot1_2.isStoreOverflow then
				table.insert(slot10_1, function (slot0)
					local slot1, slot2, slot3
					slot1, slot2 = unpack(slot1_2.isStoreOverflow)
					slot3 = {}

					if slot1 > 0 then
						table.insert(slot3, Drop.New({
							type = DROP_TYPE_RESOURCE,
							id = PlayerConst.ResGold,
							count = slot1
						}))
					end

					if slot2 > 0 then
						table.insert(slot3, Drop.New({
							type = DROP_TYPE_RESOURCE,
							id = PlayerConst.ResOil,
							count = slot2
						}))
					end

					slot0_1:sendNotification(GAME.MAIL_DOUBLE_CONFIREMATION_MSGBOX, {
						type = MailProxy.MailMessageBoxType.OverflowConfirm,
						content = i18n("mail_storeroom_max_1"),
						onYes = slot0,
						dropList = slot3
					})
				end)
			end

			for slot5, slot6_2 in ipairs(slot1_2.isExpBookOverflow) do
				table.insert(slot10_1, function (slot0)
					slot0_1:sendNotification(GAME.MAIL_DOUBLE_CONFIREMATION_MSGBOX, {
						type = MailProxy.MailMessageBoxType.ShowTips,
						content = i18n("player_expResource_mail_overflow", Item.getConfigData(slot6_2).name),
						onYes = slot0
					})
				end)
			end

			slot0()
		end)

		if slot4_1.type == "ids" then
			table.insert(slot9, function (slot0)
				slot0(getProxy(MailProxy):GetMailsAttachments(slot4_1.list), slot4_1.list)
			end)
		else
			table.insert(slot9, function (slot0)
				slot8_1("overflow", slot0)
			end)
			table.insert(slot9, function (slot0, slot1)
				slot0(underscore.map(slot1.drop_list, function (slot0)
					return Drop.New({
						type = slot0.type,
						id = slot0.id,
						count = slot0.number
					})
				end), slot1.mail_id_list)
			end)
		end

		if not slot6 then
			table.insert(slot9, function (slot0_2, slot1_2, slot2)
				if #slot2 > 0 then
					slot0_1:sendNotification(GAME.MAIL_DOUBLE_CONFIREMATION_MSGBOX, {
						type = MailProxy.MailMessageBoxType.ReceiveAward,
						content = i18n("mail_take_all_mail_msgbox"),
						onYes = function ()
							slot0_2(slot1_2)
						end,
						items = slot1_2,
						mailids = slot2
					})
				else
					slot0_1:sendNotification(GAME.MAIL_DOUBLE_CONFIREMATION_MSGBOX, {
						type = MailProxy.MailMessageBoxType.ShowTips,
						content = i18n("mail_manage_3")
					})
				end
			end)
		end

		table.insert(slot9, function (slot0, slot1)
			if slot1 and #slot1 > 0 then
				seriesAsyncExtend(slot10_1, slot0, slot1)
			else
				slot0()
			end
		end)
	end

	table.insert(slot9, function (slot0)
		slot8_1(slot3_1, slot0)
	end)
	seriesAsync(slot9, function (slot0)
		local slot1
		slot1 = PlayerConst.addTranDrop(slot0.drop_list)

		slot0_1:sendNotification(GAME.DEAL_MAIL_OPERATION_DONE, {
			cmd = slot3_1,
			ids = underscore.to_array(slot0.mail_id_list),
			items = slot1,
			ignoreTips = slot5_1
		})
	end)
end

return slot0
