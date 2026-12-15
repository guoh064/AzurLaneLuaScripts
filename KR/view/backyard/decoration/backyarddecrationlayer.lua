local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0 = class("BackYardDecrationLayer", import("...base.BaseUI"))
slot0.INNER_SELECTED_FURNITRUE = "BackYardDecrationLayer:INNER_SELECTED_FURNITRUE"
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8_0 = 8
slot9_0 = 9

slot0.getUIName = function(slot0)
	return "BackYardDecorationUI"
end

slot0.init = function(slot0_1)
	local slot1
	slot0_1.animation = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.dftAniEvent = slot0_1._tf:GetComponent(typeof(DftAniEvent))
	slot0_1.adpter = slot0_1._tf:Find("adpter")
	slot0_1.pageConainer = slot0_1._tf:Find("adpter/bottom/animroot/root/pages")
	slot0_1.bAnimtion = slot0_1._tf:Find("adpter/bottom"):GetComponent(typeof(Animation))
	slot0_1.shopBtn = slot0_1._tf:Find("adpter/shop_btn")
	slot0_1.saveBtn = slot0_1._tf:Find("adpter/bottom/animroot/save_btn")
	slot0_1.clearBtn = slot0_1._tf:Find("adpter/bottom/animroot/clear_btn")
	slot0_1.bottomTr = slot0_1._tf:Find("adpter/bottom")
	slot0_1.orderBtn = slot0_1._tf:Find("adpter/bottom/animroot/root/fliter_container/order")
	slot0_1.orderBtnTxt = slot0_1.orderBtn:Find("Text"):GetComponent(typeof(Image))
	slot0_1.orderBtnIcon = slot0_1.orderBtn:Find("icon")
	slot0_1.filterBtn = slot0_1._tf:Find("adpter/bottom/animroot/root/fliter_container/filter")
	slot0_1.filterBtnTxt = slot0_1.filterBtn:Find("Text"):GetComponent(typeof(Image))
	slot0_1.filterBtnTxt.sprite = GetSpriteFromAtlas("ui/NewBackYardDecorateUI_atlas", "text_default")

	slot0_1.filterBtnTxt:SetNativeSize()

	slot0_1.searchInput = slot0_1._tf:Find("adpter/bottom/animroot/root/fliter_container/search/search")

	setText(slot0_1.searchInput:Find("holder"), i18n("courtyard_label_search_holder"))

	slot0_1.searchClear = slot0_1._tf:Find("adpter/bottom/animroot/root/fliter_container/search/search/clear")
	slot0_1.hideBtn = slot0_1._tf:Find("adpter/bottom/animroot/root/fliter_container/hide")
	slot0_1.showBtn = slot0_1._tf:Find("adpter/bottom/animroot/show_btn")
	slot1 = slot0_1._tf
	slot0_1.showPutListBtn = slot1:Find("adpter/putlist_btn")
	slot0_1.themePage = BackYardDecorationThemePage.New(slot0_1.pageConainer, slot0_1.event, slot0_1.contextData)
	slot0_1.furniturePage = BackYardDecorationFurniturePage.New(slot0_1.pageConainer, slot0_1.event, slot0_1.contextData)
	slot0_1.putListPage = BackYardDecorationPutlistPage.New(slot0_1.adpter, slot0_1.event, slot0_1.contextData)

	slot0_1.putListPage.OnShow = function(slot0)
		setActive(slot0_1.showPutListBtn, not slot0)
	end

	slot0_1.putListPage.OnShowImmediately = function()
		setActive(slot0_1.showPutListBtn, false)
	end

	slot0_1.contextData.furnitureDescMsgBox = BackYardDecorationDecBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.contextData.filterPanel = BackYardDecorationFilterPanel.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.pages = {
		[slot1_0] = slot0_1.themePage,
		[slot2_0] = slot0_1.furniturePage,
		[slot3_0] = slot0_1.furniturePage,
		[slot4_0] = slot0_1.furniturePage,
		[slot5_0] = slot0_1.furniturePage,
		[slot6_0] = slot0_1.furniturePage,
		[slot7_0] = slot0_1.furniturePage,
		[slot8_0] = slot0_1.furniturePage,
		[slot9_0] = slot0_1.furniturePage
	}
	slot0_1.themeTag = slot0_1._tf:Find("adpter/bottom/animroot/root/theme")

	setText(slot0_1.shopBtn:Find("Text"), i18n("courtyard_label_shop_1"))
	setText(slot0_1.showPutListBtn:Find("Text"), i18n("courtyard_label_placed_furniture"))
	setText(slot0_1.saveBtn:Find("Text"), i18n("courtyard_label_save"))
	setText(slot0_1.clearBtn:Find("Text"), i18n("courtyard_label_clear"))
