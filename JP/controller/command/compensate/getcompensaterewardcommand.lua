slot0 = class("GetCompensateRewardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot7, slot2_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.callback
	slot4_1 = slot2_1.reward_id

	slot5_1 = function(slot0_2)
		local slot1
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(30104, {
			reward_id = slot2_1.reward_id
		}, 30105, function (slot0)
			local slot1
			if slot0.result == 0 then
				slot1 = getProxy(CompensateProxy)

				slot1:DealMailOperation(slot4_1)
				slot1:unpdateLatestTime(slot0.max_timestamp)
				slot1:unpdateUnreadCount(slot0.number)
				slot0_2(slot0)
			elseif slot0.result == 6 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("mail_moveto_markroom_max"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			end
		end)
	end

	slot6_1 = {}

	table.insert(slot6_1, function (slot0, slot1)
		slot3, slot4 = CheckOverflow(GetItemsOverflowDic(slot1))

		if not slot3 then
			switch(slot4, {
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
			slot0(slot4)
		end
	end)
	table.insert(slot6_1, function (slot0, slot1)
		for slot5, slot6_2 in ipairs(slot1.isExpBookOverflow) do
			table.insert(slot6_1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("player_expResource_mail_overflow", Item.getConfigData(slot6_2).name),
					onYes = slot0
				})
			end)
		end

		slot0()
	end)

	slot7 = {}

	table.insert(slot7, function (slot0)
		slot0(getProxy(CompensateProxy):GetCompensateAttachments(slot4_1))
	end)
	table.insert(slot7, function (slot0, slot1)
		if slot1 and #slot1 > 0 then
			seriesAsyncExtend(slot6_1, slot0, slot1)
		else
			slot0()
		end
	end)
	table.insert(slot7, function (slot0)
		slot5_1(slot0)
	end)
	seriesAsync(slot7, function (slot0)
		slot0_1:sendNotification(GAME.DEAL_COMPENSATE_REWARD_DONE, {
			items = PlayerConst.addTranDrop(slot0.drop_list)
		})
	end)
end

return slot0
