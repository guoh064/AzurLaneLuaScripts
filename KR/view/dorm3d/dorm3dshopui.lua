local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("Dorm3dShopUI", import("view.base.BaseUI"))
slot1_0 = pg.dorm3d_set
slot2_0 = pg.dorm3d_shop_template
slot3_0 = setmetatable({}, {
	__index = function (slot0, slot1)
		slot0[slot1] = ShopConst.GetShopConfig(slot1)

		return slot0[slot1]
	end
})
slot4_0 = pg.dorm3d_rooms
slot5_0 = pg.dorm3d_gift
slot6_0 = pg.dorm3d_furniture_template

slot0_0.getUIName = function(slot0)
	return "Dorm3dShopUI"
end

slot0_0.getResource = function(slot0)
	local slot3, slot4, slot5, slot9, slot10, slot11, slot12, slot13, slot1_1, slot2_1
	slot1_1 = {
		"weaponframes",
		"ui/shoptip_atlas"
	}

	slot2_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot3 = function(slot0, slot1)
		if slot1 then
			slot2_1(Drop.New({
				count = 0,
				type = slot0,
				id = slot1
			}):getIcon())
		end
	end

	slot4 = ipairs
	slot5 = slot4_0.all or {}

	for slot7, slot8 in slot4(slot5) do
		slot9 = slot4_0[slot8]

		if slot9 and slot9.type == 2 and noEmptyStr(slot9.assets_prefix) then
			slot2_1("dorm3dselect/room_icon_" .. string.lower(slot9.assets_prefix))
		end
	end

	slot4 = ipairs
	slot5 = slot2_0.all or {}

	for slot7, slot8 in slot4(slot5) do
		slot9 = slot2_0[slot8]

		if slot9 then
			slot10 = slot9.banners
			slot10 = slot10 and slot9.banners[1]

			if noEmptyStr(slot10) then
				slot2_1("dorm3dbanner/" .. slot10 .. "_shopCard1")
				slot2_1("dorm3dbanner/" .. slot10 .. "_shopCard2")
			end

			if slot9.type == 1 then
				slot3(DROP_TYPE_DORM3D_FURNITURE, slot9.item_id)

				slot11 = slot6_0[slot9.item_id]

				if slot11 and #(slot11.unlock_tips or {}) > 0 then
					slot2_1("ui/shoptip_atlas")
				end
			elseif slot9.type == 2 then
				slot3(DROP_TYPE_DORM3D_GIFT, slot9.item_id)

				slot11 = slot5_0[slot9.item_id]

				if slot11 and #(slot11.unlock_tips or {}) > 0 then
					slot2_1("ui/shoptip_atlas")
				end
			elseif slot9.type == 3 then
				slot11 = slot4_0[slot9.item_id]
				slot12 = ipairs
				slot13 = slot11 and slot11.invite_icon or {}

				for slot15, slot16 in slot12(slot13) do
					slot2_1(slot16[2])
				end
			end
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0)
	slot0.closeBtn = slot0.rtAdapt:Find("closeBtn")
	slot0.res = slot0.rtAdapt:Find("resourceBg/res")
	slot0.recommendationTg = slot0.rtAdapt:Find("left/recommendation")
	slot0.charaList = UIItemList.New(slot0.rtAdapt:Find("left/charaScroll/mask/list"), slot0.rtAdapt:Find("left/charaScroll/mask/list/tpl"))
	slot0.recommendationPage = slot0.rtAdapt:Find("pages/recommendationPage")
	slot0.charaPage = slot0.rtAdapt:Find("pages/charaPage")
	slot0.mask = slot0._tf:Find("mask")

	setText(slot0.rtAdapt:Find("title/Text"), i18n("dorm3d_shop_title"))
	setText(slot0.recommendationPage:Find("bannerCard/mask/content/item/soldOut"), i18n("dorm3d_shop_sold_out"))
	setText(slot0.recommendationPage:Find("giftCard/soldOut"), i18n("dorm3d_shop_sold_out"))
	setText(slot0.recommendationPage:Find("card1/soldOut"), i18n("dorm3d_shop_sold_out"))
	setText(slot0.recommendationPage:Find("card2/soldOut"), i18n("dorm3d_shop_sold_out"))
	setText(slot0.recommendationPage:Find("card3/soldOut"), i18n("dorm3d_shop_sold_out"))
	setText(slot0.charaPage:Find("scroll/Viewport/Content/card/soldOut"), i18n("dorm3d_shop_sold_out"))
	setText(slot0.charaPage:Find("switch/all/Text"), i18n("dorm3d_shop_all"))
	setText(slot0.charaPage:Find("switch/gift/Text"), i18n("dorm3d_shop_gift1"))
	setText(slot0.charaPage:Find("switch/furniture/Text"), i18n("dorm3d_shop_furniture"))
	setText(slot0.charaPage:Find("switch/others/Text"), i18n("dorm3d_shop_others"))
	setText(slot0.charaPage:Find("switch/all/selected/Text"), i18n("dorm3d_shop_all"))
	setText(slot0.charaPage:Find("switch/gift/selected/Text"), i18n("dorm3d_shop_gift1"))
	setText(slot0.charaPage:Find("switch/furniture/selected/Text"), i18n("dorm3d_shop_furniture"))
	setText(slot0.charaPage:Find("switch/others/selected/Text"), i18n("dorm3d_shop_others"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	slot0_1:ShowResUI()
	slot0_1:SetPageBtns()
	triggerToggle(slot0_1.recommendationTg, true)
end

slot0_0.InitData = function(slot0_1)
	slot0_1.bannerCount = slot1_0.drom3d_shop_product_panel_num.key_value_int
	slot0_1.allCommodityCfgs = {}

	for slot4, slot5 in ipairs(slot2_0.all) do
		table.insert(slot0_1.allCommodityCfgs, slot2_0[slot5])
	end

	table.sort(slot0_1.allCommodityCfgs, function (slot0, slot1)
		if tonumber(slot0.order) ~= tonumber(slot1.order) then
			return tonumber(slot0.order) < tonumber(slot1.order)
		end

		return slot1.id < slot0.id
	end)

	slot0_1.roomCfgs = {}

	_.each(slot4_0.all, function (slot0)
		if slot4_0[slot0].type == 2 then
			table.insert(slot0_1.roomCfgs, slot4_0[slot0])
		end
	end)
	table.sort(slot0_1.roomCfgs, function (slot0, slot1)
		return slot0.id < slot1.id
	end)

	slot0_1.selectedId = 0
end

slot0_0.SetPageBtns = function(slot0_1)
	local slot1
	SetParent(slot0_1.recommendationTg, slot0_1.rtAdapt:Find("left"), false)
	slot0_1.charaList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.roomCfgs[slot1 + 1]

			GetImageSpriteFromAtlasAsync(string.format("dorm3dselect/room_icon_%s", string.lower(slot3_2.assets_prefix)), "", slot2:Find("mask/icon"), false)
			setActive(slot2:Find("tip"), slot0_0.ShouldShowSumTip(slot0_1:GetCommoditiesCfgByChara(slot3_2.character[1])))
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.selectedId = slot3_2.id

					slot0_1:SetPageBtns()
					slot0_1:RefreshPage()
				end
			end)
		end
	end)
	slot0_1.charaList:align(#slot0_1.roomCfgs)

	slot0_1.showingCommoditiesIndex = {}
	slot1 = {}

	table.insertto(slot1, slot0_1:GetCommoditiesCfgByPanel(1, slot0_1.bannerCount))
	table.insertto(slot1, slot0_1:GetCommoditiesCfgByPanel(2, 1))
	table.insertto(slot1, slot0_1:GetCommoditiesCfgByPanel(3, 1))
	table.insertto(slot1, slot0_1:GetCommoditiesCfgByPanel(4, 1))
	table.insertto(slot1, slot0_1:GetCommoditiesCfgByPanel(5, 1))
	setActive(slot0_1.recommendationTg:Find("icon/tip"), slot0_0.ShouldShowSumTip(slot1))
	onToggle(slot0_1, slot0_1.recommendationTg, function (slot0)
		if slot0 then
			slot0_1.selectedId = 0

			slot0_1:SetPageBtns()
			slot0_1:RefreshPage()
		end
	end)
	SetParent(slot0_1.recommendationTg, slot0_1.rtAdapt:Find("left/charaScroll/mask/list"), false)
	slot0_1.recommendationTg:SetSiblingIndex(0)
end

slot0_0.GetCommoditiesCfgByPanel = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = {}
	slot4 = 0

	for slot8, slot9 in ipairs(slot0.allCommodityCfgs) do
		if not table.contains(slot0.showingCommoditiesIndex, slot8) and table.contains(slot9.panel, slot1) then
			if not (slot0:IsCommodityOutOfDate(slot9) or slot0:IsCommoditySoldOut(slot9)) then
				slot4 = slot4 + 1

				table.insert(slot3, slot9)
				table.insert(slot0.showingCommoditiesIndex, slot8)
			end

			if slot4 == slot2 then
				break
			end
		end
	end

	if slot4 < slot2 then
		for slot8, slot9 in ipairs(slot0.allCommodityCfgs) do
			if not table.contains(slot0.showingCommoditiesIndex, slot8) and table.contains(slot9.panel, slot1) then
				if not slot0:IsCommodityOutOfDate(slot9) then
					slot4 = slot4 + 1

					table.insert(slot3, slot9)
					table.insert(slot0.showingCommoditiesIndex, slot8)
				end

				if slot4 == slot2 then
					break
				end
			end
		end
	end

	return slot3
end

slot0_0.GetCommoditiesCfgByChara = function(slot0, slot1)
	local slot2, slot3, slot9, slot11
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot0.allCommodityCfgs) do
		slot9 = {}

		if slot8.realroom_id ~= 0 then
			table.insertto(slot9, slot4_0[slot8.realroom_id].character)
			table.insertto(slot9, slot4_0[slot8.realroom_id].character_pay)
		end

		if (slot8.room_id == slot1 or slot8.room_id == 0) and (slot8.realroom_id == 0 or slot8.realroom_id ~= 0 and table.contains(slot9, slot1)) then
			slot11 = slot0:IsCommoditySoldOut(slot8)

			if not slot0:IsCommodityOutOfDate(slot8) then
				if not slot11 then
					table.insert(slot2, slot8)
				else
					table.insert(slot3, slot8)
				end
			end
		end
	end

	if #slot3 > 0 then
		table.insertto(slot2, slot3)
	end

	return slot2
