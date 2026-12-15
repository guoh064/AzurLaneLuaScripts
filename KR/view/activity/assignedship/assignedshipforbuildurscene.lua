local slot0_0
slot0_0 = class("AssignedShipForBuildURScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "AssignedShipBuildURUI"
end

slot0_0.setItemVO = function(slot0, slot1)
	slot0.itemVO = slot1
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1.shipUsageDic = {}
	slot3 = slot0_1.contextData.itemVO
	slot0_1.ids = underscore.map(slot3:getConfig("usage_arg"), function (slot0)
		local slot1
		slot1 = pg.item_usage_invitation[slot0].ship_id
		slot0_1.shipUsageDic[slot1] = slot0

		return slot1
	end)
	slot0_1.iconSprites = {}
	slot2 = {}

	for slot6, slot7_1 in ipairs(slot0_1.ids) do
		table.insert(slot2, function (slot0_2)
			GetSpriteFromAtlasAsync("RegularExchangeIcon", tostring(slot7_1), function (slot0)
				slot0_1.iconSprites[slot7_1] = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot7, slot11
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = {
		"RegularExchangeIcon"
	}
	slot3 = slot0.contextData.itemVO
	slot3 = slot3 or slot0.itemVO

	if slot3 then
		slot7 = "usage_arg"

		for slot7, slot8 in ipairs(slot3:getConfig(slot7)) do
			slot11 = Ship.New({
				configId = pg.item_usage_invitation[slot8].ship_id
			}):getPainting()

			if noEmptyStr(slot11) then
				table.insert(slot2, "painting/" .. slot11)
			end
		end
	end

	for slot7, slot8 in ipairs(slot2) do
		if not table.contains(slot1, slot8) then
			table.insert(slot1, slot8)
		end
	end

	return slot1
end

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.backBtn = slot0_1._tf:Find("top/bg/btn_back")

	onButton(slot0_1, slot0_1.backBtn, function ()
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

	slot0_1.btnConfirm = slot0_1._tf:Find("select/operation/confirm")

	onButton(slot0_1, slot0_1.btnConfirm, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("handbook_ur_double_check", slot0_1.shipVO:getName()),
			onYes = function ()
				slot0_1:emit(AssignedShipMediator.ON_USE_ITEM, slot0_1.itemVO.id, 1, {
					slot0_1.shipUsageDic[slot0_1.shipVO:GetConfigID()]
				})
			end
		})
	end, SFX_CONFIRM)

	slot0_1.rtName = slot0_1._tf:Find("select/name_bg")
	slot0_1.rtPaint = slot0_1._tf:Find("main/paint")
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
end

return slot0_0
