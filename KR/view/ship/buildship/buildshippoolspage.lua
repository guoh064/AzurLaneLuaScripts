local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("BuildShipPoolsPage", import("...base.BaseSubView"))

slot0_0.getResource = function(slot0)
	local slot3, slot4, slot5, slot7, slot8, slot10, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot1_1, slot2_1
	slot1_1 = {
		"ui/buildshipui_atlas"
	}

	slot2_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot3 = function(slot0)
		if noEmptyStr(slot0) then
			table.insertto(slot1_1, ResPathSupport.GetPaintingListByPaintingName(slot0))
		end
	end

	slot4 = function(slot0)
		if noEmptyStr(slot0) then
			slot2_1(ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.BuildPainting, slot0))
		end
	end

	slot5 = getProxy(ActivityProxy)
	slot7 = ipairs
	slot8 = getProxy(BuildShipProxy):GetPools() or {}

	for slot10, slot11 in slot7(slot8) do
		slot12 = slot11:getConfigTable()
		slot13 = slot11:IsActivity() and slot5:getBuildActivityCfgByID(slot12.id) or slot5:getNoneActBuildActivityCfgByID(slot12.id)
		slot14 = nil

		if slot13 then
			slot14 = slot13 and slot13.bg

			if HXSet.isHx() then
				slot2_1(slot14 .. "_hx")
			end
		else
			slot14 = ResPathSupport.CombinePath(ResPathSupport.ConstPath.BG.LoadingBG, "bg_" .. slot12.icon)
		end

		slot2_1(slot14)

		slot15 = slot5:getBuildPoolActivity(slot11)

		if PLATFORM_CODE == PLATFORM_CH and slot15 then
			slot4(slot15:getConfig("config_client").build_painting)
		end

		if slot11:IsActivity() then
			slot16 = pg.ship_data_create_exchange[slot11:GetActivityId()]

			if slot16 and #slot16.exchange_ship_id > 0 then
				slot18 = slot16.exchange_ship_id[1]
				slot17 = pg.ship_data_statistics[slot18]
				slot18 = slot17 and pg.ship_skin_template[slot17.skin_id]

				slot3(slot18 and slot18.painting)
			end
		end
	end

	slot10 = ActivityConst.ACTIVITY_TYPE_BUILD_FREE

	for slot10, slot11 in ipairs(slot5:getActivitiesByType(slot10)) do
		if not slot11:isEnd() then
			slot2_1(Drop.New({
				type = DROP_TYPE_VITEM,
				id = slot11:getConfig("config_client")[1],
				count = slot11.data1
			}):getConfig("icon"))
		end
	end

	slot7 = slot0.contextData and slot0.contextData.falgShip
	slot7 = slot7 or getProxy(BayProxy):getShipById(getProxy(PlayerProxy):getData().character)

	slot3(slot7 and slot7:getPainting())

	if HXSet.isHx() and CUSTOM_HX then
		slot3(pg.ship_skin_template[900284].painting)
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "BuildShipPoolsPageUI"
end

slot0_0.RefreshActivityBuildPool = function(slot0, slot1_1)
	local slot2
	slot2 = underscore.detect(slot0.pools, function (slot0)
		return slot0:IsActivity() and slot0.activityId == slot1_1.id
	end)

	if slot2 then
		slot0:UpdateBuildPoolExchange(slot2)
		slot0:UpdateTicket()
	end
end

slot0_0.RefreshFreeBuildActivity = function(slot0_1)
	local slot4
	for slot4, slot5 in pairs(slot0_1.freeActTimer) do
		slot5:Stop()
	end

	slot0_1.freeActTimer = {}
	slot4 = ActivityConst.ACTIVITY_TYPE_BUILD_FREE

	for slot4, slot5 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot4)) do
		if slot5:isEnd() == false then
			slot0_1.freeActTimer[slot5.id] = Timer.New(function ()
				slot0_1:emit(BuildShipMediator.ON_UPDATE_ACT)
			end, slot5.stopTime - pg.TimeMgr.GetInstance():GetServerTime())

			slot0_1.freeActTimer[slot5.id]:Start()
		end
	end
