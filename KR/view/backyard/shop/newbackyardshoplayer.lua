local slot9, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot10_0, slot11_0
slot0_0 = class("NewBackYardShopLayer", import("...base.BaseUI"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8_0 = {
	"word_theme",
	"word_wallpaper",
	"word_floorpaper",
	"word_furniture",
	"word_shipskin",
	"word_decorate",
	"word_wall"
}

slot9 = function(slot0)
	return i18n(slot8_0[slot0])
end

slot10_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = function(slot0, slot1)
		setActive(slot0:Find("sel"), slot1)
		setActive(slot0:Find("unsel"), not slot1)
	end

	onButton(slot0_1, slot1_1, function ()
		if not slot2_1() then
			return
		end

		if slot0_1.btn then
			slot3_1(slot0_1.btn, false)
		end

		slot3_1(slot1_1, true)

		slot0_1.btn = slot1_1
	end, SFX_PANEL)
	slot3_1(slot1_1, false)
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.getUIName = function(slot0)
	return "NewBackYardShopUI"
end

slot0_0.SetDorm = function(slot0, slot1)
	slot0.dorm = slot1
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.PlayerUpdated = function(slot0, slot1)
	slot0:SetPlayer(slot1)
	slot0:UpdateRes()

	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("PlayerUpdated", slot1)
	end
end

slot0_0.DormUpdated = function(slot0, slot1)
	slot0:SetDorm(slot1)

	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("DormUpdated", slot1)
	end
end

slot0_0.FurnituresUpdated = function(slot0, slot1)
	if slot0.pageType then
		slot0.pages[slot0.pageType]:ExecuteAction("FurnituresUpdated", slot1)
	end
end

slot0_0.init = function(slot0)
	local slot1
	slot0.pageContainer = slot0._tf:Find("pages")
	slot0.adpter = slot0._tf:Find("adpter")
	slot0.btnTpl = slot0._tf:Find("adpter/tag/list/tpl")
	slot0.btnContainer = slot0._tf:Find("adpter/tag/list")
	slot0.backBtn = slot0._tf:Find("adpter/top/fanhui")
	slot0.goldTxt = slot0._tf:Find("adpter/top/res_gold/Text"):GetComponent(typeof(Text))
	slot0.gemTxt = slot0._tf:Find("adpter/top/res_gem/Text"):GetComponent(typeof(Text))
	slot0.goldAddBtn = slot0._tf:Find("adpter/top/res_gold/jiahao")
	slot0.gemAddBtn = slot0._tf:Find("adpter/top/res_gem/jiahao")
	slot1 = slot0._tf
	slot0.help = slot1:Find("adpter/top/help")
	slot0.themePage = BackYardThemePage.New(slot0.pageContainer, slot0.event, slot0.contextData)
	slot0.furniturePage = BackYardFurniturePage.New(slot0.pageContainer, slot0.event, slot0.contextData)
	slot0.contextData.filterPanel = BackYardShopFilterPanel.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.pages = {
		[slot1_0] = slot0.themePage,
		[slot2_0] = slot0.furniturePage,
		[slot3_0] = slot0.furniturePage,
		[slot4_0] = slot0.furniturePage,
		[slot5_0] = slot0.furniturePage,
		[slot6_0] = slot0.furniturePage,
		[slot7_0] = slot0.furniturePage
	}
	slot0.contextData.furnitureMsgBox = BackYardFurnitureMsgBoxPage.New(slot0._tf, slot0.event)
	slot0.contextData.themeMsgBox = BackYardThemeMsgBoxPage.New(slot0._tf, slot0.event)
	slot0.contextData.themeAllMsgBox = BackYardThemeMsgBoxForAllPage.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	local slot2
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.contextData.onDeattch then
			slot0_1.contextData.onDeattch()
		end

		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.help, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goldAddBtn, function ()
		slot0_1:emit(NewBackYardShopMediator.ON_CHARGE, PlayerConst.ResDormMoney)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gemAddBtn, function ()
		slot0_1:emit(NewBackYardShopMediator.ON_CHARGE, PlayerConst.ResDiamond)
	end, SFX_PANEL)
	slot0_1:InitPageFooter()
	slot0_1:UpdateRes()
	triggerButton(slot0_1.btns[slot0_1.contextData.page or slot1_0])

	if slot0_1.contextData.topLayer then
		slot2 = GetOrAddComponent(slot0_1._tf, typeof(Canvas))
		slot2.overrideSorting = true
		slot2.sortingOrder = 900

		GetOrAddComponent(slot0_1._tf, typeof(GraphicRaycaster))
	end

	getProxy(SettingsProxy):UpdateNewThemeValue()
end

slot0_0.UpdateRes = function(slot0)
	slot0.goldTxt.text = slot0.player:getResource(PlayerConst.ResDormMoney)
	slot0.gemTxt.text = slot0.player:getTotalGem()
end

slot11_0 = {
	"0",
	"1",
	"4",
	"2",
	"8",
	"3",
	"6",
	"7"
}

slot0_0.InitPageFooter = function(slot0_1)
	local slot6, slot7, slot8
	slot0_1.btns = {}

	for slot4_1, slot5_1 in ipairs(slot0_1.pages) do
		local slot10_1
		slot6 = cloneTplTo(slot0_1.btnTpl, slot0_1.btnContainer)
		slot7 = slot6:Find("unsel")
		slot7 = slot7:GetComponent(typeof(Image))
		slot7.sprite = GetSpriteFromAtlas("ui/NewBackYardShopUI_atlas", "text_tag" .. slot4_1 - 1)

		slot7:SetNativeSize()

		slot8 = slot6:Find("sel/Text")
		slot8 = slot8:GetComponent(typeof(Image))
		slot8.sprite = GetSpriteFromAtlas("ui/NewBackYardShopUI_atlas", "text_tag" .. slot4_1 - 1)

		slot8:SetNativeSize()

		slot10_1 = slot6:Find("sel/icon")
		slot10_1 = slot10_1:GetComponent(typeof(Image))

		LoadSpriteAtlasAsync("ui/CourtyardUI_atlas", "icon_" .. slot11_0[slot4_1], function (slot0)
			if slot0_1.exited then
				return
			end

			slot10_1.sprite = slot0
		end)
		slot10_0(slot0_1, slot6, function ()
			local slot0
			if slot0_1.pageType == slot4_1 then
				return
			end

			if slot0_1.pageType and not slot0_1.pages[slot0_1.pageType]:GetLoaded() then
				return
			end

			if slot0_1.pageType and slot0_1.pages[slot0_1.pageType] ~= slot5_1 then
				slot0_1.pages[slot0_1.pageType]:Hide()
			end

			slot0 = slot5_1

			slot0:ExecuteAction("SetUp", slot4_1, slot0_1.dorm, slot0_1.player, function ()
			end)

			slot0_1.pageType = slot4_1

			if slot4_1 == 5 then
				getProxy(SettingsProxy):UpdateNewGemFurnitureValue()
				slot0_1:UpdateSpecialPageFooter()
			end

			return true
		end)

		slot0_1.btns[slot4_1] = slot6
	end

	slot0_1:UpdateSpecialPageFooter()
	setActive(slot0_1.btnTpl, false)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot10, slot13, slot14, slot15, slot16, slot17, slot18, slot19
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot2[slot7] = true
	end

	for slot7, slot8 in ipairs(pg.furniture_shop_template.all) do
		if pg.TimeMgr.GetInstance():inTime(pg.furniture_shop_template[slot8].time) then
			slot13 = "furnitrues/" .. pg.furniture_data_template[slot8].picture
			slot14 = "furnitureicon/" .. pg.furniture_data_template[slot8].icon

			if slot14 ~= "furnitureicon/" and not slot2[slot14] then
				slot2[slot14] = true

				table.insert(slot1, slot14)
			end

			slot15 = pg.furniture_data_template[slot8].type
			slot16 = pg.furniture_data_template[slot8].tag
			slot17 = pg.furniture_data_template[slot8].spine

			if slot13 == "furnitrues/" then
				-- Nothing
			elseif slot15 == 1 and slot16 == 3 then
				for slot21 = 1, 4 do
					if not slot2[slot13 .. slot21] then
						slot2[slot13 .. slot21] = true

						table.insert(slot1, slot13 .. slot21)
					end
				end
			elseif slot17 and slot17 ~= "" then
				slot18, slot19 = nil

				if slot17[1] and #slot17[1] > 0 and type(slot17[1][1]) == "string" then
					slot18 = "sfurniture/" .. slot17[1][1]
				end

				if slot17[2] and #slot17[2] > 0 and type(slot17[2][1]) == "string" then
					slot19 = "sfurniture/" .. slot17[2][1]
				end

				if slot18 and not slot2[slot18] then
					slot2[slot18] = true

					table.insert(slot1, slot18)
				end

				if slot19 and not slot2[slot19] then
					slot2[slot19] = true

					table.insert(slot1, slot19)
				end
			elseif not slot2[slot13] then
				slot2[slot13] = true

				table.insert(slot1, slot13)
			end
		end
	end

	for slot8, slot9 in ipairs(getProxy(DormProxy):GetSystemThemes()) do
		if slot9:getConfig("is_view") == 1 and not slot9:IsOverTime() then
			slot10 = slot9.id
			slot13 = "furnitureicon/" .. pg.backyard_theme_template[slot10].icon

			if not slot2[slot13] then
				slot2[slot13] = true

				table.insert(slot1, slot13)
			end

			slot14 = "backyardtheme/theme_" .. slot10

			if not slot2[slot14] then
				slot2[slot14] = true

				table.insert(slot1, slot14)
			end

			slot15 = "backyardtheme/" .. slot10

			if not slot2[slot15] then
				slot2[slot15] = true

				table.insert(slot1, slot15)
			end
		end
	end

	return slot1
end

slot0_0.UpdateSpecialPageFooter = function(slot0)
	setActive(slot0.btns[5]:Find("new"), getProxy(SettingsProxy):IsTipNewGemFurniture())
end

slot0_0.willExit = function(slot0)
	slot0.isOverlay = false

	slot0.contextData.filterPanel:Destroy()
	slot0.themePage:Destroy()
	slot0.furniturePage:Destroy()
	slot0.contextData.furnitureMsgBox:Destroy()

	slot0.contextData.furnitureMsgBox = nil

	slot0.contextData.themeMsgBox:Destroy()

	slot0.contextData.themeMsgBox = nil
end

return slot0_0