end

slot0_0.IsCommodityOutOfDate = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot1.shop_id) do
		if not pg.TimeMgr.GetInstance():inTime(slot3_0[slot7].time) then
			return true
		end
	end

	return false
end

slot0_0.IsCommoditySoldOut = function(slot0, slot1)
	local slot2, slot3
	if slot1.type == 1 then
		if getProxy(ApartmentProxy):GetFurnitureShopCount(slot1.item_id) > 0 then
			return true
		end
	elseif slot1.type == 2 then
		return not Dorm3dGift.New({
			configId = slot1.item_id
		}):CheckBuyLimit()
	elseif slot1.type == 3 then
		slot2 = getProxy(ApartmentProxy)
		slot3 = slot2
		slot2 = slot2.getRoom(slot3, slot1.item_id)

		return slot2 and slot2.unlockCharacter[slot1.room_id]
	end

	return false
end

slot0_0.ShowResUI = function(slot0)
	local slot1
	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot2 = slot0.res
	slot2 = slot2:Find("gold/max")
	slot0.goldMax = slot2:GetComponent(typeof(Text))
	slot2 = slot0.res
	slot2 = slot2:Find("gold/Text")
	slot0.goldValue = slot2:GetComponent(typeof(Text))
	slot2 = slot0.res
	slot2 = slot2:Find("oil/max")
	slot0.oilMax = slot2:GetComponent(typeof(Text))
	slot2 = slot0.res
	slot2 = slot2:Find("oil/Text")
	slot0.oilValue = slot2:GetComponent(typeof(Text))
	slot2 = slot0.res
	slot2 = slot2:Find("gem/Text")
	slot0.gemValue = slot2:GetComponent(typeof(Text))

	PlayerResUI.StaticFlush(slot1, slot0.goldMax, slot0.goldValue, slot0.oilMax, slot0.oilValue, slot0.gemValue)

	slot4 = slot0.res

	onButton(slot0, slot4:Find("gold"), function ()
		pg.playerResUI:ClickGold()
	end, SFX_PANEL)

	slot4 = slot0.res

	onButton(slot0, slot4:Find("oil"), function ()
		pg.playerResUI:ClickOil()
	end, SFX_PANEL)

	slot4 = slot0.res

	onButton(slot0, slot4:Find("gem"), function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

slot0_0.RefreshPage = function(slot0)
	slot0.showingCommoditiesIndex = {}

	setActive(slot0.recommendationPage, slot0.selectedId == 0)
	setActive(slot0.charaPage, slot0.selectedId ~= 0)

	if slot0.selectedId == 0 then
		slot0:SetBannnerCard()
		slot0:SetGiftCard()
		slot0:SetNormalCard()
	else
		slot0:SetCharaCard()
	end
end

slot0_0.SetBannnerCard = function(slot0_1)
	local slot1, slot2, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot26, slot27
	slot1 = slot0_1.recommendationPage:Find("bannerCard")
	slot2 = slot0_1:GetCommoditiesCfgByPanel(1, slot0_1.bannerCount)

	if not slot0_1.scrollSnap then
		local slot7_1
		slot7_1 = "dots"
		slot0_1.scrollSnap = BannerScrollRectDorm3dShop.New(slot1:Find("mask/content"), slot1:Find(slot7_1))
	end

	for slot6, slot7_1 in ipairs(slot2) do
		local slot8_1
		slot8_1 = slot0_1.scrollSnap:GetItemChild(slot6)
		slot8_1 = slot8_1 or slot0_1.scrollSnap:AddChild()
		slot9 = slot0_1:IsCommoditySoldOut(slot7_1)
		slot10 = false
		slot11 = false
		slot12 = {}
		slot13 = 0
		slot14 = ""
		slot15 = ""
		slot16 = slot3_0[slot7_1.shop_id[1]].group_type == 2 and i18n("dorm3d_shop_limit1")
		slot16 = slot16 or i18n("dorm3d_shop_limit")

		if slot7_1.type == 1 then
			slot17 = slot6_0[slot7_1.item_id]
			slot11 = slot17.is_special == 1
			slot10 = not slot11 and slot17.is_exclusive == 1
			slot14 = Drop.New({
				count = 0,
				type = DROP_TYPE_DORM3D_FURNITURE,
				id = slot17.id
			}):getIcon()
			slot15 = slot16 .. " " .. getProxy(ApartmentProxy):GetFurnitureShopCount(slot7_1.item_id) .. "/1"
			slot12 = slot17.unlock_tips or {}
			slot13 = slot7_1.shop_id[1]
		elseif slot7_1.type == 2 then
			slot17 = slot5_0[slot7_1.item_id]
			slot10 = slot7_1.room_id ~= 0
			slot18 = Dorm3dGift.New({
				configId = slot7_1.item_id
			})
			slot14 = Drop.New({
				type = DROP_TYPE_DORM3D_GIFT,
				id = slot7_1.item_id,
				count = getProxy(ApartmentProxy):getGiftCount(slot7_1.item_id)
			}):getIcon()
			slot20 = 0

			for slot24 = 1, #slot7_1.shop_id do
				slot26 = slot3_0[slot7_1.shop_id[slot24]]
				slot27 = slot26.limit_args[1]

				if not slot27 and slot26.group_type == 0 then
					slot20 = 0
				elseif slot27 and (slot27[1] == "dailycount" or slot27[1] == "count") then
					slot20 = slot27[3]
				elseif slot26.group_type == 2 then
					slot20 = slot26.group_limit
				end
			end

			slot15 = slot16 .. " " .. getProxy(ApartmentProxy):GetGiftShopCount(slot7_1.item_id) .. "/" .. slot20

			setText(slot8_1:Find("favor/number"), "+" .. pg.dorm3d_favor_trigger[slot5_0[slot7_1.item_id].favor_trigger_id].num)

			slot8_1:Find("favor"):GetComponent(typeof(CanvasGroup)).alpha = slot9 and 0.5 or 1
			slot12 = slot17.unlock_tips or {}
			slot13 = slot18:GetShopID()
		elseif slot7_1.type == 3 then
			slot10 = true

			for slot21, slot22 in ipairs(slot4_0[slot7_1.item_id].invite_icon) do
				if slot22[1] == slot7_1.room_id then
					slot14 = slot22[2]
				end
			end

			slot15 = slot16 .. " " .. (slot9 and 1 or 0) .. "/1"
			slot13 = slot7_1.shop_id[1]
		end

		setActive(slot8_1:Find("bg/normal"), not slot10 and not slot11)
		setActive(slot8_1:Find("bg/zhuanshu"), slot10)
		setActive(slot8_1:Find("bg/tedian"), slot11)
		setActive(slot8_1:Find("normal"), not slot10 and not slot11)
		setActive(slot8_1:Find("zhuanshu"), slot10)
		setActive(slot8_1:Find("tedian"), slot11)
		setActive(slot8_1:Find("favor"), slot7_1.type == 2)
		LoadImageSpriteAsync("dorm3dbanner/" .. slot7_1.banners[1] .. "_shopCard1", "", slot8_1:Find("bannerMask/banner"), true)
		setText(slot8_1:Find("name"), slot7_1.name)

		slot17 = slot3_0[slot7_1.shop_id[1]].time

		setActive(slot8_1:Find("timeLimit"), slot17 ~= "always")

		if slot17 ~= "always" then
			setText(slot8_1:Find("timeLimit/Text"), slot0_1:GetTimeRemain(pg.TimeMgr.GetInstance():parseTimeFromConfig(slot17[2])))
		end

		slot0_1:SetBubbles(UIItemList.New(slot8_1:Find("bubbles/content"), slot8_1:Find("bubbles/content/tpl")), slot12)
		setActive(slot8_1:Find("consume"), not slot9)
		setActive(slot8_1:Find("soldOut"), slot9)

		slot19 = CommonCommodity.New({
			id = slot13
		}, Goods.TYPE_SHOPSTREET)
		slot20, slot21, slot22 = slot19:GetPrice()
		slot23 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot19:GetResType(),
			count = slot20
		})

		setText(slot8_1:Find("consume/Text"), "<icon name=" .. slot19:GetResIcon() .. " w=0.81 h=0.81/>" .. slot20)
		GetImageSpriteFromAtlasAsync(slot14, "", slot8_1:Find("normal/Dorm3dIconTpl/icon"))
		GetImageSpriteFromAtlasAsync(slot14, "", slot8_1:Find("zhuanshu/Dorm3dIconTpl/icon"))
		GetImageSpriteFromAtlasAsync(slot14, "", slot8_1:Find("tedian/Dorm3dIconTpl/icon"))
		setText(slot8_1:Find("normal/countLimit"), slot15)
		setText(slot8_1:Find("zhuanshu/countLimit"), slot15)
		setText(slot8_1:Find("tedian/countLimit"), slot15)

		slot8_1:Find("normal/Dorm3dIconTpl"):GetComponent(typeof(CanvasGroup)).alpha = slot9 and 0.5 or 1
		slot8_1:Find("zhuanshu/Dorm3dIconTpl"):GetComponent(typeof(CanvasGroup)).alpha = slot9 and 0.5 or 1
		slot8_1:Find("tedian/Dorm3dIconTpl"):GetComponent(typeof(CanvasGroup)).alpha = slot9 and 0.5 or 1

		if not slot9 then
			onButton(slot0_1, slot8_1, function ()
				slot0_1:ClickCommodity(slot7_1, slot8_1:Find("tip"))
			end, SFX_PANEL)
		else
			onButton(slot0_1, slot8_1, function ()
				slot0_0.UpdateCommodtyTip(slot7_1)
				setActive(slot8_1:Find("tip"), false)
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_sell_out"))
			end, SFX_PANEL)
		end

		slot24 = slot0_0.ShouldShowCommodtyTip(slot7_1)

		setActive(slot8_1:Find("new"), slot24)
		setActive(slot8_1:Find("tip"), slot24)
	end

	slot0_1.scrollSnap:SetUp()