end

slot0_0.RefreshRegularExchangeCount = function(slot0)
	if slot0.pool then
		slot0:UpdateRegularBuildPoolExchange(slot0.pool)
	end
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot0_1.quickCount = slot0_1._tf:Find("gallery/res_items/item")
	slot0_1.useItemTF = slot0_1.quickCount:Find("Text")
	slot0_1.freeCount = slot0_1._tf:Find("gallery/res_items/ticket")
	slot0_1.ticketTF = slot0_1.freeCount:Find("Text")
	slot0_1.patingTF = slot0_1._tf:Find("painting")
	slot0_1.poolContainer = slot0_1._tf:Find("gallery/toggle_bg/bg/toggles")
	slot1 = slot0_1.poolContainer
	slot0_1.newTpl = slot1:Find("new")
	slot0_1.newPoolTpls = {
		slot0_1.newTpl
	}
	slot1 = slot0_1.poolContainer
	slot0_1.specialTpl = slot1:Find("special")
	slot0_1.specialPoolTpls = {
		slot0_1.specialTpl
	}
	slot1 = slot0_1.poolContainer
	slot0_1.lightTpl = slot1:Find("light")
	slot0_1.lightPoolTpls = {
		slot0_1.lightTpl
	}
	slot1 = slot0_1.poolContainer
	slot0_1.heavyTpl = slot1:Find("heavy")
	slot0_1.heavyPoolTpls = {
		slot0_1.heavyTpl
	}
	slot0_1.maskContainer = slot0_1._tf:Find("gallery/mask")
	slot0_1.buildPoolExchangeTF = slot0_1._tf:Find("gallery/exchange_bg")
	slot0_1.buildPoolExchangeGetBtn = slot0_1.buildPoolExchangeTF:Find("get")
	slot0_1.buildPoolExchangeTxt = slot0_1.buildPoolExchangeTF:Find("Text"):GetComponent(typeof(Text))
	slot0_1.buildPoolExchangeGetBtnMark = slot0_1.buildPoolExchangeGetBtn:Find("mark")
	slot0_1.buildPoolExchangeGetTxt = slot0_1.buildPoolExchangeGetBtn:Find("Text"):GetComponent(typeof(Text))
	slot0_1.buildPoolExchangeName = slot0_1.buildPoolExchangeTF:Find("name"):GetComponent(typeof(Text))
	slot0_1.rtRegularExchange = slot0_1._tf:Find("gallery/exchange_ur_bg")

	setText(slot0_1.rtRegularExchange:Find("name/Text"), i18n("Normalbuild_URexchange_text1"))
	onButton(slot0_1, slot0_1.rtRegularExchange:Find("name/icon"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("Normalbuild_URexchange_help")
		})
	end, SFX_PANEL)
	setText(slot0_1.rtRegularExchange:Find("count/name"), i18n("Normalbuild_URexchange_text2") .. ":")
	setText(slot0_1.rtRegularExchange:Find("show/Text"), i18n("Normalbuild_URexchange_text3"))

	slot2 = slot0_1.rtRegularExchange

	setText(slot2:Find("get/Text"), i18n("Normalbuild_URexchange_text4"))

	slot3 = slot0_1.rtRegularExchange
	slot4 = slot3
	slot5 = "get"

	for slot4, slot5 in ipairs({
		slot0_1.rtRegularExchange:Find("show"),
		slot3.Find(slot4, slot5)
	}) do
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(BuildShipMediator.ON_BUILDPOOL_UR_EXCHANGE)
		end, SFX_PANEL)
	end

	slot0_1.tipSTxt = slot0_1._tf:Find("gallery/bg/type_intro/mask/title"):GetComponent("ScrollText")
	slot0_1.tipTime = slot0_1._tf:Find("gallery/bg/time_text")
	slot0_1.helpBtn = slot0_1._tf:Find("gallery/help_btn")
	slot0_1.testBtn = slot0_1._tf:Find("gallery/test_btn")
	slot0_1.prevArr = slot0_1._tf:Find("gallery/prev_arr")
	slot0_1.nextArr = slot0_1._tf:Find("gallery/next_arr")
	slot0_1.activityTimer = {}
	slot0_1.freeActTimer = {}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.quickCount, function ()
		slot0 = 61008

		shoppingBatch(slot0, {
			id = ShopConst.GetShopConfig(slot0).effect_args[1]
		}, 9, "build_ship_quickly_buy_stone")
	end)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = slot0_1.pool

		slot0_1.contextData.helpWindow:ExecuteAction("Show", slot0:getConfigTable(), nil, slot0:IsActivity())
	end, SFX_CANCEL)
