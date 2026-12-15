local slot0_0
slot0_0 = class("BackYardThemeTemplateListPage", import("...Shop.pages.BackYardThemePage"))
slot0_0.nextClickRefreshTime = 0

slot0_0.getUIName = function(slot0)
	return "BackYardThemeTemplateThemePage"
end

slot0_0.LoadDetail = function(slot0)
	setActive(slot0._tf:Find("adpter/descript"), false)
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1, slot4_1
	slot0_0.super.OnInit(slot0_1)

	slot1_1 = slot0_1._tf
	slot0_1.tipBg = slot1_1:Find("tip")
	slot0_1.tips = {
		slot0_1._tf:Find("tip1"),
		slot0_1._tf:Find("tip2"),
		slot0_1._tf:Find("tip3")
	}
	slot0_1.goBtn = slot0_1._tf:Find("adpter/go_btn")
	slot0_1.helpBtn = slot0_1._tf:Find("adpter/help")
	slot0_1.rawImage = slot0_1._tf:Find("preview_raw"):GetComponent(typeof(RawImage))
	slot0_1.listRect = slot0_1._tf:Find("list/frame")
	slot1_1 = slot0_1._tf
	slot0_1.refreshBtns = slot1_1:Find("adpter/refresh_btns")
	slot0_1.btns = {
		[5] = slot0_1.refreshBtns:Find("random"),
		[3] = slot0_1.refreshBtns:Find("hot"),
		[2] = slot0_1.refreshBtns:Find("new")
	}

	setText(slot0_1.refreshBtns:Find("random/Text"), i18n("word_random"))
	setText(slot0_1.refreshBtns:Find("random/sel/Text"), i18n("word_random"))
	setText(slot0_1.refreshBtns:Find("hot/Text"), i18n("word_hot"))
	setText(slot0_1.refreshBtns:Find("hot/sel/Text"), i18n("word_hot"))
	setText(slot0_1.refreshBtns:Find("new/Text"), i18n("word_new"))

	slot4_1 = "word_new"

	setText(slot0_1.refreshBtns:Find("new/sel/Text"), i18n(slot4_1))

	for slot4_1, slot5_1 in pairs(slot0_1.btns) do
		onButton(slot0_1, slot5_1, function ()
			if slot0_1:CanClickRefBtn(slot4_1) then
				if slot0_1.selectedRefBtn then
					setActive(slot0_1.selectedRefBtn:Find("sel"), false)
					setActive(slot0_1.selectedRefBtn:Find("Text"), true)
				end

				setActive(slot5_1:Find("sel"), true)
				setActive(slot5_1:Find("Text"), false)
				slot0_1:SwitchPage(slot4_1, 1)

				slot0_1.selectedRefBtn = slot5_1
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.helpBtn, function ()
		_backYardThemeTemplateMsgbox:ShowHelp({
			helps = pg.gametip.backyard_theme_template_shop_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(NewBackYardThemeTemplateMediator.GO_DECORATION)
	end, SFX_PANEL)
	slot0_1.scrollRect.onValueChanged:RemoveAllListeners()

	slot0_1.arrLeftBtnShop = slot0_1._tf:Find("list/frame/zuobian_shop")
	slot0_1.arrRightBtnShop = slot0_1._tf:Find("list/frame/youbian_shop")

	onButton(slot0_1, slot0_1.arrLeftBtnShop, function ()
		local slot0, slot1
		if slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
			slot0 = getProxy(DormProxy).PAGE
			slot1 = getProxy(DormProxy).TYPE

			if slot0 > 1 then
				slot0_1:SwitchPage(slot1, slot0 - 1, true)
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.arrRightBtnShop, function ()
		if slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
			getProxy(DormProxy).ClickPage = true

			slot0_1:SwitchPage(getProxy(DormProxy).TYPE, getProxy(DormProxy).PAGE + 1, true)
		end
	end, SFX_PANEL)

	slot1_1 = function()
		if slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
			slot0_1:emit(NewBackYardThemeTemplateMediator.ON_GET_SPCAIL_TYPE_TEMPLATE, BackYardConst.ThemeSortIndex2ServerIndex(slot0_1.sortIndex, slot0_1.asc))
		else
			slot0_1:SetTotalCount()
		end
	end

	slot0_1.descPages = BackYardThemeTemplateDescPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.descPages.OnSortChange = function(slot0)
		slot0_1.asc = slot0

		slot1_1()
	end

	slot0_1.contextData.infoPage = BackYardThemeTemplateInfoPage.New(slot0_1._parentTf, slot0_1.event, slot0_1.contextData)
	slot0_1.contextData.furnitureMsgBox = BackYardFurnitureMsgBoxPage.New(slot0_1._parentTf, slot0_1.event, slot0_1.contextData)
	slot0_1.contextData.themeMsgBox = BackYardThemeTemplatePurchaseMsgbox.New(slot0_1._parentTf, slot0_1.event, slot0_1.contextData)

	setText(slot0_1.goBtn:Find("Text"), i18n("courtyard_label_go"))
	setText(slot0_1._tf:Find("tip1"), i18n("courtyard_label_empty_template_list"))
	setText(slot0_1._tf:Find("tip2"), i18n("courtyard_label_empty_custom_template_list"))
	setText(slot0_1._tf:Find("tip3"), i18n("courtyard_label_empty_collection_list"))
end

slot0_0.InitInput = function(slot0_1)
	onInputChanged(slot0_1, slot0_1.searchInput, function ()
		setActive(slot0_1.searchClear, getInputText(slot0_1.searchInput) ~= "")
	end)
	onInputEndEdit(slot0_1, slot0_1.searchInput, function ()
		slot0_1:OnSearchKeyChange()
	end)
end

slot0_0.UpdateArr = function(slot0)
	local slot1
	if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		slot1 = getProxy(DormProxy).PAGE

		setActive(slot0.arrLeftBtnShop, slot1 > 1)
		setActive(slot0.arrRightBtnShop, slot1 < getProxy(DormProxy).lastPages[getProxy(DormProxy).TYPE] or not getProxy(DormProxy).ClickPage)
	elseif slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
		setActive(slot0.arrLeftBtnShop, false)
		setActive(slot0.arrRightBtnShop, false)
	else
		setActive(slot0.arrLeftBtnShop, false)
		setActive(slot0.arrRightBtnShop, false)
	end
end

slot0_0.CanClickRefBtn = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(DormProxy).TYPE
	slot3 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot3 < slot0_0.nextClickRefreshTime then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_shop_refresh_frequently", math.ceil(slot0_0.nextClickRefreshTime - slot3)))

		return false
	end

	if slot2 == slot1 and slot1 ~= 5 then
		return false
	end

	return true
end

slot0_0.SwitchPage = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = slot0.timeType

	if getProxy(DormProxy).TYPE ~= slot1 or slot3 then
		slot0:emit(NewBackYardThemeTemplateMediator.ON_REFRESH, slot1, slot2, slot5, slot3)

		if not slot3 then
			slot0_0.nextClickRefreshTime = BackYardConst.MANUAL_REFRESH_THEME_TEMPLATE_TIME + pg.TimeMgr.GetInstance():GetServerTime()
		end
	end
end

slot0_0.UpdateDorm = function(slot0, slot1)
	slot0.dorm = slot1

	if slot0.contextData.infoPage:GetLoaded() and slot0.contextData.infoPage:isShowing() then
		slot0.contextData.infoPage:ExecuteAction("DormUpdated", slot1)
	end

	if slot0.descPages:GetLoaded() then
		slot0.descPages:ExecuteAction("UpdateDorm", slot1)
	end
end

slot0_0.PlayerUpdated = function(slot0, slot1)
	slot0.player = slot1

	if slot0.contextData.infoPage:GetLoaded() and slot0.contextData.infoPage:isShowing() then
		slot0.contextData.infoPage:ExecuteAction("OnPlayerUpdated", slot1)
	end

	if slot0.descPages:GetLoaded() then
		slot0.descPages:ExecuteAction("PlayerUpdated", slot1)
	end
end

slot0_0.FurnituresUpdated = function(slot0, slot1)
	if slot0.contextData.infoPage:GetLoaded() and slot0.contextData.infoPage:isShowing() then
		slot0.contextData.infoPage:ExecuteAction("FurnituresUpdated", slot1)
	end
end

slot0_0.ThemeTemplateUpdate = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.list) do
		if slot6.id == slot1.id then
			slot0.list[slot5] = slot1

			break
		end
	end

	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.template.id == slot1.id then
			slot6:Update(slot1)
		end
	end

	if slot0.descPages:GetLoaded() then
		slot0.descPages:ThemeTemplateUpdate(slot1)
	end
end

slot0_0.ThemeTemplatesUpdate = function(slot0, slot1)
	slot0:Flush(slot1)
end

slot0_0.OnSearchKeyChange = function(slot0)
	slot0:emit(NewBackYardThemeTemplateMediator.ON_SEARCH, slot0.pageType, getInputText(slot0.searchInput))
end

slot0_0.ShopSearchKeyChange = function(slot0, slot1)
	slot0.searchTemplate = slot1

	slot0:InitThemeList()

	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.themeVO.id == slot1.id then
			triggerButton(slot6._tf)

			break
		end
	end
end

slot0_0.OnSearchKeyEditEnd = function(slot0)
	local slot1
	slot1 = getInputText(slot0.searchInput)

	if not slot1 or slot1 == "" then
		slot0:emit(NewBackYardThemeTemplateMediator.ON_SEARCH, slot0.pageType, slot1)
	end
end

slot0_0.ClearShopSearchKey = function(slot0)
	slot0.searchTemplate = nil

	slot0:InitThemeList()
	slot0:ForceActiveFirstCard()
end

slot0_0.DeleteCustomThemeTemplate = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.list) do
		if slot6.id == slot1 then
			table.remove(slot0.list, slot5)

			break
		end
	end

	slot0:InitThemeList()
	slot0:ForceActiveFirstCard()
