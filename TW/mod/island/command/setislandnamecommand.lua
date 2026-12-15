slot0 = class("SetIslandNameCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.name
	slot4_1 = slot2.currency

	if not getProxy(IslandProxy):GetIsland():CanModifyName() then
		return
	end

	if not nameValidityCheck(slot3_1, 1, 18, {
		"island_name_exist_special_word",
		"island_name_too_long_or_too_short",
		"island_name_too_long_or_too_short",
		"island_name_exist_ban_word"
	}) then
		return
	end

	if slot4_1 == 2 then
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			content = i18n("island_rename_tip"),
			onYes = function ()
				slot0_1:Send(slot3_1, slot4_1)
			end
		})
	else
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			content = i18n("island_rename_confirm", slot3_1),
			onYes = function ()
				slot0_1:Send(slot3_1, slot4_1)
			end
		})
	end
end

slot0.Send = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(21004, {
		name = slot1_1,
		type = slot2
	}, 21005, function (slot0)
		local slot1
		if slot0.ret == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()

			if not slot1:IsNew() then
				-- Nothing
			end

			slot1:SetName(slot1_1)
			slot0_1:sendNotification(GAME.ISLAND_SET_NAME_DONE, {
				name = slot1_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.ret] .. slot0.ret)
		end
	end)
end

return slot0
