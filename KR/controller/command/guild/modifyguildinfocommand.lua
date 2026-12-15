slot0 = class("ModifyGuildInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(PlayerProxy)
	slot4_1 = slot3_1:getData()
	slot5_1 = pg.gameset.modify_guild_cost.key_value

	if type == 1 and slot4_1:getTotalGem() < slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_rmb"))

		return
	end

	slot6_1 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(60026, {
			type = slot2_1.type,
			int = slot2_1.int,
			str = slot2_1.string
		}, 60027, function (slot0)
			if slot0.result == 0 then
				if slot2_1.type == 1 then
					slot4_1:consume({
						gem = slot5_1
					})
					slot3_1:updatePlayer(slot4_1)
				end

				slot0_1:sendNotification(GAME.MODIFY_GUILD_INFO_DONE)
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_info_update"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_modify_erro", slot0.result))
			end
		end)
	end

	if slot2_1.type == 1 then
		slot7 = pg.MsgboxMgr.GetInstance()

		slot7:ShowMsgBox({
			content = i18n("guild_modify_info_tip", slot5_1),
			onYes = function ()
				slot6_1()
			end
		})
	else
		slot6_1()
	end
end

return slot0
