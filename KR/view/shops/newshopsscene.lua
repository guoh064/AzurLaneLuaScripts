local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("NewShopsScene", import("..base.BaseUI"))
slot0_0.CATEGORY_ACTIVITY = 1
slot0_0.CATEGORY_MONTH = 2
slot0_0.CATEGORY_SUPPLY = 3
slot0_0.TYPE_ACTIVITY = 1
slot0_0.TYPE_SHOP_STREET = 2
slot0_0.TYPE_MILITARY_SHOP = 3
slot0_0.TYPE_QUOTA = 4
slot0_0.TYPE_SHAM_SHOP = 5
slot0_0.TYPE_FRAGMENT = 6
slot0_0.TYPE_GUILD = 7
slot0_0.TYPE_MEDAL = 8
slot0_0.TYPE_META = 9
slot0_0.TYPE_MINI_GAME = 10
slot0_0.CATEGORY2NAME = {
	[slot0_0.CATEGORY_ACTIVITY] = "activity",
	[slot0_0.CATEGORY_MONTH] = "month",
	[slot0_0.CATEGORY_SUPPLY] = "supply"
}
slot0_0.TYPE2NAME = {
	[slot0_0.TYPE_ACTIVITY] = i18n("activity_shop_title"),
	[slot0_0.TYPE_SHOP_STREET] = i18n("street_shop_title"),
	[slot0_0.TYPE_MILITARY_SHOP] = i18n("military_shop_title"),
	[slot0_0.TYPE_QUOTA] = i18n("quota_shop_title1"),
	[slot0_0.TYPE_SHAM_SHOP] = i18n("sham_shop_title"),
	[slot0_0.TYPE_FRAGMENT] = i18n("fragment_shop_title"),
	[slot0_0.TYPE_GUILD] = i18n("guild_shop_title"),
	[slot0_0.TYPE_MEDAL] = i18n("medal_shop_title"),
	[slot0_0.TYPE_META] = i18n("meta_shop_title"),
	[slot0_0.TYPE_MINI_GAME] = i18n("mini_game_shop_title")
}
slot1_0 = {
	[slot0_0.CATEGORY_ACTIVITY] = {
		slot0_0.TYPE_ACTIVITY
	},
	[slot0_0.CATEGORY_MONTH] = {
		slot0_0.TYPE_QUOTA,
		slot0_0.TYPE_SHAM_SHOP,
		slot0_0.TYPE_MEDAL,
		slot0_0.TYPE_FRAGMENT
	},
	[slot0_0.CATEGORY_SUPPLY] = {
		slot0_0.TYPE_SHOP_STREET,
		slot0_0.TYPE_MILITARY_SHOP,
		slot0_0.TYPE_GUILD,
		slot0_0.TYPE_META,
		slot0_0.TYPE_MINI_GAME
	}
}
slot2_0 = {
	"activity",
	"shopstreet",
	"supplies",
	"quota",
	"sham",
	"fragment",
	"guild",
	"medal",
	"meta",
	"minigame"
}

slot0_0.getUIName = function(slot0)
	return "NewShopsUI"
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1

	if slot0.page then
		slot0.page:SetPlayer(slot1)
	end
end

slot0_0.SetShops = function(slot0, slot1)
	slot0.shops = slot1

	slot0:SortActivityShops()
end

slot0_0.SortActivityShops = function(slot0)
	for slot4, slot5 in pairs(slot0.shops) do
		if slot4 == slot0_0.TYPE_ACTIVITY then
			table.sort(slot5, function (slot0, slot1)
				return slot1:getStartTime() < slot0:getStartTime()
			end)
		end
	end
end

slot0_0.SetShop = function(slot0, slot1, slot2)
	local slot3
	if not slot0.shops then
		return
	end

	slot3 = slot0.shops[slot1]

	if slot3 then
		for slot7, slot8 in ipairs(slot3) do
			if slot8:IsSameKind(slot2) then
				slot0.shops[slot1][slot7] = slot2

				break
			end
		end
	end
