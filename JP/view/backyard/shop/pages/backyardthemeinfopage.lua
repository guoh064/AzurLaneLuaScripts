local slot0_0
slot0_0 = class("BackYardThemeInfoPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BackYardThemeInfoPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollRect = slot0._tf:Find("frame/list"):GetComponent("LScrollRect")
	slot0.nameTxt = slot0._tf:Find("frame/name"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("frame/icon/Image"):GetComponent(typeof(Image))
	slot0.desc = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.backBtn = slot0._tf:Find("frame/back")
	slot0.leftArrBtn = slot0._tf:Find("arr_left")
	slot0.rightArrBtn = slot0._tf:Find("arr_right")
	slot0.gemTxt = slot0._tf:Find("res_gem/Text"):GetComponent(typeof(Text))
	slot0.goldTxt = slot0._tf:Find("res_gold/Text"):GetComponent(typeof(Text))
	slot0.gemAddBtn = slot0._tf:Find("res_gem/jiahao")
	slot0.goldAddBtn = slot0._tf:Find("res_gold/jiahao")
	slot0.purchaseBtn = slot0._tf:Find("frame/purchase_btn")
	slot0.purchaseAllBtn = slot0._tf:Find("frame/purchase_all_btn")

	setText(slot0.purchaseBtn:Find("Text"), i18n("fur_onekey_buy"))
	setText(slot0.purchaseAllBtn:Find("Text"), i18n("fur_all_buy"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitCard(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateCard(slot0, slot1)
	end

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.purchaseBtn, function ()
		slot0_1.contextData.themeMsgBox:ExecuteAction("SetUp", slot0_1.themeVO, slot0_1.dorm, slot0_1.player)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.purchaseAllBtn, function ()
		slot0_1.contextData.themeAllMsgBox:ExecuteAction("SetUp", slot0_1.themeVO, slot0_1.dorm, slot0_1.player)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftArrBtn, function ()
		if slot0_1.OnPrevTheme then
			slot0_1.OnPrevTheme()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rightArrBtn, function ()
		if slot0_1.OnNextTheme then
			slot0_1.OnNextTheme()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goldAddBtn, function ()
		slot0_1:emit(NewBackYardShopMediator.ON_CHARGE, PlayerConst.ResDormMoney)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gemAddBtn, function ()
		slot0_1:emit(NewBackYardShopMediator.ON_CHARGE, PlayerConst.ResDiamond)
	end, SFX_PANEL)
end

slot0_0.OnPlayerUpdated = function(slot0, slot1)
	slot0.player = slot1

	slot0:UpdateRes()
end

slot0_0.DormUpdated = function(slot0, slot1)
	slot0.dorm = slot1
end

slot0_0.FurnituresUpdated = function(slot0, slot1)
	slot2 = slot0.dorm:GetPurchasedFurnitures()

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot2[slot7]

		slot0:OnDisplayUpdated(slot8)
		slot0:OnCardUpdated(slot8)
	end

	slot0:UpdatePurchaseBtn()
end

slot0_0.OnDisplayUpdated = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6.id == slot1.id then
			slot0.displays[slot5] = slot1
		end
	end
end

slot0_0.OnCardUpdated = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.furniture.id == slot1.id then
			slot6:Update(slot1)
		end
	end
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3, slot4)
	slot0:Show()

	slot0.index = slot1
	slot0.dorm = slot3
	slot0.themeVO = slot2
	slot0.player = slot4

	slot0:InitFurnitureList()
	slot0:UpdateThemeInfo()
	slot0:UpdateRes()
end

slot0_0.UpdateRes = function(slot0)
	slot0.gemTxt.text = slot0.player:getTotalGem()
	slot0.goldTxt.text = slot0.player:getResource(PlayerConst.ResDormMoney)
end

slot0_0.InitFurnitureList = function(slot0)
	local slot1
	slot1 = slot0.themeVO:GetFurnitures()
	slot2 = slot0.dorm:GetPurchasedFurnitures()
	slot0.displays = {}

	for slot6, slot7 in ipairs(slot1) do
		table.insert(slot0.displays, slot2[slot7] or Furniture.New({
			id = slot7
		}))
	end

	table.sort(slot0.displays, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:canPurchase() and 1 or 0
		slot3 = slot1:canPurchase() and 1 or 0

		if slot2 == slot3 then
			return slot0.id < slot1.id
		else
			return slot3 < slot2
		end
	end)
	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0_0.OnInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = BackYardFurnitureCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if slot2_1.furniture:canPurchase() then
			slot0_1.contextData.furnitureMsgBox:ExecuteAction("SetUp", slot2_1.furniture, slot0_1.dorm, slot0_1.player)
		end
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateCard = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitCard(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.UpdateThemeInfo = function(slot0_1)
	local slot1
	slot1 = slot0_1.themeVO
	slot0_1.nameTxt.text = HXSet.hxLan(slot1:getConfig("name"))

	GetSpriteFromAtlasAsync("BackYardTheme/theme_" .. slot1.id, "", function (slot0)
		if IsNil(slot0_1.icon) then
			return
		end

		slot0_1.icon.sprite = slot0
	end)
	slot0_1.icon:SetNativeSize()

	slot0_1.desc.text = HXSet.hxLan(slot1:getConfig("desc"))

	slot0_1:UpdatePurchaseBtn()
end

slot0_0.UpdatePurchaseBtn = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.themeVO
	slot1 = slot1:GetFurnitures()
	slot2_1 = slot0_1.dorm
	slot2_1 = slot2_1:GetPurchasedFurnitures()

	setActive(slot0_1.purchaseBtn, _.any(slot1, function (slot0)
		return not slot2_1[slot0]
	end))
	setActive(slot0_1.purchaseAllBtn, _.any(slot1, function (slot0)
		return slot0_1.dorm:GetOwnFurnitureCount(slot0) < pg.furniture_data_template[slot0].count
	end))
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)

	if slot0.OnEnter then
		slot0.OnEnter()
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)

	if slot0.OnExit then
		slot0.OnExit()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Clear()
	end
end

return slot0_0
