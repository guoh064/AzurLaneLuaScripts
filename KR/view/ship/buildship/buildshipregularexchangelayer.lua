local slot0_0
slot0_0 = class("BuildShipRegularExchangeLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BuildShipRegularExchangeUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot8, slot9
	slot1 = {
		"regularexchangeicon",
		"shiptype"
	}
	slot3 = ipairs
	slot4 = pg.ship_data_create_exchange[REGULAR_BUILD_POOL_EXCHANGE_ID].exchange_ship_id or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = pg.ship_data_statistics[slot7]
		slot9 = slot8 and pg.ship_skin_template[slot8.skin_id]

		if slot9 and noEmptyStr(slot9.painting) then
			table.insertto(slot1, ResPathSupport.GetPaintingListByPaintingName(slot9.painting))
		end
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0_1, slot1_1)
	slot0_1.cfg = pg.ship_data_create_exchange[REGULAR_BUILD_POOL_EXCHANGE_ID]
	slot0_1.ids = slot0_1.cfg.exchange_ship_id
	slot0_1.iconSprites = {}

	AssetBundleHelper.LoadManyAssets("RegularExchangeIcon", underscore.map(slot0_1.ids, function (slot0)
		return tostring(slot0)
	end), typeof(Sprite), true, function (slot0)
		for slot4, slot5 in pairs(slot0) do
			slot0_1.iconSprites[tonumber(slot4)] = slot5
		end

		existCall(slot1_1)
	end, true)
end

slot0_0.setCount = function(slot0, slot1)
	slot0.count = slot1

	setText(slot0.textCount, slot0.count .. "/" .. slot0.cfg.exchange_request)
	setGray(slot0.btnConfirm, slot0.count < slot0.cfg.exchange_request)
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.btnBack = slot0_1._tf:Find("top/bg/btn_back")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot1 = slot0_1._tf:Find("select/view/container")
	slot0_1.iconList = UIItemList.New(slot1, slot1:Find("tpl"))

	slot0_1.iconList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = Ship.New({
				configId = slot0_1.ids[slot1]
			})

			setImageSprite(slot2:Find("Image"), slot0_1.iconSprites[slot3_2.configId], true)
			setActive(slot2:Find("noget"), not getProxy(CollectionProxy):getShipGroup(slot3_2:getGroupId()))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1:setSelectedShip(slot3_2)
				end
			end, SFX_PANEL)
			triggerToggle(slot2, slot1 == 1)
		end
	end)
	onButton(slot0_1, slot0_1._tf:Find("select/operation/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("Normalbuild_URexchange_help")
		})
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("select/operation/count/Text"), i18n("Normalbuild_URexchange_text2") .. ":")

	slot0_1.textCount = slot0_1._tf:Find("select/operation/count/num")
	slot0_1.btnConfirm = slot0_1._tf:Find("select/operation/confirm")

	onButton(slot0_1, slot0_1.btnConfirm, function ()
		local slot0
		if slot0_1.count < slot0_1.cfg.exchange_request then
			pg.TipsMgr.GetInstance():ShowTips(i18n("Normalbuild_URexchange_warning1"))
		else
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("Normalbuild_URexchange_confirm", slot0_1.shipVO:getName()),
				onYes = function ()
					slot0_1:emit(BuildShipRegularExchangeMediator.EXCHAGNE_SHIP, slot0_1.shipVO.configId)
					slot0_1:closeView()
				end
			})
		end
	end, SFX_CONFIRM)

	slot0_1.rtName = slot0_1._tf:Find("select/name_bg")
	slot0_1.rtPaint = slot0_1._tf:Find("main/paint")

	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0_0.setSelectedShip = function(slot0, slot1)
	if slot0.shipVO then
		retPaintingPrefab(slot0.rtPaint, slot0.shipVO:getPainting())
	end

	slot0.shipVO = slot1

	GetImageSpriteFromAtlasAsync("shiptype", ShipType.Type2BattlePrint(slot1:getShipType()), slot0.rtName:Find("shiptype/Image"), true)
	setText(slot0.rtName:Find("name"), slot1:getName())
	setText(slot0.rtName:Find("english"), string.upper(slot1:getConfig("english_name")))
	setPaintingPrefabAsync(slot0.rtPaint, slot1:getPainting(), "huode")
end

slot0_0.flush = function(slot0)
	mergeSort(slot0.ids, CompareFuncs({
		function (slot0)
			return getProxy(CollectionProxy):getShipGroup(Ship.New({
				configId = slot0
			}):getGroupId()) and 1 or 0
		end
	}, true))
	slot0.iconList:align(#slot0.ids)
end

slot0_0.didEnter = function(slot0)
	slot0:flush()
end

slot0_0.willExit = function(slot0)
	slot0.iconSprites = nil

	if slot0.shipVO then
		retPaintingPrefab(slot0.rtPaint, slot0.shipVO:getPainting())
	end

	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