end

slot0_0.OnUpdateItems = function(slot0, slot1)
	slot0.items = slot1

	if slot0.page then
		slot0.page:SetItems(slot1)
	end
end

slot0_0.OnUpdateShop = function(slot0, slot1, slot2)
	slot0:SetShop(slot1, slot2)

	if slot0.page == slot0.pages[slot1] then
		slot0.page:ExecuteAction("UpdateShop", slot2)
	end
end

slot0_0.OnUpdateCommodity = function(slot0, slot1, slot2, slot3)
	slot0:SetShop(slot1, slot2)

	if slot0.page == slot0.pages[slot1] then
		slot0.page:ExecuteAction("UpdateCommodity", slot2, slot3)
	end
end

slot0_0.init = function(slot0)
	local slot2, slot3
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_button")
	slot0.frame = slot0._tf:Find("blur_panel")
	slot0.pageContainer = slot0._tf:Find("frame/bg/pages")
	slot0.stamp = slot0._tf:Find("stamp")
	slot0.switchBtn = slot0._tf:Find("blur_panel/adapt/switch_btn")
	slot0.skinBtn = slot0._tf:Find("blur_panel/adapt/skin_btn")

	setActive(slot0.skinBtn, not (LOCK_SKIN_SHOP_ENTER and getProxy(PlayerProxy):getData().level < LOCK_SKIN_SHOP_ENTER_LEVEL))

	slot2 = slot0._tf:Find("frame/bg/pages/scrollrect"):GetComponent("LScrollRect")
	slot3 = slot0._tf:Find("frame/bg/pages/scrollRectSpecial")

	setActive(go(slot2), true)
	setActive(slot3, false)

	slot0.pages = {
		[slot0_0.TYPE_ACTIVITY] = ActivityShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2, slot3),
		[slot0_0.TYPE_SHOP_STREET] = StreetShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_MILITARY_SHOP] = MilitaryShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_GUILD] = GuildShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_SHAM_SHOP] = ShamShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_FRAGMENT] = FragmentShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_META] = MetaShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_MEDAL] = MedalShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_QUOTA] = QuotaShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2),
		[slot0_0.TYPE_MINI_GAME] = MiniGameShopPage.New(slot0.pageContainer, slot0.event, slot0.contextData, slot2)
	}
	slot0.contextData.singleWindow = ShopSingleWindow.New(slot0._tf, slot0.event)
	slot0.contextData.multiWindow = ShopMultiWindow.New(slot0._tf, slot0.event)
	slot0.contextData.singleWindowForESkin = EquipmentSkinInfoUIForShopWindow.New(slot0._tf, slot0.event)
	slot0.contextData.paintingView = ShopPaintingView.New(slot0._tf:Find("paint/paint"), slot0._tf:Find("frame/chat"))

	slot0.contextData.paintingView:setSecretaryPos(slot0._tf:Find("paint/secretaryPos"))

	slot0.contextData.bgView = ShopBgView.New(slot0._tf:Find("bg"))
	slot0.recorder = {
		[slot0_0.CATEGORY_ACTIVITY] = false,
		[slot0_0.CATEGORY_MONTH] = false,
		[slot0_0.CATEGORY_SUPPLY] = false
	}
	slot0.frameTr = slot0._tf:Find("frame")
	slot0.categoryUIList = UIItemList.New(slot0._tf:Find("frame/bg/types"), slot0._tf:Find("frame/bg/types/tpl"))
	slot0.shopUIList = UIItemList.New(slot0._tf:Find("frame/bg/shops"), slot0._tf:Find("frame/bg/shops/tpl"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	setActive(slot0_1.stamp, getProxy(TaskProxy):mingshiTouchFlagEnabled())

	if LOCK_CLICK_MINGSHI then
		setActive(slot0_1.stamp, false)
	end

	onButton(slot0_1, slot0_1.stamp, function ()
		getProxy(TaskProxy):dealMingshiTouchFlag(4)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		local slot0
		slot0 = ChargeScene.TYPE_DIAMOND

		if slot0_1.contextData ~= nil and slot0_1.contextData.chargePage ~= nil then
			slot0 = slot0_1.contextData.chargePage
		end

		slot0_1:emit(NewShopsMediator.GO_MALL, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.skinBtn, function ()
		slot0_1:emit(NewShopsMediator.ON_SKIN_SHOP)
	end, SFX_PANEL)
	slot0_1:InitEntrances()
	slot0_1:BlurView()

	slot0_1.bulinTip = AprilFoolBulinSubView.ShowAprilFoolBulin(slot0_1, slot0_1.pageContainer, Vector2.New(-35, -90))
end

slot0_0.InitEntrances = function(slot0)
	slot0:InitCategory()
	slot0:ActiveDefaultCategory()

	slot0.shopType = nil
	slot0.shopIndex = nil
end

slot0_0.InitCategory = function(slot0_1)
	local slot1_1
	slot0_1.categoryTrs = {}
	slot1_1 = {
		slot0_0.CATEGORY_MONTH,
		slot0_0.CATEGORY_SUPPLY
	}

	if #(slot0_1.shops[slot0_0.TYPE_ACTIVITY] or {}) > 0 then
		table.insert(slot1_1, slot0_0.CATEGORY_ACTIVITY)
	end

	slot0_1.categoryUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			slot0_1:UpdateCategory(slot2, slot3, false)

			slot0_1.categoryTrs[slot3] = slot2
		end
	end)
	slot0_1.categoryUIList:align(#slot1_1)
end

slot3_0 = function(slot0, slot1)
	local slot2, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot2 = slot0_0.CATEGORY2NAME[slot1]
	slot4 = slot0:Find("label")
	slot5 = slot0:Find("selected/selected")
	slot6 = slot0:Find("lock"):GetComponent(typeof(Image))
	slot6.sprite = GetSpriteFromAtlas("ui/ShopsUI_atlas", slot2 .. "_lock")

	slot6:SetNativeSize()

	slot7 = slot4:GetComponent(typeof(Image))
	slot7.sprite = GetSpriteFromAtlas("ui/ShopsUI_atlas", slot2)

	slot7:SetNativeSize()

	slot8 = slot4:Find("en"):GetComponent(typeof(Image))
	slot8.sprite = GetSpriteFromAtlas("ui/ShopsUI_atlas", slot2 .. "_label")

	slot8:SetNativeSize()

	slot9 = slot5:GetComponent(typeof(Image))
	slot9.sprite = GetSpriteFromAtlas("ui/ShopsUI_atlas", slot2 .. "_selected")

	slot9:SetNativeSize()

	slot10 = slot5.parent:Find("en"):GetComponent(typeof(Image))
	slot10.sprite = GetSpriteFromAtlas("ui/ShopsUI_atlas", slot2 .. "_label_selected")

	slot10:SetNativeSize()
end

slot0_0.UpdateCategory = function(slot0_1, slot1_1, slot2_1, slot3_1)
	setActive(slot1_1:Find("lock"), slot3_1)
	setActive(slot1_1:Find("label"), not slot3_1)
	setActive(slot1_1:Find("selected"), false)
	slot3_0(slot1_1, slot2_1)
	onToggle(slot0_1, slot1_1, function (slot0)
		if slot0 then
			slot0_1:InitShops(slot2_1)

			slot0_1.category = slot2_1

			slot0_1:ActiveDefaultShop()
		end

		setActive(slot1_1:Find("label"), not slot3_1 and not slot0)
		setActive(slot1_1:Find("selected"), not slot3_1 and slot0)
	end, SFX_PANEL)
	setToggleEnabled(slot1_1, not slot3_1)
end

slot0_0.InitShops = function(slot0_1, slot1)
	local slot9, slot10, slot3_1
	if slot0_1.category and slot0_1.category == slot1 then
		return
	end

	slot3_1 = {}
	slot0_1.displayShops = {}
	slot0_1.prevBtn = nil

	for slot7, slot8 in pairs(slot1_0[slot1]) do
		slot9 = ipairs
		slot10 = slot0_1.shops[slot8] or {}

		for slot12, slot13 in slot9(slot10) do
			table.insert(slot3_1, {
				type = slot8,
				index = slot12
			})
		end
	end

	slot0_1.shopUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]
			slot4 = slot0_1.pages[slot3.type]:CanOpen(slot3, slot0_1.player)

			setActive(slot2:Find("unsel/lock"), not slot4)

			GetOrAddComponent(slot2:Find("unsel/label"), "CanvasGroup").alpha = slot4 and 1 or 0.4

			slot0_1:UpdateShop(slot2, slot3)

			if not slot0_1.displayShops[slot3.type] then
				slot0_1.displayShops[slot3.type] = {}
			end

			slot0_1.displayShops[slot3.type][slot3.index] = slot2
		end
	end)
	slot0_1.shopUIList:align(#slot3_1)
end

slot4_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.TYPE2NAME[slot1.type]

	setText(slot0:Find("selected/Text"), slot2)
	setText(slot0:Find("unsel/label"), slot2)
end

slot5_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot1_1:Find("unsel")
	slot4_1 = slot1_1:Find("selected")

	onButton(slot0_1, slot1_1, function ()
		if slot0_1.prevBtn == slot1_1 then
			return
		end

		if slot2_1() then
			if slot0_1.prevBtn then
				setActive(slot0_1.prevBtn:Find("unsel"), true)
				setActive(slot0_1.prevBtn:Find("selected"), false)
			end

			setActive(slot3_1, false)
			setActive(slot4_1, true)

			slot0_1.prevBtn = slot1_1
		end
	end, SFX_PANEL)
	setActive(slot3_1, true)
	setActive(slot4_1, false)
end

slot0_0.UpdateShop = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot4_0(slot1, slot2_1)

	slot3 = slot1:Find("selected")
	slot4 = slot1:Find("unsel")

	slot5_0(slot0_1, slot1, function ()
		local slot0, slot1, slot2, slot3
		slot0 = slot0_1.shops[slot2_1.type][slot2_1.index]
		slot1 = slot0_1.pages[slot2_1.type]
		slot2, slot3 = slot1:CanOpen(slot0, slot0_1.player)

		if slot2 then
			if slot0_1.page and not slot0_1.page:GetLoaded() then
				return
			end

			if slot0_1.page then
				slot0_1.page:Hide()
			end

			slot0_1.contextData.bgView:Init(slot1:GetBg(slot0))
			slot1:ExecuteAction("SetUp", slot0, slot0_1.player, slot0_1.items)

			slot0_1.page = slot1
			slot0_1.contextData.activeShop = slot2_1.type
			slot0_1.recorder[slot0_1.category] = slot2_1

			return true
		else
			pg.TipsMgr.GetInstance():ShowTips(slot3)
		end

		return false
	end)
end

slot0_0.ActiveDefaultCategory = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0.contextData.warp
	slot1 = slot1 or slot0.contextData.activeShop or slot0_0.TYPE_ACTIVITY

	if type(slot1) == "string" then
		slot1 = defaultValue(table.indexof(slot2_0, slot1), slot0_0.TYPE_ACTIVITY)
	end

	slot2 = slot0.contextData.index or 1

	if slot1 == slot0_0.TYPE_ACTIVITY and slot0.contextData.actId then
		slot3 = ipairs
		slot4 = slot0.shops[slot1] or {}

		for slot6, slot7 in slot3(slot4) do
			if slot7.activityId == slot0.contextData.actId then
				slot2 = slot6

				break
			end
		end
	elseif slot1 == slot0_0.TYPE_ACTIVITY and (not slot0.shops[slot0_0.TYPE_ACTIVITY] or #(slot0.shops[slot0_0.TYPE_ACTIVITY] or {}) <= 0) then
		slot1 = slot0_0.TYPE_SHOP_STREET
		slot2 = 1
	elseif slot1 == slot0_0.TYPE_ACTIVITY and slot0.shops[slot0_0.TYPE_ACTIVITY] and #(slot0.shops[slot0_0.TYPE_ACTIVITY] or {}) > 0 and not slot0.contextData.actId then
		slot4 = slot0.shops[slot1][1].activityId
		slot5 = ipairs
		slot6 = slot0.shops[slot1] or {}

		for slot8, slot9 in slot5(slot6) do
			if slot4 < slot9.activityId then
				slot3 = slot8
			end
		end
	end

	slot3 = nil

	for slot7, slot8 in pairs(slot1_0) do
		if table.contains(slot8, slot1) then
			slot3 = slot7

			break
		end
	end

	assert(slot3 and slot0.categoryTrs[slot3])

	slot0.shopType = slot1
	slot0.shopIndex = slot2

	triggerToggle(slot0.categoryTrs[slot3], true)
end

slot0_0.ActiveDefaultShop = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1, slot2 = nil

	if slot0_1.recorder[slot0_1.category] then
		slot3 = slot0_1.recorder[slot0_1.category]
		slot2 = slot3.index
		slot1 = slot3.type
	else
		slot2 = slot0_1.shopIndex or 1
		slot1 = slot0_1.shopType
	end

	slot3 = function()
		local slot0
		slot0 = nil

		for slot4, slot5 in pairs(slot0_1.displayShops) do
			for slot9, slot10 in pairs(slot5) do
				if slot0_1.pages[slot4]:CanOpen(nil, slot0_1.player) then
					slot0 = slot0 or slot10
				end
			end
		end

		if slot0 then
			triggerButton(slot0)
		end
	end

	if not slot1 then
		slot3()

		return
	end

	slot4, slot5 = slot0_1.pages[slot1]:CanOpen(nil, slot0_1.player)

	if slot4 and slot0_1.displayShops[slot1] and slot0_1.displayShops[slot1][slot2] then
		triggerButton(slot0_1.displayShops[slot1][slot2])
	else
		if not slot4 then
			pg.TipsMgr.GetInstance():ShowTips(slot5)
		end

		slot3()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.singleWindow:GetLoaded() and slot0.contextData.singleWindow:isShowing() then
		slot0.contextData.singleWindow:Close()

		return
	end

	if slot0.contextData.multiWindow:GetLoaded() and slot0.contextData.multiWindow:isShowing() then
		slot0.contextData.multiWindow:Close()

		return
	end

	if slot0.contextData.singleWindowForESkin:GetLoaded() and slot0.contextData.singleWindowForESkin:isShowing() then
		slot0.contextData.singleWindowForESkin:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.BlurView = function(slot0)
	local slot2
	slot1 = slot0.frameTr:Find("bg/blur")
	slot2 = pg.UIMgr.GetInstance()

	slot2:OverlayPanel(slot0.frameTr, {
		pbList = {
			slot0.frameTr:Find("bg"),
			slot1
		}
	})
	slot1:SetAsFirstSibling()
end

slot0_0.UnBlurView = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.frameTr, slot0._tf)
end

slot0_0.willExit = function(slot0)
	if slot0.bulinTip then
		slot0.bulinTip:Destroy()

		slot0.bulinTip = nil
	end

	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()
	end

	slot0:UnBlurView()
	slot0.contextData.singleWindow:Destroy()
	slot0.contextData.multiWindow:Destroy()
	slot0.contextData.singleWindowForESkin:Destroy()
	slot0.contextData.paintingView:Dispose()
	slot0.contextData.bgView:Dispose()

	slot0.contextData.singleWindow = nil
	slot0.contextData.multiWindow = nil
	slot0.contextData.singleWindowForESkin = nil
	slot0.contextData.paintingView = nil
	slot0.contextData.bgView = nil
	slot0.pages = nil
	slot0.bulinTip = nil
end

return slot0_0
