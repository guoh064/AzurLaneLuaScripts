local slot0_0
slot0_0 = class("SwitchSkinLayer", import("..base.BaseUI"))

slot0_0.setShip = function(slot0, slot1)
	slot0.shipVO = slot1
end

slot0_0.GetShareSkins = function(slot0)
	slot1 = getProxy(ShipSkinProxy)

	return _.map(slot1:GetShareSkinsForShip(slot0.shipVO), function (slot0)
		return pg.ship_skin_template[slot0.id]
	end)
end

slot0_0.setSkinList = function(slot0, slot1)
	slot0.skinList = slot1
	slot0.skins = slot0:getGroupSkinList(slot0.shipVO.groupId)
	slot0.shareSkins = slot0:GetShareSkins()
end

slot0_0.getUIName = function(slot0)
	return "SwitchSkinLayer"
end

slot0_0.back = function(slot0)
	slot0:emit(slot0_0.ON_CLOSE)
end

slot0_0.init = function(slot0)
	slot0.shareBtn = slot0._tf:Find("select_skin/share_btn")

	slot0:BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0)
	slot0:initSelectSkinPanel()
	triggerToggle(slot0.shareBtn, false)
	setActive(slot0.shareBtn, #slot0.shareSkins > 0)
	setText(findTF(slot0._tf, "select_skin/title/Text"), i18n("dorm3d_clothing_choose"))
end

slot0_0.initSelectSkinPanel = function(slot0_1)
	local slot2
	slot0_1.skinPanel = slot0_1._tf
	slot2 = slot0_1.skinPanel:Find("print")

	onButton(slot0_1, slot0_1.skinPanel:Find("select_skin/btnBack"), function ()
		slot0_1:back()
	end)
	onButton(slot0_1, slot2, function ()
		slot0_1:back()
	end)
	onToggle(slot0_1, slot0_1.shareBtn, function (slot0)
		if slot0 then
			slot0_1:Flush(slot0_1.shareSkins)
		else
			slot0_1:Flush(slot0_1.skins)
		end

		slot0_1.shareOn = slot0
	end, SFX_PANEL)

	slot0_1.skinScroll = slot0_1.skinPanel:Find("select_skin/style_scroll")
	slot0_1.skinContainer = slot0_1.skinScroll:Find("view_port")
	slot0_1.skinCard = slot0_1.skinContainer:GetChild(0)

	setActive(slot0_1.skinCard, false)

	slot0_1.skinCardMap = {}
end

slot0_0.openSelectSkinPanel = function(slot0)
	if slot0.shareOn then
		slot0:Flush(slot0.shareSkins)
	else
		slot0:Flush(slot0.skins)
	end
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot11, slot14, slot15
	for slot5 = slot0_1.skinContainer.childCount, #slot1 - 1 do
		cloneTplTo(slot0_1.skinCard, slot0_1.skinContainer)
	end

	for slot5 = #slot1, slot0_1.skinContainer.childCount - 1 do
		local slot8_1
		slot8_1 = false

		setActive(slot0_1.skinContainer:GetChild(slot5), slot8_1)
	end

	slot2 = getProxy(ShipSkinProxy)
	slot3 = slot0_1.skinContainer.childCount

	for slot7, slot8_1 in ipairs(slot1) do
		local slot10_1, slot13_1, slot17_1, slot16_1, slot18_1, slot19_1, slot20_1
		slot9 = slot0_1.skinContainer:GetChild(slot7 - 1)
		slot10_1 = slot0_1.skinCardMap[slot9]

		if not slot10_1 then
			slot10_1 = ShipSkinCard.New(slot9.gameObject)
			slot0_1.skinCardMap[slot9] = slot10_1
		end

		slot11 = slot0_1.shipVO:getRemouldSkinId() == slot8_1.id and slot0_1.shipVO:isRemoulded()

		slot10_1:updateData(slot0_1.shipVO, slot8_1, slot0_1.shipVO:proposeSkinOwned(slot8_1) or table.contains(slot0_1.skinList, slot8_1.id) or slot11 or slot8_1.skin_type == ShipSkin.SKIN_TYPE_OLD or slot2:hasSkin(slot8_1.id))

		slot13_1 = slot0_1.shipVO:useSkin(slot8_1.id)

		slot10_1:updateUsing(slot13_1)
		removeOnButton(slot9)

		slot14 = slot0_1.shipVO:getRemouldSkinId() == slot8_1.id and slot0_1.shipVO:isRemoulded()
		slot15 = (slot0_1.shipVO:proposeSkinOwned(slot8_1) or table.contains(slot0_1.skinList, slot8_1.id) or slot14) and 1 or 0
		slot17_1 = 0

		if slot8_1.shop_id > slot17_1 then
			slot17_1 = slot8_1.shop_id
			slot16_1 = ShopConst.GetShopConfig(slot17_1)

			if not slot16_1 then
				slot16_1 = nil
			end
		end

		slot17_1 = slot16_1 and not pg.TimeMgr.GetInstance():inTime(slot16_1.time)
		slot18_1 = slot8_1.id == slot0_1.shipVO:getSkinId()
		slot19_1 = slot8_1.id == slot0_1.shipVO:getConfig("skin_id") or slot15 >= 1 or slot8_1.skin_type == ShipSkin.SKIN_TYPE_OLD or slot2:hasSkin(slot8_1.id)
		slot20_1 = getProxy(ShipSkinProxy):InForbiddenSkinListAndShow(slot8_1.id)

		onToggle(slot0_1, slot10_1.hideObjToggleTF, function (slot0)
			PlayerPrefs.SetInt("paint_hide_other_obj_" .. slot10_1.paintingName, slot0 and 1 or 0)
			slot10_1:flushSkin()
			slot0_1:emit(SwitchSkinMediator.UPDATE_SKINCONFIG, slot0_1.shipVO:getSkinId())
		end, SFX_PANEL)
		onButton(slot0_1, slot10_1.changeSkinTF, function (slot0)
			local slot1
			slot1 = ShipSkin.GetChangeSkinNextId(slot8_1.id)

			ShipSkin.SetStoreChangeSkinId(slot1, slot0_1.shipVO:GetShipPhantomMark())

			if slot13_1 then
				slot0_1:emit(SwitchSkinMediator.CHANGE_SKIN, slot0_1.shipVO:GetShipPhantomMark(), slot1)
				pg.m02:sendNotification(GAME.CHANGE_SKIN_UPDATE, slot0_1.shipVO:GetShipPhantomMark())
			end
		end, SFX_PANEL)
		onButton(slot0_1, slot9, function ()
			local slot0, slot3
			if slot18_1 then
				slot0_1:back()
			elseif ShipSkin.IsShareSkin(slot0_1.shipVO, slot8_1.id) and not ShipSkin.CanUseShareSkinForShip(slot0_1.shipVO, slot8_1.id) then
				-- Nothing
			elseif slot19_1 then
				slot0_1:emit(SwitchSkinMediator.CHANGE_SKIN, slot0_1.shipVO:GetShipPhantomMark(), slot8_1.id == slot0_1.shipVO:getConfig("skin_id") and 0 or slot8_1.id)
				slot0_1:back()
			elseif slot16_1 then
				if slot17_1 or slot20_1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_skin_out_of_stock"))
				else
					slot0 = Goods.Create({
						shop_id = slot16_1.id
					}, Goods.TYPE_SKIN)

					if slot0:isDisCount() and slot0:IsItemDiscountType() then
						slot0_1:emit(SwitchSkinMediator.BUY_ITEM_BY_ACT, slot16_1.id, 1)
					else
						slot3 = pg.MsgboxMgr.GetInstance()

						slot3:ShowMsgBox({
							content = i18n("text_buy_fashion_tip", slot0:GetPrice(), slot8_1.name),
							onYes = function ()
								slot0_1:emit(SwitchSkinMediator.BUY_ITEM, slot16_1.id, 1)
							end
						})
					end
				end
			end
		end)
		setActive(slot9, true)
	end
end

slot0_0.getGroupSkinList = function(slot0, slot1)
	return getProxy(ShipSkinProxy):GetAllSkinForShip(slot0.shipVO)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.skinCardMap) do
		slot5:clear()
	end

	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