end

slot0_0.SetGiftCard = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot18, slot19, slot1_1, slot2_1
	slot1_1 = slot0_1.recommendationPage:Find("giftCard")
	slot2_1 = slot0_1:GetCommoditiesCfgByPanel(2, 1)[1]
	slot3 = 0
	slot4 = slot0_1:IsCommoditySoldOut(slot2_1)
	slot5 = ""
	slot6 = false
	slot7 = false
	slot8 = slot3_0[slot2_1.shop_id[1]].group_type == 2 and i18n("dorm3d_shop_limit1")
	slot8 = slot8 or i18n("dorm3d_shop_limit")

	if slot2_1.type == 1 then
		slot9 = slot6_0[slot2_1.item_id]
		slot7 = slot9.is_special == 1
		slot6 = not slot7 and slot9.is_exclusive == 1

		updateCustomDrop(slot1_1:Find("Dorm3dIconTpl"), Drop.New({
			count = 0,
			type = DROP_TYPE_DORM3D_FURNITURE,
			id = slot9.id
		}))

		slot3 = slot2_1.shop_id[1]
		slot5 = slot8 .. " " .. getProxy(ApartmentProxy):GetFurnitureShopCount(slot2_1.item_id) .. "/1"
	elseif slot2_1.type == 2 then
		slot9 = slot5_0[slot2_1.item_id]
		slot6 = slot2_1.room_id ~= 0
		slot10 = Dorm3dGift.New({
			configId = slot2_1.item_id
		})
		slot11 = Drop.New({
			type = DROP_TYPE_DORM3D_GIFT,
			id = slot2_1.item_id,
			count = getProxy(ApartmentProxy):getGiftCount(slot2_1.item_id)
		})

		setText(slot1_1:Find("favor/number"), "+" .. pg.dorm3d_favor_trigger[slot5_0[slot2_1.item_id].favor_trigger_id].num)
		updateCustomDrop(slot1_1:Find("Dorm3dIconTpl"), slot11)

		slot3 = slot10:GetShopID()
		slot12 = 0

		for slot16 = 1, #slot2_1.shop_id do
			slot18 = slot3_0[slot2_1.shop_id[slot16]]
			slot19 = slot18.limit_args[1]

			if not slot19 and slot18.group_type == 0 then
				slot12 = 0
			elseif slot19 and (slot19[1] == "dailycount" or slot19[1] == "count") then
				slot12 = slot19[3]
			elseif slot18.group_type == 2 then
				slot12 = slot18.group_limit
			end
		end

		slot5 = slot8 .. " " .. getProxy(ApartmentProxy):GetGiftShopCount(slot2_1.item_id) .. "/" .. slot12
	elseif slot2_1.type == 3 then
		slot6 = true
		slot10 = ""

		for slot14, slot15 in ipairs(slot4_0[slot2_1.item_id].invite_icon) do
			if slot15[1] == slot2_1.room_id then
				slot10 = slot15[2]
			end
		end

		GetImageSpriteFromAtlasAsync(slot10, "", slot1_1:Find("Dorm3dIconTpl/icon"))
		GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(slot2_1.rarity), slot1_1:Find("Dorm3dIconTpl"))

		slot5 = slot8 .. " " .. (slot4 and 1 or 0) .. "/1"
		slot3 = slot2_1.shop_id[1]
	end

	slot1_1:Find("Dorm3dIconTpl"):GetComponent(typeof(CanvasGroup)).alpha = slot4 and 0.5 or 1
	slot1_1:Find("favor"):GetComponent(typeof(CanvasGroup)).alpha = slot4 and 0.5 or 1

	setActive(slot1_1:Find("bg/normal"), not slot6 and not slot7)
	setActive(slot1_1:Find("bg/zhuanshu"), slot6)
	setActive(slot1_1:Find("bg/tedian"), slot7)
	setActive(slot1_1:Find("normal"), not slot6 and not slot7)
	setActive(slot1_1:Find("zhuanshu"), slot6)
	setActive(slot1_1:Find("tedian"), slot7)
	setText(slot1_1:Find("normal/countLimit"), slot5)
	setText(slot1_1:Find("zhuanshu/countLimit"), slot5)
	setText(slot1_1:Find("tedian/countLimit"), slot5)
	LoadImageSpriteAsync("dorm3dbanner/" .. slot2_1.banners[1] .. "_shopCard2", "", slot1_1:Find("mask/item"), true)
	setScrollText(slot1_1:Find("name/text"), slot2_1.name)
	setActive(slot1_1:Find("favor"), slot2_1.type == 2)
	setActive(slot1_1:Find("consume"), not slot4)
	setActive(slot1_1:Find("soldOut"), slot4)

	slot9 = slot3_0[slot2_1.shop_id[1]].time

	setActive(slot1_1:Find("timeLimit"), slot9 ~= "always")

	if slot9 ~= "always" then
		setText(slot1_1:Find("timeLimit/Text"), slot0_1:GetTimeRemain(pg.TimeMgr.GetInstance():parseTimeFromConfig(slot9[2])))
	end

	slot10 = CommonCommodity.New({
		id = slot3
	}, Goods.TYPE_SHOPSTREET)
	slot11, slot12, slot13 = slot10:GetPrice()
	slot14 = Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot10:GetResType(),
		count = slot11
	})

	setText(slot1_1:Find("consume/Text"), "<icon name=" .. slot10:GetResIcon() .. " w=0.81 h=0.81/>" .. slot11)

	if not slot4 then
		onButton(slot0_1, slot1_1, function ()
			slot0_1:ClickCommodity(slot2_1, slot1_1:Find("tip"))
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot1_1, function ()
			slot0_0.UpdateCommodtyTip(slot2_1)
			setActive(slot1_1:Find("tip"), false)
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_sell_out"))
		end, SFX_PANEL)
	end

	slot15 = slot0_0.ShouldShowCommodtyTip(slot2_1)

	setActive(slot1_1:Find("new"), slot15)
	setActive(slot1_1:Find("tip"), slot15)