end

slot0_0.DeleteCollectionThemeTemplate = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.list) do
		if slot6.id == slot1 then
			table.remove(slot0.list, slot5)

			break
		end
	end

	slot0:InitThemeList()
	slot0:ForceActiveFirstCard()
end

slot0_0.AddCollectionThemeTemplate = function(slot0, slot1)
	table.insert(slot0.list, slot1)
	slot0:InitThemeList()
end

slot0_0.DeleteShopThemeTemplate = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.list) do
		if slot6.id == slot1 then
			table.remove(slot0.list, slot5)

			break
		end
	end

	slot0:InitThemeList()
	slot0:ForceActiveFirstCard()
end

slot0_0.ThemeTemplatesErro = function(slot0)
	slot0:UpdateArr()
end

slot0_0.GetData = function(slot0)
	if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		table.sort(slot0.list, function (slot0, slot1)
			return slot0.sortIndex < slot1.sortIndex
		end)
	else
		slot1, slot2 = nil

		if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
			slot1, slot2 = BackYardConst.ServerIndex2ThemeSortIndex(getProxy(DormProxy).TYPE)
		else
			slot1 = defaultValue(slot0.sortIndex, 1)
			slot2 = defaultValue(slot0.asc, true)
		end
	end

	return slot0.list
end