end

slot0.didEnter = function(slot0_1)
	local slot3, slot1_1
	slot0_1.orderMode = BackYardDecorationFilterPanel.ORDER_MODE_DASC

	slot1_1 = function(slot0)
		local slot1
		slot1 = ""

		if slot0 == BackYardDecorationFilterPanel.ORDER_MODE_ASC then
			slot1 = "text_asc"
			slot0_1.orderBtnIcon.localEulerAngles = Vector3(0, 0, 0)
		elseif slot0 == BackYardDecorationFilterPanel.ORDER_MODE_DASC then
			slot1 = "text_dasc"
			slot0_1.orderBtnIcon.localEulerAngles = Vector3(0, 0, 180)
		end

		slot0_1.orderBtnTxt.sprite = GetSpriteFromAtlas("ui/NewBackYardDecorateUI_atlas", slot1)

		slot0_1.orderBtnTxt:SetNativeSize()
	end

	onToggle(slot0_1, slot0_1.orderBtn, function (slot0)
		slot0_1.orderMode = slot0 and BackYardDecorationFilterPanel.ORDER_MODE_ASC or BackYardDecorationFilterPanel.ORDER_MODE_DASC

		if slot0_1.pageType then
			slot0_1.pages[slot0_1.pageType]:ExecuteAction("OrderModeUpdated", slot0_1.orderMode)
		end

		slot1_1(slot0_1.orderMode)
	end, SFX_PANEL)
	slot1_1(slot0_1.orderMode)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		slot0_1:emit(BackYardDecorationMediator.OPEN_SHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.searchClear, function ()
		setInputText(slot0_1.searchInput, "")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.saveBtn, function ()
		slot0_1.dftAniEvent:SetEndEvent(function ()
			slot0_1.dftAniEvent:SetEndEvent(nil)
			slot0_1:emit(BackYardDecorationMediator.SAVE_ALL)
		end)
		slot0_1.animation:Play("anim_courtyard_decoration_out")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clearBtn, function ()
		slot0_1:emit(BackYardDecorationMediator.ClEAR_ALL, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.filterBtn, function ()
		local slot0
		if not slot0_1.pageType then
			return
		end

		slot0 = slot0_1.pages[slot0_1.pageType]

		slot0:ShowFilterPanel(function (slot0)
			local slot1
			slot1 = nil
			slot0_1.filterBtnTxt.sprite = GetSpriteFromAtlas("ui/NewBackYardDecorateUI_atlas", i18n("backyard_sort_tag_price") == slot0 and "text_price" or i18n("backyard_sort_tag_comfortable") == slot0 and "text_comfortable" or i18n("backyard_sort_tag_size") == slot0 and "text_area" or "text_default")

			slot0_1.filterBtnTxt:SetNativeSize()
		end)
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.searchInput, function (slot0)
		if not slot0_1.pageType then
			return
		end

		setActive(slot0_1.searchClear, slot0 ~= "")
		slot0_1.pages[slot0_1.pageType]:ExecuteAction("SearchKeyUpdated", slot0)
	end)
	onButton(slot0_1, slot0_1.showPutListBtn, function ()
		slot0_1.putListPage:ExecuteAction("SetUp", 0, slot0_1.dorm, slot0_1.themes, slot0_1.orderMode)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.themeTag, function (slot0)
		if slot0 then
			slot0_1:SwitchToPage(slot1_0)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.hideBtn, function ()
		slot0_1.bAnimtion:Play("anim_courtyard_decoration_bottomout")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showBtn, function ()
		slot0_1.bAnimtion:Play("anim_courtyard_decoration_bottomin")
	end, SFX_PANEL)

	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.tags = {
		slot3:Find("adpter/bottom/animroot/root/tags/1"),
		slot3:Find("adpter/bottom/animroot/root/tags/2"),
		slot3:Find("adpter/bottom/animroot/root/tags/3"),
		slot3:Find("adpter/bottom/animroot/root/tags/4"),
		slot3:Find("adpter/bottom/animroot/root/tags/5"),
		slot3:Find("adpter/bottom/animroot/root/tags/6"),
		slot3:Find("adpter/bottom/animroot/root/tags/7"),
		slot3:Find("adpter/bottom/animroot/root/tags/8")
	}

	onNextTick(function ()
		slot0_1:emit(BackYardDecorationMediator.ON_SET_UP)
	end)
end

slot0.SetDorm = function(slot0, slot1)
	slot0.dorm = slot1
end

slot0.UpdateDorm = function(slot0, slot1)
	slot0.dorm = slot1

	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("DormUpdated", slot0.dorm)
	end

	if slot0.putListPage:GetLoaded() and slot0.putListPage:isShowing() then
		slot0.putListPage:ExecuteAction("DormUpdated", slot0.dorm)
	end
end

slot0.OnApplyThemeBefore = function(slot0)
	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("OnApplyThemeBefore")
	end
end

slot0.OnApplyThemeAfter = function(slot0, slot1)
	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("OnApplyThemeAfter", slot1)
	end
end

slot0.UpdateFurnitrue = function(slot0, slot1)
	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("FurnitureUpdated", slot1)
	end
end

slot0.SetThemes = function(slot0, slot1)
	slot0.themes = slot1
end

slot0.CustomThemeAdded = function(slot0, slot1)
	slot0.themes[slot1.id] = slot1

	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("CustomThemeAdded", slot1)
	end
end

slot0.CustomThemeDeleted = function(slot0, slot1)
	slot0.themes[slot1] = nil

	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("CustomThemeDeleted", slot1)
	end
end

slot0.ThemeUpdated = function(slot0)
	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("ThemeUpdated")
	end
end

slot0.UpdateTagTF = function(slot0_1, slot1_1, slot2)
	onToggle(slot0_1, slot2, function (slot0)
		if slot0 then
			slot0_1:SwitchToPage(slot1_1)
		end
	end, SFX_PANEL)
end

slot0.InitPages = function(slot0)
	for slot4, slot5 in ipairs(slot0.tags) do
		slot0:UpdateTagTF(slot4 + 1, slot5)
	end

	triggerToggle(slot0.themeTag, true)
end

slot0.SwitchToPage = function(slot0, slot1)
	local slot2
	if slot0.pageType == slot1 then
		return
	end

	if slot0.page and not slot0.page:GetLoaded() then
		return
	end

	slot2 = slot0.pages[slot1]

	if slot0.page and slot0.page ~= slot2 then
		slot0.page:ExecuteAction("Hide")
	end

	slot2:ExecuteAction("SetUp", slot1, slot0.dorm, slot0.themes, slot0.orderMode)

	slot0.page = slot2
	slot0.pageType = slot1

	setActive(slot0.filterBtn, slot0.pageType ~= slot1_0)
end

slot0.willExit = function(slot0)
	slot0.dftAniEvent:SetEndEvent(nil)
	slot0.themePage:Destroy()
	slot0.furniturePage:Destroy()
	slot0.putListPage:Destroy()
	slot0.contextData.furnitureDescMsgBox:Destroy()
	slot0.contextData.filterPanel:Destroy()
	BackYardThemeTempalteUtil.ClearAllCache()
end

slot0.onBackPressed = function(slot0)
	if slot0.themePage:OnBackPressed() then
		return
	end

	if slot0.furniturePage:OnBackPressed() then
		return
	end

	if slot0.putListPage:OnBackPressed() then
		return
	end

	if slot0.contextData.furnitureDescMsgBox:GetLoaded() and slot0.contextData.furnitureDescMsgBox:isShowing() then
		slot0.contextData.furnitureDescMsgBox:Hide()

		return
	end

	if slot0.contextData.filterPanel:GetLoaded() and slot0.contextData.filterPanel:isShowing() then
		slot0.contextData.filterPanel:Hide()

		return
	end

	triggerButton(slot0.saveBtn)
end

return slot0
