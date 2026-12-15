slot0 = class("GetShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot9, slot3_1, slot5_1, slot4_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot3_1 = slot3_1 or 1
	slot5_1 = getProxy(BuildShipProxy)
	slot4_1 = underscore.filter(slot2.pos_list, function (slot0)
		return slot5_1:getBuildShip(slot0).state == BuildShip.FINISH
	end)

	if #slot4_1 == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_getShip_error_notFinish"))

		return
	end

	slot6_1 = getProxy(BayProxy)
	slot8 = getProxy(PlayerProxy):getData():getMaxShipBag() - slot6_1:getShipCount()

	if slot8 <= 0 then
		NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)

		return
	else
		slot4_1 = underscore.slice(slot4_1, 1, slot8)
	end

	slot9 = {}

	table.insert(slot9, function (slot0_2)
		local slot1
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(12043, {
			type = 0
		}, 12044, function (slot0)
			local slot1_3
			slot1_3 = {}

			for slot5, slot6 in ipairs(slot0.infoList) do
				slot1_3[slot6.pos] = slot6.tid
			end

			slot0_2(underscore.map(slot4_1, function (slot0)
				return slot1_3[slot0]
			end))
		end)
	end)
	table.insert(slot9, function (slot0, slot1)
		local slot2
		slot2 = {}

		for slot6, slot7 in ipairs(slot1) do
			PaintingGroupConst.AddPaintingNameByShipConfigID(slot2, slot7)
		end

		PaintingGroupConst.PaintingDownload({
			isShowBox = true,
			paintingNameList = slot2,
			finishFunc = slot0
		})
	end)
	seriesAsync(slot9, function ()
		local slot1, slot0_2
		slot0_2 = slot5_1
		slot0_2 = slot0_2:getBuildShip(slot4_1[1]).type
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(12025, {
			type = slot3_1,
			pos_list = slot4_1
		}, 12026, function (slot0)
			local slot1, slot7, slot8
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.ship_list) do
				slot5_1:removeBuildShipByIndex(slot4_1[1])

				slot7 = Ship.New(slot6)

				table.insert(slot1, slot7)

				if slot7:isMetaShip() and not slot7.virgin and Player.isMetaShipNeedToTrans(slot7.configId) then
					slot8 = MetaCharacterConst.addReMetaTransItem(slot7)

					if slot8 then
						slot7:setReMetaSpecialItemVO(slot8)
					end
				else
					slot6_1:addShip(slot7)
				end
			end

			if #slot1 > 0 then
				slot5_1:setBuildShipState()
				slot0_1:sendNotification(GAME.GET_SHIP_DONE, {
					ships = slot1,
					type = slot0_2
				})
			end

			if slot0.result ~= 0 then
				pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_getShip", slot0.result))
			end
		end)
	end)
end

return slot0