slot0_0.OnDormUpdated = function(slot0)
end

slot0_0.OnPlayerUpdated = function(slot0)
end

slot0_0.BlurView = function(slot0)
end

slot0_0.UnBlurView = function(slot0)
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot0.searchTemplate = nil
	slot0.searchKey = ""
	slot0.pageType = slot1
	slot0.dorm = slot3
	slot0.player = slot4

	slot0:Flush(slot2)

	if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		slot5 = getProxy(DormProxy).TYPE
		slot6 = getProxy(DormProxy).PAGE

		setActive(slot0.btns[slot5]:Find("sel"), true)

		slot0.selectedRefBtn = slot0.btns[slot5]

		if getProxy(DormProxy):NeedRefreshThemeTemplateShop() then
			slot0:SwitchPage(slot5, slot6, true)
		end
	end

	setActive(slot0.refreshBtns, slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP)
	setActive(slot0.searchInput.gameObject, slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_SHOP)

	if slot0.pageType == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION and getProxy(DormProxy):NeedCollectionTip() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("BackYard_collection_be_delete_tip"))
	end

	if getProxy(DormProxy):NeedShopShowHelp() then
		-- Nothing
	end

	if slot0.pageType ~= BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		for slot8, slot9 in pairs(slot0.btns) do
			setActive(slot9:Find("sel"), false)
			setActive(slot9:Find("Text"), true)
		end
	end
end