end

slot0_0.SetNormalCard = function(slot0_1)
	local slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot23, slot24
	for slot4 = 1, 3 do
		local slot5_1, slot6_1
		slot5_1 = slot0_1.recommendationPage:Find("card" .. slot4)
		slot6_1 = slot0_1:GetCommoditiesCfgByPanel(slot4 + 2, 1)[1]
		slot7 = false
		slot8 = false
		slot9 = slot0_1:IsCommoditySoldOut(slot6_1)
		slot10 = {}
		slot11 = 0
		slot12 = ""
		slot13 = slot3_0[slot6_1.shop_id[1]].group_type == 2 and i18n("dorm3d_shop_limit1")
		slot13 = slot13 or i18n("dorm3d_shop_limit")

		if slot6_1.type == 1 then
			slot14 = slot6_0[slot6_1.item_id]
			slot7 = slot14.is_special == 1
			slot8 = not slot7 and slot14.is_exclusive == 1
			slot12 = Drop.New({
				count = 0,
				type = DROP_TYPE_DORM3D_FURNITURE,
				id = slot14.id
			}):getIcon()

			setText(slot5_1:Find("countLimit/Text"), slot13 .. " " .. getProxy(ApartmentProxy):GetFurnitureShopCount(slot6_1.item_id) .. "/1")

			slot10 = slot14.unlock_tips or {}
			slot11 = slot6_1.shop_id[1]
		elseif slot6_1.type == 2 then
			slot14 = slot5_0[slot6_1.item_id]
			slot8 = slot6_1.room_id ~= 0
			slot15 = Dorm3dGift.New({
				configId = slot6_1.item_id
			})
			slot12 = Drop.New({
				type = DROP_TYPE_DORM3D_GIFT,
				id = slot6_1.item_id,
				count = getProxy(ApartmentProxy):getGiftCount(slot6_1.item_id)
			}):getIcon()
			slot17 = 0

			for slot21 = 1, #slot6_1.shop_id do
				slot23 = slot3_0[slot6_1.shop_id[slot21]]
				slot24 = slot23.limit_args[1]

				if not slot24 and slot23.group_type == 0 then
					slot17 = 0
				elseif slot24 and (slot24[1] == "dailycount" or slot24[1] == "count") then
					slot17 = slot24[3]
				elseif slot23.group_type == 2 then
					slot17 = slot23.group_limit
				end
			end

			setText(slot5_1:Find("countLimit/Text"), slot13 .. " " .. getProxy(ApartmentProxy):GetGiftShopCount(slot6_1.item_id) .. "/" .. slot17)

			slot18 = pg.dorm3d_favor_trigger[slot5_0[slot6_1.item_id].favor_trigger_id].num

			setText(slot5_1:Find("normal/favor/number"), "+" .. slot18)
			setText(slot5_1:Find("zhuanshu/favor/number"), "+" .. slot18)
			setText(slot5_1:Find("tedian/favor/number"), "+" .. slot18)

			slot10 = slot14.unlock_tips or {}
			slot11 = slot15:GetShopID()
		elseif slot6_1.type == 3 then
			slot8 = true

			for slot18, slot19 in ipairs(slot4_0[slot6_1.item_id].invite_icon) do
				if slot19[1] == slot6_1.room_id then
					slot12 = slot19[2]
				end
			end

			setText(slot5_1:Find("countLimit/Text"), slot13 .. " " .. (slot9 and 1 or 0) .. "/1")

			slot11 = slot6_1.shop_id[1]
		end

		setActive(slot5_1:Find("bg/normal"), not slot8 and not slot7)
		setActive(slot5_1:Find("bg/zhuanshu"), slot8)
		setActive(slot5_1:Find("bg/tedian"), slot7)
		setActive(slot5_1:Find("normal"), not slot8 and not slot7)
		setActive(slot5_1:Find("zhuanshu"), slot8)
		setActive(slot5_1:Find("tedian"), slot7)
		setActive(slot5_1:Find("normal/favor"), slot6_1.type == 2)
		setActive(slot5_1:Find("zhuanshu/favor"), slot6_1.type == 2)
		setActive(slot5_1:Find("tedian/favor"), slot6_1.type == 2)
		setText(slot5_1:Find("name"), slot6_1.name)
		slot0_1:SetBubbles(UIItemList.New(slot5_1:Find("bubbles/content"), slot5_1:Find("bubbles/content/tpl")), slot10)
		setActive(slot5_1:Find("consume"), not slot9)
		setActive(slot5_1:Find("soldOut"), slot9)

		slot15 = CommonCommodity.New({
			id = slot11
		}, Goods.TYPE_SHOPSTREET)
		slot16, slot17, slot18 = slot15:GetPrice()
		slot19 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot15:GetResType(),
			count = slot16
		})

		setText(slot5_1:Find("consume/Text"), "<icon name=" .. slot15:GetResIcon() .. " w=0.81 h=0.81/>" .. slot16)
		GetImageSpriteFromAtlasAsync(slot12, "", slot5_1:Find("normal/mask/Dorm3dIconTpl/icon"))
		GetImageSpriteFromAtlasAsync(slot12, "", slot5_1:Find("zhuanshu/mask/Dorm3dIconTpl/icon"))
		GetImageSpriteFromAtlasAsync(slot12, "", slot5_1:Find("tedian/mask/Dorm3dIconTpl/icon"))

		if not slot9 then
			onButton(slot0_1, slot5_1, function ()
				slot0_1:ClickCommodity(slot6_1, slot5_1:Find("tip"))
			end, SFX_PANEL)
		else
			onButton(slot0_1, slot5_1, function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_sell_out"))
				slot0_0.UpdateCommodtyTip(slot6_1)
				setActive(slot5_1:Find("tip"), false)
			end, SFX_PANEL)
		end

		slot20 = slot0_0.ShouldShowCommodtyTip(slot6_1)

		setActive(slot5_1:Find("new"), slot20)
		setActive(slot5_1:Find("tip"), slot20)
	end