end

slot0_0.Flush = function(slot0_1, slot1, slot2_1)
	local slot4, slot5, slot6, slot7, slot9, slot13, slot14, slot3_1
	slot3_1 = getProxy(ActivityProxy)
	slot0_1.pools = underscore.filter(slot1, function (slot0)
		local slot1
		slot1 = slot3_1:getBuildPoolActivity(slot0)

		return tobool(slot2_1) == (slot1 and slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD or false)
	end)

	if #slot0_1.pools > 4 then
		slot0_1:AdjustToggleContainer()
	end

	slot4 = {}
	slot5 = slot0_1:ActivePool()
	slot6 = BuildShipScene.buildShipActPoolId

	slot0_1:RemoveAllTimer()
	eachChild(slot0_1.poolContainer, function (slot0)
		setActive(slot0, false)
	end)

	for slot10, slot11_1 in ipairs(slot0_1.pools) do
		slot13 = slot0_1:GetPoolTpl(slot11_1:GetMark())

		setActive(slot13, true)

		if slot11_1:IsActivity() then
			slot0_1:AddActivityTimer(slot11_1)
		end

		slot14 = slot13:Find("frame")

		removeOnToggle(slot14)
		triggerToggle(slot14, false)
		onToggle(slot0_1, slot14, function (slot0)
			if slot0 then
				slot0_1:SwitchPool(slot11_1)
			end
		end, SFX_PANEL)

		slot4[slot11_1:GetPoolId()] = slot13
	end

	table.sort(slot0_1.pools, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:GetSortCode()
		slot3 = slot1:GetSortCode()

		if slot2 == slot3 then
			return slot1:GetPoolId() < slot0:GetPoolId()
		else
			return slot3 < slot2
		end
	end)

	for slot10, slot11 in ipairs(slot0_1.pools) do
		slot4[slot11:GetPoolId()]:SetAsFirstSibling()
	end

	slot7 = slot0_1:GetActivePool(slot5, slot6)
	slot9 = slot4[slot7:GetPoolId()]

	triggerToggle(slot9:Find("frame"), true)

	slot5, slot6 = nil
	slot0_1.contextData.projectName = nil

	scrollTo(slot0_1.poolContainer.parent, 0, 1)
	slot0_1:RefreshFreeBuildActivity()
	slot0_1:UpdateItem(slot0_1.contextData.itemVO.count)
	onNextTick(function ()
		slot0_1:UpdateArr(#slot0_1.pools)
	end)
end

slot1_0 = function(slot0)
	slot1 = _.select(slot0.pools, function (slot0)
		return slot0:GetMark() == BuildShipPool.BUILD_POOL_MARK_NEW
	end)

	table.sort(slot1, function (slot0, slot1)
		return slot0:GetPoolId() < slot1:GetPoolId()
	end)

	return slot1[1]
end

slot0_0.GetActivePool = function(slot0, slot1_1, slot2_1)
	local slot3, slot4
	if not slot1_1 then
		return nil
	end

	slot3 = nil

	if slot1_1 == BuildShipPool.BUILD_POOL_MARK_NEW then
		slot3 = _.detect(slot0.pools, function (slot0)
			return slot0:GetPoolId() == slot2_1
		end) or slot1_0(slot0)
	else
		slot4 = _.detect(slot0.pools, function (slot0)
			return slot0:GetMark() == slot1_1
		end)
		slot3 = slot4
	end

	return slot3 or slot0.pools[1]
end

slot0_0.AdjustToggleContainer = function(slot0)
	if not slot0.isInit then
		slot1 = slot0.poolContainer.parent

		SetParent(slot1, slot0.maskContainer)

		slot2 = 0.85
		slot1.localScale = Vector3(slot2, slot2, 1)
		slot1.sizeDelta = slot1.sizeDelta * (1 + 1 - slot2)
		slot4 = slot0.poolContainer:GetComponent(typeof(HorizontalLayoutGroup))
		slot4.padding.left = 60
		slot4.padding.right = 60
		slot4.padding.top = 0
		slot0.isInit = true
	end
end

slot0_0.UpdateArr = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1
	if slot1 <= 4 then
		setActive(slot0_1.prevArr, false)
		setActive(slot0_1.nextArr, false)

		return
	end

	slot2 = getBounds(slot0_1.maskContainer)
	slot3_1 = slot0_1.poolContainer
	slot3_1 = slot3_1:GetChild(0)
	slot4_1 = slot0_1.poolContainer
	slot4_1 = slot4_1:GetChild(slot0_1.poolContainer.childCount - 1)

	onScroll(slot0_1, slot0_1.poolContainer.parent, function (slot0)
		local slot1, slot2
		slot1 = getBounds(slot3_1)
		slot2 = getBounds(slot4_1)

		setActive(slot0_1.prevArr, slot0.x > 0.01)
		setActive(slot0_1.nextArr, slot0.x < 0.99)
	end)
	onButton(slot0_1, slot0_1.prevArr, function ()
		scrollTo(slot0_1.poolContainer.parent, 0, 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextArr, function ()
		scrollTo(slot0_1.poolContainer.parent, 1, 1)
	end, SFX_PANEL)
end

slot0_0.GetPoolTpl = function(slot0, slot1)
	local slot2
	assert(slot0[slot1 .. "PoolTpls"])

	slot2 = slot0[slot1 .. "PoolTpls"]

	if #slot2 <= 0 then
		slot3 = slot0[slot1 .. "Tpl"]
		slot5 = Object.Instantiate(slot3, slot0.poolContainer).transform

		slot5:SetSiblingIndex(slot3:GetSiblingIndex() + 1)

		return slot5
	else
		return table.remove(slot2, 1)
	end
end

slot0_0.ActivePool = function(slot0)
	local slot1, slot2, slot5, slot3_1
	slot1 = _.any(slot0.pools, function (slot0)
		return slot0:IsActivity()
	end)
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILD)

	if slot0.contextData.activity and slot0.contextData.activity > 0 then
		slot0.contextData.projectName = BuildShipPool.BUILD_POOL_MARK_NEW
		slot3_1 = getProxy(ActivityProxy):getActivityById(slot0.contextData.activity)

		if slot3_1 and not slot3_1:isEnd() then
			BuildShipScene.buildShipActPoolId = slot3_1:getConfig("config_id")
		end
	end

	slot3_1 = nil

	if slot0.contextData.projectName then
		slot3_1 = slot0.contextData.projectName
	elseif BuildShipScene.projectName then
		if BuildShipScene.projectName == BuildShipPool.BUILD_POOL_MARK_NEW and not slot1 then
			slot3_1 = BuildShipPool.BUILD_POOL_MARK_HEAVY
		else
			slot3_1 = BuildShipScene.projectName
		end
	elseif slot1 then
		slot3_1 = BuildShipPool.BUILD_POOL_MARK_NEW
	elseif slot2 and not slot2:isEnd() then
		local slot4_1
		slot4_1 = slot2:getConfig("config_client").id
		slot5 = _.detect(slot0.pools, function (slot0)
			return slot0.id == slot4_1
		end)
		slot3_1 = slot5 and slot5:GetMark() or BuildShipPool.BUILD_POOL_MARK_HEAVY
	else
		slot3_1 = slot0.contextData.projectName or BuildShipScene.projectName or BuildShipPool.BUILD_POOL_MARK_HEAVY
	end

	if not underscore.any(slot0.pools, function (slot0)
		return slot0:GetMark() == slot3_1
	end) then
		return slot0.pools[1]:GetMark()
	else
		return slot3_1
	end
end

slot0_0.UpdateItem = function(slot0, slot1)
	setText(slot0.useItemTF, slot1)
	Canvas.ForceUpdateCanvases()
end

slot0_0.UpdateTicket = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getBuildFreeActivityByBuildId(slot0_1.pool.id)

	if slot2 and not slot2:isEnd() then
		local slot3_1
		slot3_1 = Drop.New({
			type = DROP_TYPE_VITEM,
			id = slot2:getConfig("config_client")[1],
			count = slot2.data1
		})
		slot6 = slot0_1.freeCount
		slot7 = slot6

		setActive(slot6.Find(slot7, "tip"), slot2.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 259200 and slot3_1.count > 0)
		LoadImageSpriteAsync(slot3_1:getConfig("icon"), "", slot0_1.freeCount:Find("icon"))
		setText(slot0_1.ticketTF, slot2.data1)
		onButton(slot0_1, slot0_1.freeCount, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot3_1)
		end, SFX_PANEL)

		slot5 = slot0_1._tf:Find("gallery/item_bg/ticket")

		LoadImageSpriteAsync(slot3_1:getConfig("icon"), "", slot5:Find("icon"))
		setText(slot5:Find("name"), slot3_1:getConfig("name"))
		setText(slot5:Find("tip"), i18n("build_ticket_description"))
	end

	slot4 = slot1:getBuildPoolActivity(slot0_1.pool)
	slot3 = checkExist(slot4, {
		"getConfig",
		{
			"type"
		}
	}) == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD

	setText(slot0_1._tf:Find("gallery/prints/intro/text"), slot3 and i18n("newserver_build_tip") or i18n("build_pools_intro"))
	setActive(slot0_1.freeCount, tobool(slot2))
	setActive(slot0_1.quickCount, not slot3)

	slot0_1.useTicket = slot3 or slot2 and slot2.data1 > 0

	setActive(slot0_1._tf:Find("gallery/item_bg/item"), not slot0_1.useTicket)
	setActive(slot0_1._tf:Find("gallery/item_bg/gold"), not slot0_1.useTicket)
	setActive(slot0_1._tf:Find("gallery/item_bg/ticket"), slot0_1.useTicket)
