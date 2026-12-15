slot0 = class("WorldCruiseShopPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldCruiseShopPage"
end

slot0.UpdateShop = function(slot0, slot1)
	slot0.shop = slot1 or getProxy(ShopsProxy):GetCruiseShop()
end

slot0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot0_1:UpdateShop()

	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame")
	slot0_1.lockTF = slot1:Find("views/lock")
	slot0_1.remainTF = slot1:Find("views/remain")
	slot0_1.togglesTF = slot1:Find("toggles")

	eachChild(slot0_1.togglesTF, function (slot0_2)
		setText(slot0_2:Find("unselected/Text"), i18n("cruise_shop_title_" .. slot0_2.name))
		setText(slot0_2:Find("selected/Text"), i18n("cruise_shop_title_" .. slot0_2.name))
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				setActive(slot0_1.remainTF, slot0_2.name == "equip_skin")
			end

			slot0_1:Flush()
		end, SFX_PANEL)
	end)

	slot2 = slot1:Find("views")
	slot3 = string.format("-%s-", i18n("word_sell_out"))
	slot0_1.skinView = slot2:Find("skin")
	slot5 = slot0_1.skinView

	setText(slot5:Find("tpl_skin/mask/sell_out/Text"), slot3)

	slot5 = slot0_1.skinView
	slot0_1.skinScrollCom = GetComponent(slot5:Find("content"), "LScrollRect")

	slot0_1.skinScrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateSkinItem(slot0, tf(slot1))
	end

	slot0_1.equipSkinView = slot2:Find("equip_skin")
	slot5 = slot0_1.equipSkinView

	setText(slot5:Find("tpl_equip_skin/mask/sell_out/Text"), slot3)

	slot5 = slot0_1.equipSkinView
	slot0_1.equipSkinScrollCom = GetComponent(slot5:Find("content"), "LScrollRect")

	slot0_1.equipSkinScrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateEquipSkinItem(slot0, tf(slot1))
	end
end

slot0.OnInit = function(slot0)
	slot0.unlockPhase = pg.gameset.battlepass_level.key_value
	slot0.paintingList = {}
end

slot0.Flush = function(slot0, slot1)
	slot0:Show()

	if slot1 then
		slot0:UpdateShop(slot1)
	end

	slot0.isLock = slot0.contextData.phase < slot0.unlockPhase
	slot0.remainCnt = slot0.shop:GetRemainEquipSkinCnt()

	setText(slot0.lockTF:Find("Image/Text"), i18n("cruise_shop_lock_tip", slot0.contextData.phase, slot0.unlockPhase))
	setActive(slot0.lockTF, slot0.isLock)
	setText(slot0.remainTF, i18n("cruise_shop_limit_tip") .. slot0.remainCnt)

	slot0.skinGoods = slot0.shop:getSortGoodsByType(CruiseShop.TYPE_SKIN)

	if isActive(slot0.skinView) then
		slot0.skinScrollCom:SetTotalCount(#slot0.skinGoods)
	end

	slot0.equipSkinGoods = slot0.shop:getSortGoodsByType(CruiseShop.TYPE_EQUIP_SKIN)

	if isActive(slot0.equipSkinView) then
		slot0.equipSkinScrollCom:SetTotalCount(#slot0.equipSkinGoods)
	end
end

slot0.UpdateSkinItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot3_1, slot8_1, slot9_1, slot10_1
	slot3_1 = slot0_1.skinGoods[slot1 + 1]
	slot4 = slot3_1:getDropInfo()
	slot5 = slot3_1:GetName()
	slot5 = slot5 or "??"

	if string.match(slot5, "(%d+)") then
		setText(slot2:Find("skin_name"), shortenString(slot5, 7))
	else
		setText(slot2:Find("skin_name"), shortenString(slot5, 8))
	end

	setText(slot2:Find("name"), pg.ship_data_statistics[tonumber(slot4:getConfig("ship_group") .. "1")].name)
	setText(slot2:Find("buy/Text"), slot3_1:GetPrice())

	slot8_1 = slot2:Find("icon_mask/painting")
	slot9_1 = slot4:getConfig("painting")

	retPaintingPrefab(slot8_1, slot9_1, "pifu")
	setPaintingPrefabAsync(slot8_1, slot9_1, "pifu", function ()
		setLocalPosition(slot8_1, {
			x = 0,
			y = 40
		})

		slot0_1.paintingList[slot9_1] = slot8_1
	end)

	slot10_1 = slot3_1:canPurchase()

	setActive(slot2:Find("mask"), not slot10_1)
	onButton(slot0_1, slot2, function ()
		local slot0
		if not slot10_1 then
			return
		end

		slot0 = pg.NewStyleMsgboxMgr.GetInstance()

		slot0:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
			contentText = i18n("charge_scene_buy_confirm", slot3_1:GetPrice(), slot3_1:GetName()),
			onConfirm = function ()
				if getProxy(PlayerProxy):getData():getTotalGem() < slot3_1:GetPrice() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

					return
				end

				slot0_1:emit(WorldCruiseMediator.ON_CRUISE_SHOPPING, slot3_1.id, 1)
			end
		})
	end, SFX_CONFIRM)
end

slot0.UpdateEquipSkinItem = function(slot0_1, slot1, slot2)
	local slot6, slot3_1, slot5_1, slot7_1
	slot3_1 = slot0_1.equipSkinGoods[slot1 + 1]

	updateDrop(slot2:Find("IconTpl"), slot3_1:getDropInfo())
	setText(slot2:Find("name"), slot3_1:GetName())
	setText(slot2:Find("buy/Text"), slot3_1:GetPrice())
	setText(slot2:Find("Text"), i18n("common_already owned") .. string.format("%s/%s", slot3_1:GetOwnedCnt(), slot3_1:getLimitCount()))

	slot5_1 = slot3_1:getDropInfo()

	updateDrop(slot2:Find("IconTpl"), slot5_1)

	slot6 = slot3_1:GetName()
	slot6 = slot6 or "??"

	if string.match(slot6, "(%d+)") then
		setText(slot2:Find("name"), shortenString(slot6, 5))
	else
		setText(slot2:Find("name"), shortenString(slot6, 6))
	end

	setText(slot2:Find("buy/Text"), slot3_1:GetPrice())
	setText(slot2:Find("Text"), i18n("common_already owned") .. string.format("%s/%s", slot3_1:GetOwnedCnt(), slot3_1:getLimitCount()))

	slot7_1 = slot3_1:canPurchase()

	setActive(slot2:Find("mask"), not slot7_1)
	onButton(slot0_1, slot2, function ()
		local slot1
		if not slot7_1 then
			return
		end

		slot1 = pg.NewStyleMsgboxMgr.GetInstance()

		slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_DROP, {
			drop = slot5_1,
			btnList = {
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.cancel,
					name = i18n("msgbox_text_cancel"),
					sound = SFX_CANCEL
				},
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
					name = i18n("text_exchange"),
					func = function ()
						if slot0_1.remainCnt <= 0 then
							pg.TipsMgr.GetInstance():ShowTips(i18n("cruise_limit_count"))

							return
						end

						if getProxy(PlayerProxy):getData():getTotalGem() < slot3_1:GetPrice() then
							pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

							return
						end

						slot0_1:emit(WorldCruiseMediator.ON_CRUISE_SHOPPING, slot3_1.id, 1)
					end,
					sound = SFX_CONFIRM
				}
			}
		})
	end, SFX_CONFIRM)
end

slot0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.paintingList) do
		setLocalPosition(slot5, {
			x = 0,
			y = 0
		})
		retPaintingPrefab(slot5, slot4)
	end
end

return slot0
