local slot0_0, slot1_0, slot2_0
slot0_0 = class("WorldCruiseScene", import("view.base.BaseUI"))
slot0_0.optionsPath = {
	"top/home"
}
slot0_0.PAGE_AWARD = "award"
slot0_0.PAGE_TASK = "task"
slot0_0.PAGE_SHOP = "shop"
slot1_0 = slot0_0.PAGE_AWARD

slot0_0.getUIName = function(slot0)
	return "WorldCruiseUI"
end

slot0_0.getResource = function(slot0)
	local slot2_1, slot4_1, slot5_1
	slot2_1 = getProxy(ActivityProxy)
	slot2_1 = slot2_1:getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	slot4_1 = function(slot0)
		if not slot0 or slot0.type ~= DROP_TYPE_SKIN then
			return {}
		end

		return ResPathSupport.GetPaintingSquareIconListByPaintingName(pg.ship_skin_template[slot0.id].painting)
	end

	slot5_1 = function(slot0)
		if not slot0 or slot0.type ~= DROP_TYPE_SKIN then
			return {}
		end

		slot1 = pg.ship_skin_template[slot0.id]

		return ResPathSupport.MergeLuaArr(ResPathSupport.GetPaintingListByPaintingName(slot1.painting), ResPathSupport.GetPaintingFaceListByPaintingName(slot1.painting))
	end

	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/WorldCruiseUI",
		"ui/WorldCruiseAwardPage",
		"ui/WorldCruiseTaskPage",
		"ui/WorldCruiseShopPage",
		"ui/iconcolorful",
		"ui/worldcruiseui_atlas",
		"ui/item_duang5",
		"weaponframes"
	}, (function ()
		local slot0, slot1
		slot0 = {}
		slot1 = pg.battlepass_event_pt[slot2_1.id]

		if slot1 then
			if noEmptyStr(slot1.bg) then
				table.insert(slot0, ResPathSupport.CombinePath(ResPathSupport.ConstPath.BG.Base, slot1.bg))

				if HXSet.isHx() then
					table.insert(slot0, ResPathSupport.CombinePath(ResPathSupport.ConstPath.BG.Base, slot1.bg) .. "_hx")
				end
			end

			if noEmptyStr(slot1.bg_tips) then
				table.insert(slot0, ResPathSupport.CombinePath(ResPathSupport.ConstPath.BG.Base, slot1.bg_tips))
			end
		end

		return slot0
	end)(), (function ()
		local slot0, slot2, slot3, slot13
		slot0 = {}
		slot2 = ipairs
		slot3 = slot2_1:GetCrusingInfo().awardList or {}

		for slot5, slot6 in slot2(slot3) do
			for slot11, slot12 in ipairs({
				slot6.award,
				slot6.award_pay
			}) do
				if slot12 then
					slot13 = Drop.Create(slot12)

					if slot13.type == DROP_TYPE_SKIN then
						table.insertto(slot0, slot4_1(slot13))
					end
				end
			end
		end

		return slot0
	end)(), (function ()
		local slot0, slot1, slot2, slot6, slot7, slot8, slot12, slot13, slot17, slot19
		slot0 = {}
		slot1 = ipairs
		slot2 = slot2_1:getConfig("config_data") or {}

		for slot4, slot5 in slot1(slot2) do
			slot6 = pg.battlepass_task_group[slot5]

			if slot6 then
				slot7 = ipairs
				slot8 = slot6.task_group or {}

				for slot10, slot11 in slot7(slot8) do
					slot12 = ipairs
					slot13 = slot11 or {}

					for slot15, slot16 in slot12(slot13) do
						slot17 = pg.task_data_template[slot16]
						slot19 = Drop.Create(slot17 and slot17.award_display and slot17.award_display[1])

						if slot19.type == DROP_TYPE_SKIN then
							table.insertto(slot0, slot4_1(slot19))
						end
					end
				end
			end
		end

		return slot0
	end)(), (function ()
		local slot0, slot2, slot8, slot9, slot13, slot14
		slot0 = {}
		slot2 = pg.TimeMgr.GetInstance()

		for slot6, slot7 in ipairs({
			ShopArgs.CruiseSkin
		}) do
			slot8 = ipairs
			slot9 = pg.shop_template.get_id_list_by_genre[slot7] or {}

			for slot11, slot12 in slot8(slot9) do
				slot13 = pg.shop_template[slot12]

				if slot13 and slot2:inTime(slot13.time) then
					slot14 = Goods.Create({
						groupCount = 0,
						buy_count = 0,
						shop_id = slot12
					}, Goods.TYPE_CRUISE):getDropInfo()

					if slot14 and slot14.type == DROP_TYPE_SKIN then
						table.insertto(slot0, slot5_1(slot14))
					end
				end
			end
		end

		return slot0
	end)())
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(ShopsProxy)

	slot3 = function()
		slot0_1.shop = CruiseShop.New(slot2_1:GetNormalList(), slot2_1:GetNormalGroupList())

		slot2_1:SetCruiseShop(slot0_1.shop)
		slot1_1()
	end

	if slot2_1:ShouldRefreshChargeList() then
		pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
			callback = slot3
		})
	else
		slot3()
	end