end

slot0_0.SwitchPool = function(slot0_1, slot1_1)
	local slot3, slot4, slot7, slot8, slot11, slot14, slot2_1, slot6_1, slot15_1
	slot0_1.pool = slot1_1
	slot0_1.buildPainting = nil
	slot2_1 = getProxy(ActivityProxy)
	slot3 = slot2_1:getBuildPoolActivity(slot1_1)

	if PLATFORM_CODE == PLATFORM_CH and slot3 then
		slot0_1.buildPainting = slot3:getConfig("config_client").build_painting
	end

	setActive(slot0_1.tipTime, slot3 and slot3:isVariableTime())

	if isActive(slot0_1.tipTime) then
		slot4 = pg.TimeMgr.GetInstance()

		setText(slot0_1.tipTime, slot4:STimeDescC(slot3:getStartTime(), "%Y.%m.%d") .. " - " .. slot4:STimeDescC(slot3.stopTime, "%m.%d %H:%M"))
	end

	slot4 = slot1_1:GetMark()
	slot0_1._tf:Find("gallery/bg/type"):GetComponent(typeof(Image)).sprite = LoadSprite("ui/BuildShipUI_atlas", "sub_title_" .. slot4)
	slot6_1 = slot1_1:getConfigTable()
	slot7, slot8 = nil
	slot7 = (not slot1_1:IsActivity() or slot2_1:getBuildActivityCfgByID(slot6_1.id)) and slot2_1:getNoneActBuildActivityCfgByID(slot6_1.id)

	setText(slot0_1._tf:Find("gallery/bg/act_time"), slot1_1:IsActivity() and not slot1_1:IsNewServerBuild() and slot1_1:GetActivityTimeStr() or "")

	slot11 = LoadSprite(HXSet.HxPath(slot7 and slot7.bg or "loadingbg/bg_" .. slot6_1.icon))
	slot11 = slot7 and slot7.buildship_tip

	slot0_1.tipSTxt:SetText(slot11 and HXSet.hxLan(slot11) or i18n("buildship_" .. slot4 .. "_tip"))

	slot0_1._tf:Find("gallery/bg"):GetComponent(typeof(Image)).sprite = slot11
	slot14 = slot0_1._tf:Find("gallery/item_bg/gold/Text")

	setText(slot0_1._tf:Find("gallery/item_bg/item/Text"), slot6_1.number_1)
	setText(slot14, slot6_1.use_gold)
	slot0_1:UpdateBuildPoolExchange(slot1_1)
	slot0_1:UpdateRegularBuildPoolExchange(slot1_1)
	slot0_1:UpdateTicket()
	slot0_1:UpdateTestBtn(slot1_1)
	slot0_1:UpdateBuildPoolPaiting(slot1_1)

	slot15_1 = {}

	if slot1_1:getConfig("exchange_count") > 0 then
		table.insert(slot15_1, function (slot0_2)
			if getProxy(BuildShipProxy):getRegularExchangeCount() < pg.ship_data_create_exchange[REGULAR_BUILD_POOL_EXCHANGE_ID].exchange_request or PlayerPrefs.GetString("REGULAR_BUILD_MAX_TIP", "") == pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d") then
				slot0_2()
			else
				local slot1_2, slot2_2
				slot1_2 = pg.MsgboxMgr.GetInstance()

				slot2_2 = function(slot0)
					PlayerPrefs.SetString("REGULAR_BUILD_MAX_TIP", slot0 and pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d") or "")
				end

				slot1_2:ShowMsgBox({
					showStopRemind = true,
					content = i18n("Normalbuild_URexchange_warning3"),
					stopRamindContent = i18n("dont_remind_today"),
					onYes = function ()
						slot2_2(slot1_2.stopRemindToggle.isOn)
						slot0_2()
					end,
					onNo = function ()
						slot2_2(slot1_2.stopRemindToggle.isOn)
					end
				})
			end
		end)
	end

	onButton(slot0_1, slot0_1._tf:Find("gallery/start_btn"), function ()
		seriesAsync(slot15_1, function ()
			local slot0, slot1, slot2, slot3, slot4
			slot0 = slot0_1.useTicket and slot2_1:getBuildFreeActivityByBuildId(slot0_1.pool.id)
			slot0 = slot0 or nil

			if slot0_1.useTicket and (not slot0 or slot0:isEnd()) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot1 = slot0_1.contextData.msgbox
			slot2 = slot1
			slot1 = slot1.ExecuteAction
			slot3 = "Show"

			if slot0_1.useTicket then
				slot4 = {
					buildType = "ticket",
					itemVO = Item.New({
						id = slot0:getConfig("config_client")[1],
						count = slot0.data1
					}),
					buildPool = slot6_1,
					max = MAX_BUILD_WORK_COUNT - slot0_1.contextData.startCount
				}

				slot4.onConfirm = function(slot0)
					if slot1_1:IsActivity() then
						slot0_1:emit(BuildShipMediator.ACT_ON_BUILD, slot1_1:GetActivityId(), slot6_1.id, slot0, true)
					else
						slot0_1:emit(BuildShipMediator.ON_BUILD, slot6_1.id, slot0, true)
					end
				end

				if not slot4 then
					slot4 = {
						buildType = "base",
						player = slot0_1.contextData.player,
						itemVO = slot0_1.contextData.itemVO,
						buildPool = slot6_1,
						max = MAX_BUILD_WORK_COUNT - slot0_1.contextData.startCount,
						onConfirm = function (slot0)
							if slot1_1:IsActivity() then
								slot0_1:emit(BuildShipMediator.ACT_ON_BUILD, slot1_1:GetActivityId(), slot6_1.id, slot0)
							else
								slot0_1:emit(BuildShipMediator.ON_BUILD, slot6_1.id, slot0)
							end
						end
					}
				end
			end

			slot1(slot2, slot3, slot4)
		end)
	end, SFX_UI_BUILDING_STARTBUILDING)

	BuildShipScene.projectName = slot4

	if slot1_1:IsActivity() then
		BuildShipScene.buildShipActPoolId = slot1_1:GetPoolId()
	end
end

slot2_0 = function(slot0)
	local slot1, slot2
	if not slot0:IsActivity() then
		return false
	end

	slot2 = slot0:GetActivityId()
	slot1 = pg.ship_data_create_exchange[slot2]

	return slot1 and #slot1.exchange_ship_id > 0
end

slot0_0.UpdateBuildPoolPaiting = function(slot0_1, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = nil

	if HXSet.isHx() and CUSTOM_HX then
		slot2_1 = pg.ship_skin_template[900284].painting
	elseif slot0_1.buildPainting then
		slot2_1 = slot0_1.buildPainting
	elseif slot2_0(slot1) then
		slot4 = pg.ship_data_statistics[pg.ship_data_create_exchange[slot1:GetActivityId()].exchange_ship_id[1]]

		assert(slot4)

		slot2_1 = pg.ship_skin_template[slot4.skin_id].painting
	else
		slot2_1 = slot0_1.contextData.falgShip:getPainting()
	end

	if slot0_1.painting ~= slot2_1 then
		slot3 = function()
			slot0_1.painting = slot2_1

			slot0_1:Hx4Channel()
		end

		slot0_1:RevertHxChannel()

		if slot0_1.buildPainting then
			slot0_1._loader:GetPaintingPrefab({
				slot0_1.patingTF,
				slot2_1,
				"build",
				nil,
				"buildpainting/"
			}, true, slot3)
		else
			slot0_1._loader:GetPaintingPrefab({
				slot0_1.patingTF,
				slot2_1,
				"build"
			}, true, slot3)
		end
	end
end

slot3_0 = function(slot0)
	local slot1, slot2
	slot1 = slot0.patingTF:Find("fitter")

	if slot1.childCount <= 0 then
		return nil
	end

	slot2 = slot1:GetChild(0)

	if IsNil(slot2) then
		return nil
	end

	return slot2:Find("build_hx_ch" .. pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony())
end

slot0_0.Hx4Channel = function(slot0)
	local slot1
	slot1 = slot3_0(slot0)

	if not IsNil(slot1) then
		setActive(slot1, HXSet.isHx())
	end
end

slot0_0.RevertHxChannel = function(slot0)
	local slot1
	slot1 = slot3_0(slot0)

	if not IsNil(slot1) then
		setActive(slot1, false)
	end
end

slot0_0.UpdateBuildPoolExchange = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot6_1
	slot2, slot3, slot4 = nil
	slot5 = slot1:IsActivity()

	if slot5 then
		slot5 = slot1:GetActivityId()
		slot6_1 = pg.ship_data_create_exchange[slot5]

		if slot6_1 then
			slot2 = slot6_1.exchange_request
			slot3 = slot6_1.exchange_available_times
			slot4 = slot6_1.exchange_ship_id[1]
		end
	end

	if slot2 then
		slot5 = 0
		slot5 = slot2 > slot5 and slot3 and slot3 > 0
	end

	if slot5 then
		local slot10_1, slot12_1
		slot6_1 = slot1:GetActivity()
		slot7 = slot6_1.data1
		slot8 = slot6_1.data2
		slot9 = math.min(slot3, slot8 + 1) * slot2
		slot0_1.buildPoolExchangeTxt.text = i18n("build_count_tip") .. "<color=#FFDF48>" .. slot7 .. "</color>/" .. slot9
		slot10_1 = slot8 < slot3 and slot9 <= slot7

		setActive(slot0_1.buildPoolExchangeGetBtnMark, slot10_1)

		slot0_1.buildPoolExchangeGetTxt.text = slot8 .. "/" .. slot3
		slot0_1.buildPoolExchangeName.text = SwitchSpecialChar(pg.ship_data_statistics[slot4].name, true)
		slot12_1 = pg.ship_data_statistics[slot4].rarity

		eachChild(slot0_1.buildPoolExchangeTF:Find("bg"), function (slot0)
			setActive(slot0, slot0.name == tostring(slot12_1))
		end)
		onButton(slot0_1, slot0_1.buildPoolExchangeTF, function ()
			if slot10_1 then
				slot0_1:emit(BuildShipMediator.ON_BUILDPOOL_EXCHANGE, slot6_1.id)
			end
		end, SFX_PANEL)
		setGray(slot0_1.buildPoolExchangeGetBtn, not slot10_1, true)
		setButtonEnabled(slot0_1.buildPoolExchangeTF, slot10_1)
	else
		removeOnButton(slot0_1.buildPoolExchangeTF)
	end

	setActive(slot0_1.buildPoolExchangeTF, slot5)
end

slot0_0.UpdateRegularBuildPoolExchange = function(slot0, slot1)
	local slot3, slot4
	slot2 = slot1:getConfig("exchange_count") > 0

	setActive(slot0.rtRegularExchange, slot2)

	if slot2 then
		slot3 = getProxy(BuildShipProxy):getRegularExchangeCount()
		slot4 = pg.ship_data_create_exchange[REGULAR_BUILD_POOL_EXCHANGE_ID]

		setText(slot0.rtRegularExchange:Find("count/Text"), "<color=#FFDF48>" .. slot3 .. "</color>/" .. slot4.exchange_request)
		setActive(slot0.rtRegularExchange:Find("show"), slot3 < slot4.exchange_request)
		setActive(slot0.rtRegularExchange:Find("get"), slot4.exchange_request <= slot3)
	end
end

slot0_0.UpdateTestBtn = function(slot0_1, slot1)
	local slot2
	slot2 = false

	if PLATFORM_CODE ~= PLATFORM_JP and slot1:IsActivity() and not slot1:IsEnd() then
		local slot3_1
		slot3_1 = slot1:GetStageId()

		if slot3_1 then
			slot2 = true

			onButton(slot0_1, slot0_1.testBtn, function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("juese_tiyan"),
					onYes = function ()
						slot0_1:emit(BuildShipMediator.SIMULATION_BATTLE, slot3_1)
					end
				})
			end, SFX_PANEL)
		end
	end

	setActive(slot0_1.testBtn, slot2)
