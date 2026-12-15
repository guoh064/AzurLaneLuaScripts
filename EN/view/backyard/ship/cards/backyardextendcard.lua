slot0 = class("BackYardExtendCard", import(".BackYardBaseCard"))

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._content, function ()
		slot0_1:Unlock()
	end, SFX_PANEL)
end

slot0.Unlock = function(slot0_1)
	local slot2_1
	slot2_1 = getProxy(DormProxy):getRawData():getExtendTrainPosShopId()

	if slot2_1 then
		local slot3_1
		slot3_1 = ShopConst.GetShopConfig(slot2_1).resource_num

		_BackyardMsgBoxMgr:Show({
			content = i18n("backyard_backyardShipInfoLayer_quest_openPos", slot3_1),
			onYes = function ()
				local slot0
				slot0 = getProxy(PlayerProxy):getRawData()

				if slot0 and slot0:getTotalGem() < slot3_1 then
					GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
				else
					slot0_1:emit(NewBackYardShipInfoMediator.EXTEND, slot2_1, 1)
				end
			end
		})
	end
end

return slot0