end

slot0_0.setShop = function(slot0, slot1)
	slot0.shop = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1

	for slot5, slot6 in pairs(slot1:GetCrusingInfo()) do
		slot0[slot5] = slot6
	end

	slot0.contextData.phase = slot0.phase
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot0_1.topUI = slot0_1._tf:Find("top")
	slot0_1.titleTF = slot0_1.topUI:Find("title/Text")
	slot0_1.helpBtn = slot0_1.topUI:Find("help")
	slot0_1.gemResBtn = slot0_1.topUI:Find("res/gem")
	slot0_1.gemValue = slot0_1.gemResBtn:Find("Text"):GetComponent(typeof(Text))
	slot0_1.ticketResBtn = slot0_1.topUI:Find("res/ticket")
	slot0_1.ticketValue = slot0_1.ticketResBtn:Find("Text"):GetComponent(typeof(Text))
	slot0_1.dayTxt = slot0_1.topUI:Find("day/Text"):GetComponent(typeof(Text))
	slot0_1.phaseTF = slot0_1._tf:Find("frame/phase")

	setText(slot0_1.phaseTF:Find("progress"), i18n("cruise_phase_title"))

	slot0_1.pages = {
		[slot0_0.PAGE_AWARD] = WorldCruiseAwardPage.New(slot0_1._tf:Find("frame/award_container"), slot0_1.event, slot0_1.contextData),
		[slot0_0.PAGE_TASK] = WorldCruiseTaskPage.New(slot0_1._tf:Find("frame/task_container"), slot0_1.event, slot0_1.contextData),
		[slot0_0.PAGE_SHOP] = WorldCruiseShopPage.New(slot0_1._tf:Find("frame/shop_container"), slot0_1.event, slot0_1.contextData)
	}
	slot0_1.togglesTF = slot0_1._tf:Find("frame/toggles")

	eachChild(slot0_1.togglesTF, function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			slot0_1.contextData.page = slot0_2.name

			slot0_1:SwitchPage()
		end, SFX_PANEL)
	end)

	slot1 = #slot0_1.shop:GetCommodities() == 0
	slot2 = slot0_1.togglesTF:Find("shop")

	if slot1 then
		onButton(slot0_1, slot2, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("cruise_shop_no_open"))
		end, SFX_PANEL)
	end

	setActive(slot2:Find("lock"), slot1)
	setText(slot2:Find("lock/Text"), i18n("cruise_shop_no_open"))

	slot0_1.contextData.windowForCharge = WorldCruiseChargePage.New(slot0_1._tf, slot0_1.event)
	slot0_1.contextData.prevChargePage = WorldCruiseChargePage4PrevPeriod.New(slot0_1._tf, slot0_1.event)

	slot0_1:Hx4Channel()
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = pg.battlepass_event_pt[slot0_1.activity.id]

	LoadImageSpriteAtlasAsync("bg/" .. slot1.bg, "", slot0_1._tf:Find("bg/bg_1"), true)

	slot2 = slot0_1._tf:Find("bg/bg_2")

	if slot1.bg_tips ~= "" then
		LoadImageSpriteAtlasAsync("bg/" .. slot1.bg_tips, "", slot2, true)
		setActive(slot2, true)
	else
		setActive(slot2, false)
	end

	onButton(slot0_1, slot0_1.topUI:Find("back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.NewStyleMsgboxMgr.GetInstance()

		slot0:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_HELP, {
			helps = i18n("battlepass_main_help_" .. pg.battlepass_event_pt[slot0_1.activity.id].map_name)
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gemResBtn, function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ticketResBtn, function ()
		shoppingBatchNewStyle(Goods.CRUISE_QUICK_TASK_TICKET_ID, {
			id = Item.QUICK_TASK_PASS_TICKET_ID
		}, 20, "build_ship_quickly_buy_stone")
	end, SFX_PANEL)

	slot3 = slot0_1.activity.stopTime - pg.TimeMgr.GetInstance():GetServerTime()
	slot0_1.dayTxt.text = i18n("battlepass_main_time_title") .. i18n("battlepass_main_time", math.floor(slot3 / 86400), math.floor(slot3 % 86400 / 3600))

	slot0_1:UpdateRes()
	slot0_1:UpdatePhase()
	slot0_1:UpdateAwardTip()
	triggerButton(slot0_1.togglesTF:Find(slot0_1.contextData.page or slot1_0))
end

slot0_0.UpdateRes = function(slot0)
	slot0.gemValue.text = slot0.player:getTotalGem()
	slot0.ticketValue.text = getProxy(BagProxy):getItemCountById(Item.QUICK_TASK_PASS_TICKET_ID)
end

slot0_0.UpdatePhase = function(slot0)
	local slot1
	setText(slot0.phaseTF:Find("Text"), "<size=27>lv.</size>" .. slot0.phase)

	if slot0.phase < #slot0.awardList then
		slot1 = slot0.phase == 0 and 0 or slot0.awardList[slot0.phase].pt
		slot2 = slot0.pt - slot1
		slot3 = slot0.awardList[slot0.phase + 1].pt - slot1

		setSlider(slot0.phaseTF:Find("slider"), 0, slot3, slot2)
		setText(slot0.phaseTF:Find("progress/Text"), slot2 .. "/" .. slot3)
	else
		setSlider(slot0.phaseTF:Find("slider"), 0, 1, 1)
		setText(slot0.phaseTF:Find("progress/Text"), "MAX")
	end

	slot0.contextData.phase = slot0.phase
end

slot0_0.OnChargeSuccess = function(slot0, slot1, slot2)
	if slot0.contextData.prevChargePage:GetLoaded() then
		slot0.contextData.prevChargePage:ExecuteAction("ShowUnlockWindow", slot1, slot2)
	else
		slot0.contextData.windowForCharge:ExecuteAction("ShowUnlockWindow", slot1, slot2)
	end
end

slot0_0.UpdateAwardTip = function(slot0)
	setActive(slot0.togglesTF:Find("award/tip"), #slot0.activity:GetCrusingUnreceiveAward() > 0)
end

slot0_0.SwitchPage = function(slot0_1)
	local slot1
	for slot4, slot5 in pairs(slot0_1.pages) do
		if slot4 == slot0_1.contextData.page then
			slot5:ExecuteAction("Flush")
		else
			slot5:ExecuteAction("Hide")
		end
	end

	eachChild(slot0_1.togglesTF, function (slot0)
		setActive(slot0:Find("unselected"), slot0.name ~= slot0_1.contextData.page)
		setActive(slot0:Find("selected"), slot0.name == slot0_1.contextData.page)
	end)

	slot1 = slot0_1.contextData.page == slot0_0.PAGE_SHOP

	setActive(slot0_1._tf:Find("shop_bg"), slot1)
	setActive(slot0_1.phaseTF, not slot1)
	setText(slot0_1.titleTF, slot1 and i18n("cruise_shop_title") or i18n("cruise_title_" .. pg.battlepass_event_pt[slot0_1.activity.id].map_name))
end

slot0_0.UpdateView = function(slot0)
	slot0.pages[slot0.contextData.page]:ExecuteAction("Flush")
end

slot0_0.UpdateAwardPage = function(slot0)
	slot0:UpdateAwardTip()
	slot0.pages[slot0_0.PAGE_AWARD]:ExecuteAction("UpdateActivity", slot0.activity)
end

slot0_0.UpdateTaskPage = function(slot0)
	slot0.pages[slot0_0.PAGE_TASK]:ExecuteAction("UpdateActivity", slot0.activity)
end

slot0_0.UpdateShopPage = function(slot0)
	slot0.pages[slot0_0.PAGE_SHOP]:ExecuteAction("UpdateShop", slot0.shop)
	slot0:UpdateView()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.windowForCharge and slot0.contextData.windowForCharge:GetLoaded() and slot0.contextData.windowForCharge:isShowing() then
		slot0.contextData.windowForCharge:Hide()

		return
	end

	if slot0.contextData.prevChargePage and slot0.contextData.prevChargePage:GetLoaded() and slot0.contextData.prevChargePage:isShowing() then
		slot0.contextData.prevChargePage:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.contextData.windowForCharge then
		slot0.contextData.windowForCharge:Destroy()

		slot0.contextData.windowForCharge = nil
	end

	if slot0.contextData.prevChargePage then
		slot0.contextData.prevChargePage:Destroy()

		slot0.contextData.prevChargePage = nil
	end

	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()

		slot5 = nil
	end
end

slot2_0 = function(slot0)
	return slot0._tf:Find("bg/bg_1/hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony())
end

slot0_0.Hx4Channel = function(slot0)
	local slot1
	slot1 = slot2_0(slot0)

	if not IsNil(slot1) then
		setActive(slot1, HXSet.isHx())
	end
end

return slot0_0
