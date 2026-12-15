slot0 = class("ChangeSkinABCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = slot1:getBody().skin_id
	slot4_1 = ShipSkin.GetChangeSkinNextId(slot3_1)
	slot5_1 = getProxy(PlayerProxy):getRawData():GetFlagShip()

	if slot3_1 ~= slot5_1:getSkinId() then
		return
	end

	if not pg.ChangeSkinMgr.GetInstance():isAble() then
		return
	end

	slot6 = pg.ChangeSkinMgr.GetInstance()

	slot6:preloadChangeAction(slot4_1, function ()
		slot0_1:startChangeAction(slot3_1, slot4_1, slot5_1)
	end)
end

slot0.startChangeAction = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = getProxy(SettingsProxy):getCharacterSetting(slot3_1.id, SHIP_FLAG_L2D)

	if slot4 and Live2dConst.GetLive2DArm32MatchAble() then
		getProxy(SettingsProxy):setCharacterSetting(slot3_1.id, SHIP_FLAG_L2D, false)
	elseif not slot4 and not Live2dConst.GetLive2DArm32MatchAble() then
		getProxy(SettingsProxy):setCharacterSetting(slot3_1.id, SHIP_FLAG_L2D, true)
	end

	slot0_1:sendNotification(GAME.PLAY_CHANGE_SKIN_OUT, {
		callback = function (slot0)
			local slot2
			slot2 = slot0.tip

			if slot0.flag then
				local slot3_2
				ShipSkin.SetStoreChangeSkinId(slot2_1, slot3_1:GetShipPhantomMark())

				slot3_2 = ShipSkin.GetChangeSkinCustomDataId(slot2_1, "asmr") == 1 and true or false

				pg.ChangeSkinMgr.GetInstance():play(slot2_1, function ()
					slot0_1:sendNotification(GAME.CHANGE_SKIN_EXCHANGE, {
						callback = function ()
						end,
						asmr = slot3_2
					})
				end, function ()
					slot0_1:sendNotification(GAME.PLAY_CHANGE_SKIN_IN)
				end, function ()
					slot0_1:sendNotification(GAME.PLAY_CHANGE_SKIN_FINISH)
				end)
			end

			if slot2 then
				pg.TipsMgr.GetInstance():ShowTips(slot1_1)
			end
		end
	})
end

return slot0
