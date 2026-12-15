local slot0_0
slot0_0 = class("BackYardFurnitureMsgBoxPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "FurnitureMsgboxPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.nameTxt = slot0._tf:Find("frame/name"):GetComponent(typeof(Text))
	slot0.themeTxt = slot0._tf:Find("frame/theme/Text"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.iconContainer = slot0._tf:Find("frame/icon")
	slot0.icon = slot0._tf:Find("frame/icon/Image"):GetComponent(typeof(Image))
	slot0.playBtn = slot0._tf:Find("frame/icon/play")
	slot0.rawIcon = slot0._tf:Find("frame/icon/rawImage"):GetComponent(typeof(RawImage))
	slot0.shipTr = slot0._tf:Find("frame/ship")
	slot0.shipIcon = slot0._tf:Find("frame/ship/icon"):GetComponent(typeof(Image))
	slot0.shipTxt = slot0._tf:Find("frame/ship/Text"):GetComponent(typeof(Text))
	slot0.countPanel = slot0._tf:Find("frame/count")
	slot0.leftArr = slot0._tf:Find("frame/count/left_arr")
	slot0.rightArr = slot0._tf:Find("frame/count/right_arr")
	slot0.countTxt = slot0._tf:Find("frame/count/Text"):GetComponent(typeof(Text))
	slot0.gemIcon = slot0._tf:Find("frame/price/gem")
	slot0.gemCount = slot0._tf:Find("frame/price/gem_text"):GetComponent(typeof(Text))
	slot0.goldIcon = slot0._tf:Find("frame/price/gold")
	slot0.goldCount = slot0._tf:Find("frame/price/gold_text"):GetComponent(typeof(Text))
	slot0.line = slot0._tf:Find("frame/price/line")
	slot0.energyIcon = slot0._tf:Find("frame/energy"):GetComponent(typeof(Image))
	slot0.energyTxt = slot0._tf:Find("frame/energy/Text"):GetComponent(typeof(Text))
	slot0.energyAddition = slot0._tf:Find("frame/energy/Text/addition"):GetComponent(typeof(Image))
	slot0.energyAdditionTxt = slot0._tf:Find("frame/energy/Text/addition/Text"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("frame/close_btn")
	slot0.btns = slot0._tf:Find("frame/btns")
	slot0.goldPurchaseBtn = slot0._tf:Find("frame/btns/gold_purchase_btn")
	slot0.gemPurchaseBtn = slot0._tf:Find("frame/btns/gem_purchase_btn")
	slot0.goldPurchaseIcon = slot0._tf:Find("frame/btns/gold_purchase_btn/content/icon")
	slot0.gemPurchaseIcon = slot0._tf:Find("frame/btns/gem_purchase_btn/content/icon")
	slot0.maxCnt = slot0._tf:Find("frame/max_cnt"):GetComponent(typeof(Text))
	slot0.maxBtn = slot0._tf:Find("frame/count/max")
	slot0.maxBtnTxt = slot0.maxBtn:Find("Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/price/label"), i18n("backyard_theme_total_print"))
	setActive(slot0.rawIcon, false)
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1
	slot1_1 = function()
		local slot0
		slot0 = {}

		for slot4 = 1, slot0_1.count do
			table.insert(slot0, slot0_1.furniture.id)
		end

		return slot0
	end

	onButton(slot0_1, slot0_1.goldPurchaseBtn, function ()
		slot0_1:emit(NewBackYardShopMediator.ON_SHOPPING, slot1_1(), PlayerConst.ResDormMoney)
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gemPurchaseBtn, function ()
		slot0_1:emit(NewBackYardShopMediator.ON_SHOPPING, slot1_1(), PlayerConst.ResDiamond)
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftArr, function ()
		if slot0_1.count <= 1 then
			return
		end

		slot0_1.count = slot0_1.count - 1

		slot0_1:UpdatePrice()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rightArr, function ()
		if slot0_1.count == slot0_1.maxCount then
			return
		end

		slot0_1.count = slot0_1.count + 1

		slot0_1:UpdatePrice()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot0_1.count = slot0_1.maxCount

		slot0_1:UpdatePrice()
	end, SFX_PANEL)
end

slot0_0.PlayerUpdated = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3)
	slot0.dorm = slot2
	slot0.furniture = slot1
	slot0.count = 1
	slot0.player = slot3
	slot0.maxCount = slot1:getConfig("count") - slot1.count
	slot4 = slot0.maxCount > 1

	setActive(slot0.maxBtn, slot4)
	setAnchoredPosition(slot0.countPanel, {
		x = slot4 and 200 or 258
	})

	slot0.maxBtnTxt.text = "MAX"

	slot0:UpdateMainInfo()
	slot0:UpdateSkinType()
	slot0:Show()
	setText(slot0.gemPurchaseBtn:Find("content/Text"), i18n("word_buy"))
	setText(slot0.goldPurchaseBtn:Find("content/Text"), i18n("word_buy"))
	setActive(slot0.goldPurchaseIcon, true)
	setActive(slot0.gemPurchaseIcon, true)
end

slot0_0.UpdateSkinType = function(slot0)
	local slot1
	slot1 = Goods.FurnitureId2Id(slot0.furniture.id)
	slot2 = Goods.ExistFurniture(slot1)

	setActive(slot0.shipTr, slot2)

	if slot2 then
		slot5 = pg.ship_skin_template[Goods.Id2ShipSkinId(Goods.GetFurnitureConfig(slot1).id)]

		GetImageSpriteFromAtlasAsync("QIcon/" .. slot5.prefab, "", slot0.shipIcon.gameObject)

		slot0.shipTxt.text = shortenString(ShipGroup.getDefaultShipConfig(slot5.ship_group).name .. "-" .. slot5.name, 15)
	end
end

slot0_0.UpdateMainInfo = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot7
	slot1 = slot0.furniture
	slot0.nameTxt.text = HXSet.hxLan(slot1:getConfig("name"))
	slot0.themeTxt.text = slot1:GetThemeName()
	slot0.descTxt.text = HXSet.hxLan(slot1:getConfig("describe"))

	slot0:UpdateIcon()
	slot0:UpdatePrice()

	slot3 = slot1:canPurchaseByDormMoeny()
	slot4 = slot1:canPurchaseByGem()

	setActive(slot0.goldPurchaseBtn, slot3)
	setActive(slot0.gemPurchaseBtn, slot4)
	setActive(slot0.gemIcon, slot4)
	setActive(slot0.gemCount, slot4)
	setActive(slot0.goldIcon, slot3)

	slot7 = slot3

	setActive(slot0.goldCount, slot7)
	setActive(slot0.line, slot3 and slot4)

	slot5 = slot0.goldPurchaseBtn:GetComponent(typeof(LayoutElement))
	slot6 = slot0.gemPurchaseBtn:GetComponent(typeof(LayoutElement))

	if slot4 and slot3 then
		slot5.preferredWidth = 239
		slot6.preferredWidth = 239
	elseif slot4 and not slot3 then
		slot5.preferredWidth = 0
		slot6.preferredWidth = 510
	elseif not slot4 and slot3 then
		slot5.preferredWidth = 510
		slot6.preferredWidth = 0
	end

	slot0.maxCnt.text = ""

	if slot1:getConfig("count") > 1 then
		slot0.maxCnt.text = slot1.count .. "/" .. slot1:getConfig("count")
	end
end

slot0_0.UpdateEnergy = function(slot0_1, slot1)
	local slot2, slot4, slot7, slot8
	slot2 = slot0_1.dorm:getComfortable()
	slot4 = slot0_1.dorm:getComfortable(slot1) - slot2

	LoadSpriteAtlasAsync("ui/CourtyardUI_atlas", "express_" .. slot0_1.dorm:_GetComfortableLevel(), function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.energyIcon.sprite = slot0

		slot0_1.energyIcon:SetNativeSize()
	end)

	slot7 = Color.New(0.5921569, 0.8470588, 0.4235294, 1)
	slot8 = Color.New(0.945098, 0.7960784, 0.3019608, 1)
	slot0_1.energyAddition.color = slot4 > 0 and slot7 or slot8
	slot0_1.energyTxt.text = slot2
	slot0_1.energyAdditionTxt.text = " +" .. slot4
end

slot0_0.UpdatePrice = function(slot0)
	local slot2, slot4
	slot1 = slot0.furniture
	slot2 = slot1:getPrice(PlayerConst.ResDormMoney)
	slot0.gemCount.text = slot1:getPrice(PlayerConst.ResDiamond) * slot0.count
	slot0.goldCount.text = slot2 * slot0.count
	slot0.countTxt.text = slot0.count
	slot4 = {}

	for slot8 = 1, slot0.count do
		table.insert(slot4, Furniture.New({
			id = slot0.furniture.id
		}))
	end

	slot0:UpdateEnergy(slot4)
end

slot0_0.UpdateIcon = function(slot0_1)
	local slot2, slot1_1
	slot0_1.icon.sprite = GetSpriteFromAtlas("furnitureicon/" .. slot0_1.furniture:getConfig("icon"), "")

	slot0_1.icon:SetNativeSize()
	setActive(slot0_1.icon.gameObject, true)

	slot1_1 = pg.furniture_data_template[slot0_1.furniture.configId]
	slot2 = slot1_1.interAction ~= nil or slot1_1.spine ~= nil and slot1_1.spine[2] ~= nil

	setActive(slot0_1.playBtn, false)
	onButton(slot0_1, slot0_1.playBtn, function ()
		local slot0, slot2
		slot0 = Goods.FurnitureId2Id(slot0_1.furniture.id)
		slot2 = 312011

		if Goods.ExistFurniture(slot0) then
			slot2 = Goods.Id2ShipSkinId(slot0)
		end

		slot0_1.interactionPreview = CourtyardInteractionPreview.New(pg.UIMgr.GetInstance().OverlayMain, slot0_1._event)

		slot0_1.interactionPreview:ExecuteAction("Show", slot1_1.id, slot2)
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	slot0.isShowing = true

	slot0_0.super.Show(slot0)
	SetParent(slot0._tf, pg.UIMgr.GetInstance().OverlayMain)
end

slot0_0.Hide = function(slot0)
	slot0.isShowing = false

	slot0_0.super.Hide(slot0)
	SetParent(slot0._tf, slot0._parentTf)

	if slot0.interactionPreview then
		slot0.interactionPreview:Destroy()

		slot0.interactionPreview = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.isShowing then
		slot0:Hide()
	end
end

return slot0_0