end

slot0_0.SetCharaCard = function(slot0_1)
	local slot2, slot8, slot1_1, slot3_1
	slot1_1 = slot0_1:GetCommoditiesCfgByChara(slot4_0[slot0_1.selectedId].character[1])
	slot2 = UIItemList.New(slot0_1.charaPage:Find("scroll/Viewport/Content"), slot0_1.charaPage:Find("scroll/Viewport/Content/card"))
	slot3_1 = {}

	slot2:make(function (slot0, slot1, slot2_2)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot20, slot21
		if slot0 == UIItemList.EventInit then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			table.insert(slot3_1, {
				slot3_2.type,
				slot2_2
			})

			slot4 = slot0_1:IsCommoditySoldOut(slot3_2)
			slot5 = false
			slot6 = false
			slot7 = ""
			slot8 = {}
			slot9 = 0
			slot10 = slot3_0[slot3_2.shop_id[1]].group_type == 2 and i18n("dorm3d_shop_limit1")
			slot10 = slot10 or i18n("dorm3d_shop_limit")

			if slot3_2.type == 1 then
				slot11 = slot6_0[slot3_2.item_id]
				slot6 = slot11.is_special == 1
				slot5 = not slot6 and slot11.is_exclusive == 1
				slot7 = Drop.New({
					count = 0,
					type = DROP_TYPE_DORM3D_FURNITURE,
					id = slot11.id
				}):getIcon()

				setText(slot2_2:Find("descScroll/Viewport/Content/desc"), slot11.desc)
				setText(slot2_2:Find("countLimit"), slot10 .. " " .. getProxy(ApartmentProxy):GetFurnitureShopCount(slot3_2.item_id) .. "/1")

				slot8 = slot11.unlock_tips or {}
				slot9 = slot3_2.shop_id[1]
			elseif slot3_2.type == 2 then
				slot11 = slot5_0[slot3_2.item_id]
				slot5 = slot3_2.room_id ~= 0
				slot12 = Dorm3dGift.New({
					configId = slot3_2.item_id
				})
				slot7 = Drop.New({
					type = DROP_TYPE_DORM3D_GIFT,
					id = slot3_2.item_id,
					count = getProxy(ApartmentProxy):getGiftCount(slot3_2.item_id)
				}):getIcon()

				setText(slot2_2:Find("descScroll/Viewport/Content/desc"), slot11.display)

				slot14 = 0

				for slot18 = 1, #slot3_2.shop_id do
					slot20 = slot3_0[slot3_2.shop_id[slot18]]
					slot21 = slot20.limit_args[1]

					if not slot21 and slot20.group_type == 0 then
						slot14 = 0
					elseif slot21 and (slot21[1] == "dailycount" or slot21[1] == "count") then
						slot14 = slot21[3]
					elseif slot20.group_type == 2 then
						slot14 = slot20.group_limit
					end
				end

				setText(slot2_2:Find("countLimit"), slot10 .. " " .. getProxy(ApartmentProxy):GetGiftShopCount(slot3_2.item_id) .. "/" .. slot14)
				setText(slot2_2:Find("favor/number"), "+" .. pg.dorm3d_favor_trigger[slot5_0[slot3_2.item_id].favor_trigger_id].num)

				slot8 = slot11.unlock_tips or {}
				slot9 = slot12:GetShopID()
			elseif slot3_2.type == 3 then
				slot5 = true
				slot11 = slot4_0[slot3_2.item_id]

				for slot16, slot17 in ipairs(slot11.invite_icon) do
					if slot17[1] == slot3_2.room_id then
						slot7 = slot17[2]
					end
				end

				setText(slot2_2:Find("descScroll/Viewport/Content/desc"), slot11.room_des)
				setText(slot2_2:Find("countLimit"), slot10 .. " " .. (slot4 and 1 or 0) .. "/1")

				slot9 = slot3_2.shop_id[1]
			end

			setActive(slot2_2:Find("bg/normal"), not slot4)
			setActive(slot2_2:Find("bg/soldOut"), slot4)
			setActive(slot2_2:Find("normal"), not slot5 and not slot6)
			setActive(slot2_2:Find("zhuanshu"), slot5)
			setActive(slot2_2:Find("tedian"), slot6)
			GetImageSpriteFromAtlasAsync(slot7, "", slot2_2:Find("mask/Dorm3dIconTpl/icon"))
			setActive(slot2_2:Find("favor"), slot3_2.type == 2)
			setScrollText(slot2_2:Find("name/text"), slot3_2.name)
			slot0_1:SetBubbles(UIItemList.New(slot2_2:Find("bubbles/content"), slot2_2:Find("bubbles/content/tpl")), slot8)

			slot12 = CommonCommodity.New({
				id = slot9
			}, Goods.TYPE_SHOPSTREET)
			slot13, slot14, slot15 = slot12:GetPrice()
			slot16 = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot12:GetResType(),
				count = slot13
			})

			setText(slot2_2:Find("consume/Text"), "<icon name=" .. slot12:GetResIcon() .. " w=0.81 h=0.81/>" .. slot13)
			setActive(slot2_2:Find("consume"), not slot4)
			setActive(slot2_2:Find("soldOut"), slot4)

			slot17 = slot3_0[slot3_2.shop_id[1]].time

			setActive(slot2_2:Find("timeLimit"), slot17 ~= "always")

			if slot17 ~= "always" then
				setText(slot2_2:Find("timeLimit/Text"), slot0_1:GetTimeRemain(pg.TimeMgr.GetInstance():parseTimeFromConfig(slot17[2])))
			end

			if not slot4 then
				onButton(slot0_1, slot2_2, function ()
					slot0_1:ClickCommodity(slot3_2, slot2_2:Find("tip"))
				end, SFX_PANEL)
			else
				onButton(slot0_1, slot2_2, function ()
					slot0_0.UpdateCommodtyTip(slot3_2)
					setActive(slot2_2:Find("tip"), false)
					pg.TipsMgr.GetInstance():ShowTips(i18n("word_sell_out"))
				end, SFX_PANEL)
			end

			slot18 = slot0_0.ShouldShowCommodtyTip(slot3_2)

			setActive(slot2_2:Find("new"), slot18)
			setActive(slot2_2:Find("tip"), slot18)
		end
	end)
	slot2:align(#slot1_1)

	slot0_1.filterIndex = 1

	for slot7_1 = 1, 4 do
		slot8 = slot0_1.charaPage
		slot8 = slot8:Find("switch")
		slot8 = slot8:GetChild(slot7_1 - 1)

		onToggle(slot0_1, slot8, function (slot0)
			if slot0 then
				slot0_1.filterIndex = slot7_1

				if slot7_1 == 1 then
					for slot4, slot5 in ipairs(slot3_1) do
						setActive(slot5[2], true)
					end
				elseif slot7_1 == 2 then
					for slot4, slot5 in ipairs(slot3_1) do
						setActive(slot5[2], slot5[1] == 2)
					end
				elseif slot7_1 == 3 then
					for slot4, slot5 in ipairs(slot3_1) do
						setActive(slot5[2], slot5[1] == 1)
					end
				else
					for slot4, slot5 in ipairs(slot3_1) do
						setActive(slot5[2], slot5[1] == 3)
					end
				end

				for slot4 = 1, 4 do
					setActive(slot0_1.charaPage:Find("switch"):GetChild(slot4 - 1):Find("selected"), slot4 == slot7_1)
				end
			end
		end)

		if slot7_1 == 1 then
			triggerToggle(slot8, true)
		end
	end
end

slot0_0.ClickCommodity = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot3_1
	slot0_1.showCount = 1

	if slot1_1.room_id ~= 0 then
		slot3_1 = 0

		for slot7, slot8 in pairs(slot4_0) do
			if slot8.type == 2 and slot8.character[1] == slot1_1.room_id then
				slot3_1 = slot8.id
			end
		end

		if not getProxy(ApartmentProxy):getRoom(slot3_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_role_locked"))

			return
		end
	end

	if slot1_1.realroom_id ~= 0 and not getProxy(ApartmentProxy):getRoom(slot1_1.realroom_id) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_publicroom_unlock") .. "：" .. pg.dorm3d_rooms[slot1_1.realroom_id].room)

		return
	end

	slot0_0.UpdateCommodtyTip(slot1_1)

	if slot2 then
		setActive(slot2, false)
	end

	if slot1_1.type == 1 then
		slot3_1 = Dorm3dFurniture.New({
			configId = slot1_1.item_id
		})
		slot4 = CommonCommodity.New({
			id = slot1_1.shop_id[1]
		}, Goods.TYPE_SHOPSTREET)
		slot5, slot6, slot7 = slot4:GetPrice()
		slot8 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot4:GetResType(),
			count = slot5
		})

		slot0_1:emit(Dorm3dShopMediator.SHOW_SHOPPING_CONFIRM_WINDOW, {
			content = {
				icon = "<icon name=" .. slot4:GetResIcon() .. " w=1.1 h=1.1/>",
				off = slot6,
				cost = slot8.count,
				old = slot7,
				name = slot1_1.name
			},
			tip = i18n("dorm3d_shop_gift_tip"),
			drop = slot3_1,
			endTime = slot3_1:GetEndTime(),
			onYes = function ()
				if not slot3_1:InShopTime() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_purchase_outtime"))

					return
				end

				slot0_1:emit(GAME.SHOPPING, {
					silentTip = true,
					count = 1,
					shopId = slot1_1.shop_id[1]
				})
			end
		})

		return
	end

	if slot1_1.type == 2 then
		local slot4_1
		slot3 = 0

		for slot7 = 1, #slot1_1.shop_id do
			slot9 = slot3_0[slot1_1.shop_id[slot7]]
			slot10 = slot9.limit_args[1]

			if not slot10 and slot9.group_type == 0 then
				slot3 = 0
			elseif slot10 and (slot10[1] == "dailycount" or slot10[1] == "count") then
				slot3 = slot10[3]
			elseif slot9.group_type == 2 then
				slot3 = slot9.group_limit
			end
		end

		if slot3 > 1 then
			slot4_1 = 0

			if slot0_1.selectedId ~= 0 then
				slot4_1 = slot4_0[slot0_1.selectedId].character[1]
			end

			slot0_1:emit(Dorm3dShopMediator.OPEN_DETAIL, slot1_1, slot4_1, function (slot0)
				slot0_1.showCount = slot0
			end)
		else
			local slot11_1
			slot4_1 = Dorm3dGift.New({
				configId = slot1_1.item_id
			})
			slot5 = CommonCommodity.New({
				id = slot4_1:GetShopID()
			}, Goods.TYPE_SHOPSTREET)
			slot6, slot7, slot8 = slot5:GetPrice()
			slot9 = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot5:GetResType(),
				count = slot6
			})
			slot10 = nil
			slot11_1 = 0

			_.each(slot4_1:getConfig("shop_id"), function (slot0)
				local slot1
				slot1 = slot3_0[slot0]

				if slot1.group_type == 2 then
					slot11_1 = math.max(slot1.group_limit, slot11_1)
				end
			end)

			if slot11_1 > 0 then
				slot10 = {
					getProxy(ApartmentProxy):GetGiftShopCount(slot4_1:GetConfigID()),
					slot11_1
				}
			end

			slot0_1:emit(Dorm3dShopMediator.SHOW_SHOPPING_CONFIRM_WINDOW, {
				content = {
					icon = "<icon name=" .. slot5:GetResIcon() .. " w=1.1 h=1.1/>",
					off = slot7,
					cost = slot9.count,
					old = slot8,
					name = slot1_1.name,
					weekLimit = slot10
				},
				tip = i18n("dorm3d_shop_gift_tip"),
				drop = slot4_1,
				groupId = slot1_1.room_id,
				onYes = function ()
					slot0_1:emit(GAME.SHOPPING, {
						silentTip = true,
						count = 1,
						shopId = slot4_1:GetShopID()
					})
				end
			})
		end
	elseif slot1_1.type == 3 then
		slot3 = nil
		slot4 = getProxy(ApartmentProxy):getRoom(slot1_1.item_id)

		if not slot4 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_role_locked"))

			return
		end

		if not slot4.unlockCharacter[slot1_1.room_id] then
			slot3 = "lock"
		elseif not getProxy(ApartmentProxy):getApartment(slot1_1.room_id) then
			slot3 = "room"
		elseif Apartment.New({
			ship_group = slot1_1.room_id
		}):needDownload() then
			slot3 = "download"
		end

		if slot3 == "lock" then
			slot0_1:emit(Dorm3dShopMediator.OPEN_ROOM_UNLOCK_WINDOW, slot1_1.item_id, slot1_1.room_id)
		elseif slot3 == "room" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_role_locked"))
		elseif slot3 == "download" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_guide_beach_tip"))
		end
	end
