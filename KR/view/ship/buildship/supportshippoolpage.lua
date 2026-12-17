local slot0_0
slot0_0 = class("SupportShipPoolPage", import("...base.BaseSubView"))

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3
	slot1 = {}
	slot2 = pg.gametip.honor_medal_support_tips_display.tip

	if slot2 and noEmptyStr(slot2.bg) then
		table.insert(slot1, slot2.bg)

		if HXSet.isHx() then
			table.insert(slot1, slot2.bg .. "_hx")
		end
	end

	slot3 = slot0.contextData and slot0.contextData.falgShip
	slot3 = slot3 or getProxy(BayProxy):getShipById(getProxy(PlayerProxy):getData().character)

	if slot3 then
		table.insertto(slot1, ResPathSupport.GetPaintingListByPaintingName(slot3:getPainting()))
	end

	if HXSet.isHx() and CUSTOM_HX then
		table.insertto(slot1, pg.ship_skin_template[900284].painting)
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "SupportShipPoolPageUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.medalCount = slot0._tf:Find("gallery/res_items/medal")
	slot0.patingTF = slot0._tf:Find("painting")
	slot0.bg = slot0._tf:Find("gallery/bg")
	slot0.tipSTxt = slot0.bg:Find("type_intro/mask/title"):GetComponent("ScrollText")
	slot0.shopBtn = slot0._tf:Find("gallery/shop_btn")
	slot0.helpBtn = slot0._tf:Find("gallery/help_btn")
	slot0.startBtn = slot0._tf:Find("gallery/start_btn")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		slot0_1:emit(BuildShipMediator.ON_SUPPORT_SHOP)
	end, SFX_PANEL)
end

slot0_0.Flush = function(slot0_1)
	local slot4, slot6, slot7, slot1_1, slot2_1, slot5_1
	slot0_1:UpdateMedal()

	slot1_1 = getProxy(BuildShipProxy)
	slot1_1 = slot1_1:getSupportShipCost()
	slot2_1 = pg.gametip.honor_medal_support_tips_display.tip
	slot4 = slot0_1._tf

	setText(slot4:Find("gallery/prints/intro/text"), slot2_1.support_tip_consume)
	setImageSprite(slot0_1.bg, LoadSprite(slot2_1.bg, ""))

	slot4 = slot0_1.tipSTxt

	slot4:SetText(slot2_1.support_tip_ship)

	slot4 = slot0_1._tf
	slot4 = slot4:Find("gallery/item_bg/medal")
	slot6 = slot4:Find("name")
	slot7 = Drop.New({
		type = DROP_TYPE_ITEM,
		id = ITEM_ID_SILVER_HOOK
	})

	setText(slot6, slot7:getName())
	setText(slot4:Find("count/Text"), slot1_1)
	slot0_1:UpdateBuildPoolPaiting()
	onButton(slot0_1, slot0_1.helpBtn, function ()
		slot0_1.contextData.helpWindow:ExecuteAction("Show", slot2_1, "support")
	end, SFX_CANCEL)

	slot5_1 = getProxy(BagProxy)

	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1.contextData.msgbox:ExecuteAction("Show", {
			buildType = "medal",
			itemVO = Item.New({
				id = ITEM_ID_SILVER_HOOK,
				count = slot5_1:getItemCountById(ITEM_ID_SILVER_HOOK)
			}),
			cost = slot1_1,
			max = MAX_BUILD_WORK_COUNT,
			onConfirm = function (slot0)
				slot0_1:emit(BuildShipMediator.ON_SUPPORT_EXCHANGE, slot0)
			end
		})
	end, SFX_UI_BUILDING_STARTBUILDING)
end

slot0_0.UpdateMedal = function(slot0)
	setText(slot0.medalCount:Find("Text"), getProxy(BagProxy):getItemCountById(ITEM_ID_SILVER_HOOK))
end

slot0_0.UpdateBuildPoolPaiting = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.contextData.falgShip:getPainting()

	if HXSet.isHx() and CUSTOM_HX then
		slot1_1 = pg.ship_skin_template[900284].painting
	end

	if slot0_1.painting ~= slot1_1 then
		slot2 = pg.UIMgr.GetInstance()

		slot2:LoadingOn()

		slot2 = slot0_1._loader

		slot2:GetPaintingPrefab({
			slot0_1.patingTF,
			slot1_1,
			"build"
		}, true, function ()
			slot0_1.painting = slot1_1

			pg.UIMgr.GetInstance():LoadingOff()
		end)
	end
end

slot0_0.ShowOrHide = function(slot0, slot1)
	if slot1 then
		slot0:Show()
	else
		slot0:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
