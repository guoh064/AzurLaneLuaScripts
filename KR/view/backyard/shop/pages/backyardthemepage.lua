local slot0_0, slot1_0, slot2_0
slot0_0 = class("BackYardThemePage", import(".BackYardShopBasePage"))

slot0_0.getUIName = function(slot0)
	return "BackYardThemePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0:LoadList()
	slot0:LoadDetail()

	slot0.largeSpLoader = BackYardLargeSpriteLoader.New(6)
end

slot0_0.LoadList = function(slot0)
	slot0._parentTF = slot0._tf.parent
	slot0.adpter = slot0._tf:Find("adpter")
	slot0.themeContainer = slot0._tf:Find("list/frame")
	slot0.scrollRect = slot0._tf:Find("list/frame/mask/content"):GetComponent("LScrollRect")
	slot0.scrollRectWidth = slot0._tf:Find("list/frame/mask").rect.width
	slot0.searchInput = slot0._tf:Find("adpter/search")
	slot0.searchClear = slot0.searchInput:Find("clear")

	setText(slot0.searchInput:Find("Placeholder"), i18n("courtyard_label_search_holder"))
end

slot0_0.LoadDetail = function(slot0_1)
	slot0_1.purchaseBtn = slot0_1._tf:Find("adpter/descript/btn_goumai")
	slot0_1.title = slot0_1._tf:Find("adpter/descript/title"):GetComponent(typeof(Text))
	slot0_1.desc = slot0_1._tf:Find("adpter/descript/desc"):GetComponent(typeof(Text))
	slot0_1.actualPrice = slot0_1._tf:Find("adpter/descript/price/actual_price")
	slot0_1.actualPriceTxt = slot0_1._tf:Find("adpter/descript/price/actual_price/Text"):GetComponent(typeof(Text))
	slot0_1.goldTxt = slot0_1._tf:Find("adpter/descript/price/price/Text"):GetComponent(typeof(Text))
	slot0_1.preview = slot0_1._tf:Find("preview"):GetComponent(typeof(Image))
	slot0_1.descript = slot0_1._tf:Find("adpter/descript")
	slot0_1.infoPage = BackYardThemeInfoPage.New(slot0_1._tf.parent, slot0_1.event, slot0_1.contextData)

	slot0_1.infoPage.OnEnter = function()
		slot0_1:UnBlurView()
	end

	slot0_1.infoPage.OnExit = function()
		slot0_1:BlurView()
	end

	slot0_1.infoPage.OnPrevTheme = function()
		slot0_1:OnInfoPagePrevTheme()
	end

	slot0_1.infoPage.OnNextTheme = function()
		slot0_1:OnInfoPageNextTheme()
	end

	onButton(slot0_1, slot0_1.purchaseBtn, function ()
		slot0_1.infoPage:ExecuteAction("SetUp", slot0_1:GetSelectedIndex(), slot0_1.selected, slot0_1.dorm, slot0_1.player)
	end, SFX_PANEL)
	setText(slot0_1.purchaseBtn:Find("Text"), i18n("word_buy"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitCard(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateCard(slot0, slot1)
	end

	slot0_1:InitInput()
	onButton(slot0_1, slot0_1.searchClear, function ()
		setInputText(slot0_1.searchInput, "")
	end, SFX_PANEL)
end

slot0_0.InitInput = function(slot0_1)
	onInputChanged(slot0_1, slot0_1.searchInput, function ()
		setActive(slot0_1.searchClear, getInputText(slot0_1.searchInput) ~= "")
		slot0_1:OnSearchKeyChange()
	end)
end

slot0_0.GetData = function(slot0)
	local slot1, slot3, slot4, slot5_1, slot6_1, slot7_1
	slot1 = {}
	slot3 = getInputText(slot0.searchInput)
	slot4 = slot0.dorm:GetPurchasedFurnitures()
	slot5_1 = {}

	for slot9, slot10 in ipairs(getProxy(DormProxy):GetSystemThemes()) do
		if not slot10:IsOverTime() and slot10:MatchSearchKey(slot3) then
			table.insert(slot1, slot10)

			slot5_1[slot10.id] = slot10:IsPurchased(slot4) and 1 or 0
		end
	end

	slot6_1 = pg.backyard_theme_template

	slot7_1 = function(slot0, slot1)
		if slot6_1[slot0.id].hot == slot6_1[slot1.id].hot then
			return slot6_1[slot1.id].order < slot6_1[slot0.id].order
		else
			return slot6_1[slot1.id].hot < slot6_1[slot0.id].hot
		end
	end

	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot5_1[slot0.id]
		slot3 = slot5_1[slot1.id]

		if slot2 == slot3 then
			if slot6_1[slot0.id].new == slot6_1[slot1.id].new then
				return slot7_1(slot0, slot1)
			else
				return slot6_1[slot1.id].new < slot6_1[slot0.id].new
			end
		else
			return slot2 < slot3
		end
	end)

	return slot1
end

slot0_0.FurnituresUpdated = function(slot0, slot1)
	if slot0.infoPage:GetLoaded() then
		slot0.infoPage:ExecuteAction("FurnituresUpdated", slot1)
	end

	if slot0.card then
		slot0:UpdatePrice(slot0.card)
	end

	slot0:InitThemeList()
end

slot0_0.OnDormUpdated = function(slot0)
	if slot0.infoPage:GetLoaded() then
		slot0.infoPage:ExecuteAction("DormUpdated", slot0.dorm)
	end
end

slot0_0.OnPlayerUpdated = function(slot0)
	if slot0.infoPage:GetLoaded() then
		slot0.infoPage:ExecuteAction("OnPlayerUpdated", slot0.player)
	end
end

slot0_0.OnSetUp = function(slot0)
	slot0:InitThemeList()
	slot0:BlurView()
end

slot0_0.InitThemeList = function(slot0_1)
	slot0_1.disPlays = slot0_1:GetData()

	onNextTick(function ()
		slot0_1.scrollRect.enabled = true

		slot0_1.scrollRect:SetTotalCount(#slot0_1.disPlays)
	end)
end

slot0_0.OnSearchKeyChange = function(slot0)
	slot0:InitThemeList()
end

slot0_0.CreateCard = function(slot0, slot1)
	return BackYardThemeCard.New(slot1)
end

slot0_0.OnInitCard = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1:CreateCard(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		local slot0
		slot0_1:OnCardClick(slot2_1)

		slot0 = slot0_1.selected
		slot0_1.selected = slot2_1.themeVO

		if slot0 then
			for slot4, slot5 in pairs(slot0_1.cards) do
				if slot5.themeVO.id == slot0.id and slot5._go.name ~= "-1" then
					preCard = slot5

					break
				end
			end

			if preCard then
				preCard:UpdateSelected(slot0_1.selected)
			end
		end

		slot2_1:UpdateSelected(slot0_1.selected)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateCard = function(slot0, slot1, slot2)
	local slot3
	if not slot0.cards[slot2] then
		slot0:OnInitCard(slot2)
	end

	slot3 = slot0.cards[slot2]
	slot5 = slot0.disPlays[slot1 + 1]

	slot3:Update(slot5, slot5:IsPurchased(slot0.dorm:GetPurchasedFurnitures()))
	slot3:UpdateSelected(slot0.selected)

	if slot0:NoSelected() and slot1 == 0 then
		triggerButton(slot3._go)
	end
end

slot0_0.NoSelected = function(slot0_1)
	return not slot0_1.selected or not _.any(slot0_1.disPlays, function (slot0)
		return slot0.id == slot0_1.selected.id
	end)
end

slot0_0.OnCardClick = function(slot0, slot1)
	slot0:UpdateMainPage(slot1.themeVO)
end

slot0_0.UpdateMainPage = function(slot0_1, slot1)
	local slot4, slot6
	if slot1 == slot0_1.card then
		return
	end

	slot0_1.title.text = string.gsub(string.gsub(slot1:getConfig("name"), "<size=%d+>", ""), "</size>", "")
	slot0_1.desc.text = slot1:getConfig("desc")
	slot4 = slot1:getConfig("discount")

	setActive(slot0_1.actualPrice, slot1:HasDiscount())
	slot0_1:UpdatePrice(slot1)

	slot6 = slot0_1.largeSpLoader

	slot6:LoadSpriteAsync("BackYardTheme/theme_" .. slot1.id, function (slot0)
		if IsNil(slot0_1.preview) then
			return
		end

		slot0_1.preview.sprite = slot0
		slot0_1.preview.enabled = true
	end)

	slot0_1.card = slot1
end

slot0_0.UpdatePrice = function(slot0, slot1)
	slot0.goldTxt.text, slot0.actualPriceTxt.text = slot0:CalcThemePrice(slot1)
end

slot0_0.GetAddList = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot4 = slot0.dorm:GetPurchasedFurnitures()

	for slot8, slot9 in ipairs(slot1:GetFurnitures()) do
		if not slot4[slot9] then
			table.insert(slot2, Furniture.New({
				id = slot9
			}))
		end
	end

	return slot2
end

slot0_0.CalcThemePrice = function(slot0, slot1)
	local slot3, slot4
	slot3 = 0
	slot4 = 0

	for slot8, slot9 in ipairs(slot0:GetAddList(slot1)) do
		slot4 = slot4 + slot9:getConfig("dorm_icon_price")
		slot3 = slot3 + slot9:getPrice(PlayerConst.ResDormMoney)
	end

	return slot3, slot4
end

slot1_0 = function(slot0, slot1)
	slot2 = nil

	for slot6, slot7 in pairs(slot0) do
		if slot7.themeVO.id == slot1.id then
			slot2 = slot7

			break
		end
	end

	return slot2
end

slot2_0 = function(slot0, slot1, slot2)
	return math.abs(slot0:HeadIndexToValue(slot2) - slot0:HeadIndexToValue(slot1))
end

slot0_0.GetSelectedIndex = function(slot0)
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.disPlays) do
		if slot6.id == slot0.selected.id then
			slot1 = slot5

			break
		end
	end

	return slot1
end

slot0_0.OnSwitchToNextTheme = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1:GetSelectedIndex()

	if slot1 >= #slot0_1.disPlays then
		return false
	end

	slot2 = slot0_1.disPlays[slot1 + 1]
	slot3 = slot1_0(slot0_1.cards, slot2)

	slot4 = function(slot0)
		return go(slot0_1.scrollRect).transform.localPosition.x + slot0_1.scrollRectWidth / 2 < go(slot0_1.scrollRect).transform.parent:InverseTransformPoint(slot0._tf.position).x
	end

	if not slot3 or slot3 and slot4(slot3) then
		slot0_1.scrollRect:ScrollTo(slot0_1.scrollRect.value + slot2_0(slot0_1.scrollRect, 1, 2), true)

		slot3 = slot1_0(slot0_1.cards, slot2)
	end

	if slot3 then
		triggerButton(slot3._go)
	end

	return true
end

slot0_0.OnSwitchToPrevTheme = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1:GetSelectedIndex()

	if slot1 <= 1 then
		return false
	end

	slot2 = slot0_1.disPlays[slot1 - 1]
	slot3 = slot1_0(slot0_1.cards, slot2)

	slot4 = function(slot0)
		return go(slot0_1.scrollRect).transform.parent:InverseTransformPoint(slot0._tf.position).x < go(slot0_1.scrollRect).transform.localPosition.x - slot0_1.scrollRectWidth / 2
	end

	if not slot3 or slot3 and slot4(slot3) then
		slot0_1.scrollRect:ScrollTo(slot0_1.scrollRect.value - slot2_0(slot0_1.scrollRect, 1, 2), true)

		slot3 = slot1_0(slot0_1.cards, slot2)
	end

	if slot3 then
		triggerButton(slot3._go)
	end

	return true
end

slot0_0.OnInfoPagePrevTheme = function(slot0)
	if slot0:OnSwitchToPrevTheme() then
		triggerButton(slot0.purchaseBtn)
	end
end

slot0_0.OnInfoPageNextTheme = function(slot0)
	if slot0:OnSwitchToNextTheme() then
		triggerButton(slot0.purchaseBtn)
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:UnBlurView()
end

slot0_0.BlurView = function(slot0)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0.adpter, {
		pbList = {
			slot0._tf:Find("adpter/descript")
		}
	})
end

slot0_0.UnBlurView = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.adpter, slot0._tf)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.largeSpLoader then
		slot0.largeSpLoader:Dispose()

		slot0.largeSpLoader = nil
	end

	if slot0.infoPage then
		slot0.infoPage.OnExit = nil
		slot0.infoPage.OnEnter = nil
		slot0.infoPage.OnPrevTheme = nil
		slot0.infoPage.OnNextTheme = nil

		slot0.infoPage:Destroy()
	end

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil

	slot0:Hide()
end

return slot0_0