end

slot0_0.SetBubbles = function(slot0_1, slot1, slot2_1)
	slot1:make(function (slot0, slot1, slot2_2)
		local slot4
		if slot0 == UIItemList.EventInit then
			slot4 = slot2_1[slot1 + 1]

			LoadImageSpriteAsync("ui/shoptip_atlas", "icon_" .. slot4, slot2_2:Find("icon/icon"), true)
			setText(slot2_2:Find("bubble/Text"), i18n("dorm3d_shop_tag" .. slot4))
			setActive(slot2_2:Find("bubble"), false)
			onToggle(slot0_1, slot2_2, function (slot0)
				setActive(slot2_2:Find("icon/select"), slot0)
				setActive(slot2_2:Find("icon/unselect"), not slot0)
				setActive(slot2_2:Find("bubble"), slot0)
				setActive(slot0_1.mask, slot0)
				onButton(slot0_1, slot0_1.mask, function ()
					triggerToggle(slot2_2, false)
				end, SFX_PANEL)
			end)
		end
	end)
	slot1:align(#slot2_1)
end

slot0_0.GetTimeRemain = function(slot0, slot1)
	local slot3, slot4, slot5, slot6
	slot3 = math.max(slot1 - pg.TimeMgr.GetInstance():GetServerTime(), 0)
	slot4 = math.floor(slot3 / 86400)

	if slot4 > 0 then
		return slot4 .. i18n("word_date")
	else
		slot5 = math.floor(slot3 / 3600)

		if slot5 > 0 then
			return slot5 .. i18n("word_hour")
		else
			slot6 = math.floor(slot3 / 60)

			if slot6 > 0 then
				return slot6 .. i18n("word_minute")
			else
				return slot3 .. i18n("word_second")
			end
		end
	end
end

slot0_0.ShouldShowCommodtyTip = function(slot0)
	local slot1, slot2, slot3, slot4, slot7
	if slot0.room_id ~= 0 then
		slot1 = 0

		for slot5, slot6 in ipairs(slot4_0.all) do
			slot7 = slot4_0[slot6]

			if slot7.type == 2 and slot7.character[1] == slot0.room_id then
				slot1 = slot6
			end
		end

		if not getProxy(ApartmentProxy):getRoom(slot1) then
			return false
		end
	end

	if slot0.realroom_id ~= 0 and not getProxy(ApartmentProxy):getRoom(slot0.realroom_id) then
		return false
	end

	if slot0.type == 1 then
		return Dorm3dFurniture.NeedViewTipByFurnitureId(slot0.item_id)
	elseif slot0.type == 2 then
		slot1 = getProxy(PlayerProxy):getRawData().id
		slot2 = Dorm3dGift.NeedViewTipByGiftId(slot0.item_id)
		slot4 = slot0.shop_id[1]

		if slot3_0[slot4].group ~= 0 then
			slot4 = slot1 .. "_dorm3dGiftWeekViewed_" .. slot0.item_id

			if PlayerPrefs.GetInt(slot4, 0) ~= 0 then
				slot3 = false
			else
				slot3 = true
			end
		end

		return slot2 or slot3
	end

	return false
end

slot0_0.ShouldShowSumTip = function(slot0)
	for slot4, slot5 in ipairs(slot0) do
		if slot0_0.ShouldShowCommodtyTip(slot5) then
			return true
		end
	end

	return false
end

slot0_0.ShouldShowAllTip = function()
	local slot0, slot6, slot7
	slot0 = {}

	for slot4, slot5 in ipairs(slot2_0.all) do
		slot6 = slot2_0[slot5]
		slot7 = false

		for slot12, slot13 in ipairs(slot6.shop_id) do
			if not pg.TimeMgr.GetInstance():inTime(slot3_0[slot13].time) then
				slot7 = true

				break
			end
		end

		if not slot7 then
			table.insert(slot0, slot6)
		end
	end

	return slot0_0.ShouldShowSumTip(slot0)
end

slot0_0.UpdateCommodtyTip = function(slot0)
	if slot0.type == 1 then
		Dorm3dFurniture.SetViewedFlag(slot0.item_id)
	elseif slot0.type == 2 then
		Dorm3dGift.SetViewedFlag(slot0.item_id)

		if slot3_0[slot0.shop_id[1]].group ~= 0 then
			PlayerPrefs.SetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dGiftWeekViewed_" .. slot0.item_id, 1)
		end
	end
end

slot0_0.UpdateSumTip = function(slot0)
	for slot4, slot5 in ipairs(slot0) do
		slot0_0.UpdateCommodtyTip(slot5)
	end
end

slot0_0.willExit = function(slot0)
	slot0.scrollSnap:Dispose()

	slot0.scrollSnap = nil
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

return slot0_0
