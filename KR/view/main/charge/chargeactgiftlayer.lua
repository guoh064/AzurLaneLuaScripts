local slot0_0
slot0_0 = class("ChargeActGiftLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ChargeIActGiftUI"
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2, slot3, slot7
	slot2 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
	slot3 = {}

	if slot2 and not slot2:isEnd() then
		slot0_1.spriteDic = {
			name = {},
			icon = {}
		}
		slot7 = "config_data"

		for slot7, slot8_1 in ipairs(slot2:getConfig(slot7)[1]) do
			table.insert(slot3, function (slot0_2)
				LoadSpriteAtlasAsync("actgiftpackages/skin_card_name_" .. slot8_1, "", function (slot0)
					slot0_1.spriteDic.name[slot8_1] = slot0

					slot0_2()
				end)
			end)
			table.insert(slot3, function (slot0_2)
				LoadSpriteAtlasAsync("actgiftpackages/skin_card_" .. slot8_1, "", function (slot0)
					slot0_1.spriteDic.icon[slot8_1] = slot0

					slot0_2()
				end)
			end)
		end
	end

	parallelAsync(slot3, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot4 = getProxy(ActivityProxy):getActivityById(slot0.contextData.actId)

	if slot4 and not slot4:isEnd() then
		slot5 = ipairs
		slot6 = slot4:getConfig("config_data")[1] or {}

		for slot8, slot9 in slot5(slot6) do
			slot3("actgiftpackages/skin_card_name_" .. slot9)
			slot3("actgiftpackages/skin_card_" .. slot9)
		end
	end

	for slot8, slot9 in ipairs(slot2_1) do
		if not table.contains(slot1, slot9) then
			table.insert(slot1, slot9)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	setText(slot0.rtTip:Find("Text"), i18n("black5_bundle_desc"))
	setText(slot0.rtAward:Find("word/Text"), i18n("black5_bundle_tip"))
	setText(slot0.btnPay:Find("Text"), i18n("black5_bundle_buy_all"))
	setText(slot0.btnGet:Find("Text"), i18n("black5_bundle_receive"))
	slot0:BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	local slot5, slot6, slot1_1, slot2_1, slot3_1, slot4_1
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtTip, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("black5_bundle_help")
		})
	end, SFX_PANEL)

	slot1_1 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
	slot2_1 = slot1_1:getConfig("config_data")[1]

	UIItemList.StaticAlign(slot0_1.rtContainer, slot0_1.rtSkinTpl, #slot2_1, function (slot0, slot1, slot2)
		local slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1]

			setImageSprite(slot2:Find("name"), slot0_1.spriteDic.name[slot3_2])
			setImageSprite(slot2, slot0_1.spriteDic.icon[slot3_2])

			slot4 = getProxy(ShipSkinProxy):hasNonLimitSkin(slot3_2)

			setActive(slot2:Find("btn_skin"), not slot4)
			setActive(slot2:Find("got"), slot4)

			if slot4 then
				setText(slot2:Find("got/Text"), i18n("black5_bundle_purchased"))
			else
				setText(slot2:Find("btn_skin/price/Text"), Goods.Create({
					id = pg.ship_skin_template[slot3_2].shop_id
				}, Goods.TYPE_SKIN):getConfig("resource_num"))
				onButton(slot0_1, slot2:Find("btn_skin"), function ()
					slot0_1:emit(ChargeActGiftMediator.GO_SHOP, slot3_2)
				end, SFX_PANEL)
			end
		end
	end)

	slot3_1 = Drop.Create(slot1_1:GetConfigClientSetting("drop"))

	updateDrop(slot0_1.rtAward:Find("icon/bg/IconTpl"), slot3_1)
	onButton(slot0_1, slot0_1.rtAward:Find("icon"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot4_1, slot5, slot6 = GiftActCommodity.CalcPrice(slot1_1)

	setActive(slot0_1.rtAward:Find("word"), slot4_1 > 0)
	setActive(slot0_1.btnPay, slot4_1 > 0)
	setActive(slot0_1.btnGet, slot4_1 == 0)

	if slot4_1 > 0 then
		setActive(slot0_1.btnPay:Find("price/old"), slot4_1 < slot6)
		setText(slot0_1.btnPay:Find("price/old"), string.format("<material=strike>%d</material>", slot6))
		setText(slot0_1.btnPay:Find("price/price"), slot4_1)
		onButton(slot0_1, slot0_1.btnPay, function ()
			local slot0, slot2
			slot0 = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResDiamond,
				count = slot4_1
			})

			if slot0:getOwnedCount() < slot0.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("temple_consume_not_enough"))

				return
			end

			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n("black5_bundle_popup", slot0.count, Goods.Create({
					shop_id = slot1_1:GetConfigClientSetting("packageID")
				}, Goods.TYPE_GIFT_PACKAGE_ACT):GetName()),
				onYes = function ()
					slot0_1:emit(ChargeActGiftMediator.DO_PAY)
				end
			})
		end, SFX_CONFIRM)
	else
		onButton(slot0_1, slot0_1.btnGet, function ()
			slot0_1:emit(ChargeActGiftMediator.DO_PAY)
		end, SFX_CONFIRM)
	end
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