slot0_0.Flush = function(slot0_1, slot1)
	slot0_1:Show()

	slot0_1.list = slot1 or {}

	slot0_1:InitThemeList()
	slot0_1:UpdateArr()

	slot0_1.card = nil

	onNextTick(function ()
		slot0_1:ForceActiveFirstCard()
	end)
end

slot0_0.InitThemeList = function(slot0)
	setActive(slot0.rawImage.gameObject, false)
	slot0:SetTotalCount()
end

slot0_0.SetTotalCount = function(slot0)
	slot0.disPlays = {}
	slot1 = slot0:GetData()

	if slot0.searchTemplate then
		table.insert(slot0.disPlays, slot0.searchTemplate)
	else
		for slot5, slot6 in ipairs(slot1) do
			if slot6:MatchSearchKey(slot0.searchKey) then
				table.insert(slot0.disPlays, slot6)
			end
		end
	end

	slot0.scrollRect.enabled = true

	slot0.scrollRect:SetTotalCount(#slot0.disPlays)
end

slot0_0.ForceActiveFirstCard = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = #slot0_1.disPlays == 0

	setActive(slot0_1.tipBg, slot1)

	slot2 = GetOrAddComponent(slot0_1.listRect, typeof(CanvasGroup))
	slot2.alpha = slot1 and 0 or 1
	slot2.blocksRaycasts = not slot1

	_.each(slot0_1.tips, function (slot0)
		setActive(slot0, slot0.gameObject.name == "tip" .. tostring(slot0_1.pageType) and #slot0_1.disPlays == 0)
	end)
	setActive(slot0_1.goBtn, slot0_1.pageType == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM and #slot0_1.disPlays == 0)

	if #slot0_1.disPlays == 0 then
		slot0_1.descPages:ExecuteAction("Hide")

		return
	end

	slot3 = slot0_1.disPlays[1]

	for slot7, slot8 in pairs(slot0_1.cards) do
		if slot3.id == slot8.template.id then
			triggerButton(slot8._tf)

			break
		end
	end
end

slot0_0.NoSelected = function(slot0)
	return false
end

slot0_0.CreateCard = function(slot0, slot1)
	return BackYardThemeTemplateCard.New(slot1)
end

slot0_0.OnUpdateCard = function(slot0, slot1, slot2)
	local slot3_1
	slot0_0.super.OnUpdateCard(slot0, slot1, slot2)

	slot3_1 = slot0.cards[slot2]

	if slot3_1.template:ShouldFetch() then
		slot0:emit(NewBackYardThemeTemplateMediator.ON_GET_THEMPLATE_DATA, slot3_1.template.id, function (slot0)
			slot3_1:FlushData(slot0)
		end)
	end
end

slot0_0.OnCardClick = function(slot0_1, slot1_1)
	local slot2_1
	if slot1_1.template == slot0_1.card then
		return
	end

	if slot0_1.descPages:GetLoaded() then
		slot0_1.descPages:Hide()
	end

	setActive(slot0_1.rawImage.gameObject, false)

	slot2_1 = function(slot0)
		BackYardThemeTempalteUtil.GetTexture(slot0:GetTextureName(), slot0:GetImageMd5(), function (slot0)
			if not IsNil(slot0_1.rawImage) and slot0 then
				slot0_1.rawImage.texture = slot0

				setActive(slot0_1.rawImage.gameObject, true)
				slot0_1.rawImage:SetNativeSize()
			end
		end)
		slot0_1.descPages:ExecuteAction("SetUp", slot0_1.pageType, slot1_1.template, slot0_1.dorm, slot0_1.player)
	end

	if slot1_1.template:ShouldFetch() then
		slot0_1:emit(NewBackYardThemeTemplateMediator.ON_GET_THEMPLATE_DATA, slot1_1.template.id, function (slot0)
			slot2_1(slot1_1.template)
		end)
	else
		slot2_1(slot1_1.template)
	end

	slot0_1.card = slot1_1.template
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	slot0.descPages.OnSortChange = nil

	slot0.descPages:Destroy()
	slot0.contextData.infoPage:Destroy()
	slot0.contextData.furnitureMsgBox:Destroy()
	slot0.contextData.themeMsgBox:Destroy()

	if not IsNil(slot0.rawImage.texture) then
		Object.Destroy(slot0.rawImage.texture)

		slot0.rawImage.texture = nil
	end
end

return slot0_0