end

slot0_0.AddActivityTimer = function(slot0_1, slot1_1)
	local slot2
	slot0_1:RemoveActivityTimer(slot1_1)

	if slot1_1:IsActivity() then
		slot2 = slot1_1:GetActivity()

		assert(slot2)

		slot0_1.activityTimer[slot1_1.id] = Timer.New(function ()
			slot0_1:RemoveActivityTimer(slot1_1)
			slot0_1:emit(BuildShipMediator.ON_UPDATE_ACT)
		end, slot2.stopTime - pg.TimeMgr.GetInstance():GetServerTime(), 1)

		slot0_1.activityTimer[slot1_1.id]:Start()
	end
end

slot0_0.RemoveActivityTimer = function(slot0, slot1)
	if slot0.activityTimer[slot1.id] then
		slot0.activityTimer[slot1.id]:Stop()

		slot0.activityTimer[slot1.id] = nil
	end
end

slot0_0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.activityTimer) do
		slot5:Stop()
	end

	slot0.activityTimer = {}

	for slot4, slot5 in pairs(slot0.freeActTimer) do
		slot5:Stop()
	end

	slot0.freeActTimer = {}
end

slot0_0.ShowOrHide = function(slot0, slot1)
	if slot1 then
		slot0:Show()
	else
		slot0:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:RevertHxChannel()
	slot0:RemoveAllTimer()

	slot0.activityTimer = nil
end

return slot0_0
