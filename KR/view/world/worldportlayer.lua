local slot0_0
slot0_0 = class("WorldPortLayer", import("..base.BaseUI"))
slot0_0.Listeners = {
	onUpdateNGoods = "OnUpdateNGoods",
	onUpdateMoneyCount = "OnUpdateMoneyCount",
	onUpdateTasks = "OnUpdateTasks",
	onUpdateGoods = "OnUpdateGoods"
}
slot0_0.TitleName = {
	"text_gangkou",
	"text_operation",
	"text_supply"
}
slot0_0.PageMain = 0
slot0_0.PageTask = 1
slot0_0.PageShop = 2
slot0_0.PageDockyard = 3
slot0_0.PageNShop = 4
slot0_0.BlurPages = {
	[slot0_0.PageTask] = true,
	[slot0_0.PageShop] = true,
	[slot0_0.PageNShop] = true
}
slot0_0.optionsPath = {
	"blur_panel/adapt/top/title/option"
}

slot0_0.getUIName = function(slot0)
	return "WorldPortUI"
end

slot0_0.init = function(slot0_1)
	local slot1
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	slot0_1.rtBg = slot0_1._tf:Find("bg")
	slot0_1.rtEnterIcon = slot0_1.rtBg:Find("enter_icon")
	slot0_1.rtBgNShop = slot0_1._tf:Find("bg_2")
	slot0_1.rtBlurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.rtTasks = slot0_1.rtBlurPanel:Find("adapt/tasks")
	slot0_1.rtShop = slot0_1.rtBlurPanel:Find("adapt/shop")
	slot0_1.rtPainting = slot0_1.rtShop:Find("paint")
	slot0_1.btnPainting = slot0_1.rtShop:Find("paint_touch")

	setActive(slot0_1.btnPainting, false)

	slot0_1.rtChat = slot0_1.rtShop:Find("chat")

	setActive(slot0_1.rtChat, false)

	slot0_1.rtNShop = slot0_1.rtBlurPanel:Find("adapt/new_shop")
	slot0_1.containerPort = slot0_1.rtNShop:Find("frame/content/left")
	slot1 = slot0_1.containerPort
	slot0_1.tplPort = slot1:Find("port_tpl")
	slot0_1.poolTplPort = {
		slot0_1.tplPort
	}
	slot0_1.rtNGoodsContainer = slot0_1.rtNShop:Find("frame/content/right/page/view/content")
	slot0_1.rtNShopRes = slot0_1.rtNShop:Find("frame/content/right/page/title/res")
	slot1 = Drop.New({
		type = DROP_TYPE_WORLD_ITEM,
		id = WorldItem.PortMoneyId
	})

	GetImageSpriteFromAtlasAsync(slot1:getIcon(), "", slot0_1.rtNShopRes:Find("icon/Image"), false)
	setText(slot0_1.rtNShopRes:Find("icon/name"), slot1:getName())

	slot0_1.btnPurchase = slot0_1.rtNShop:Find("frame/content/purchase/btnPurchase")
	slot0_1.btnCancel = slot0_1.rtNShop:Find("frame/content/purchase/mode/btnCancel")
	slot0_1.shopPurchase = WorldShopPurchase.New(slot0_1, slot0_1.rtNShop:Find("frame/content/purchase"))
	slot0_1.rtTop = slot0_1.rtBlurPanel:Find("adapt/top")
	slot0_1.btnBack = slot0_1.rtTop:Find("title/back_button")
	slot0_1.rtTopTitle = slot0_1.rtTop:Find("title")
	slot0_1.rtImageTitle = slot0_1.rtTopTitle:Find("print/title")
	slot0_1.rtImageTitleTask = slot0_1.rtTopTitle:Find("print/title_task")
	slot0_1.rtImageTitleShop = slot0_1.rtTopTitle:Find("print/title_shop")
	slot0_1.rtTopLeft = slot0_1.rtTop:Find("left_stage")
	slot0_1.rtTopRight = slot0_1.rtTop:Find("right_stage")
	slot0_1.wsWorldInfo = WSWorldInfo.New()
	slot0_1.wsWorldInfo.transform = slot0_1.rtTopRight:Find("display_panel/world_info")

	slot0_1.wsWorldInfo:Setup()
	setText(slot0_1.rtTopRight:Find("display_panel/title/title"), i18n("world_map_title_tips"))
	setText(slot0_1.rtTopRight:Find("display_panel/title/title_en"), i18n("world_map_title_tips_en"))
	setText(slot0_1.wsWorldInfo.transform:Find("power/bg/Word"), i18n("world_total_power"))
	setText(slot0_1.wsWorldInfo.transform:Find("explore/mileage/Text"), i18n("world_mileage"))
	setText(slot0_1.wsWorldInfo.transform:Find("explore/pressing/Text"), i18n("world_pressing"))

	slot0_1.rtTopBottom = slot0_1.rtTop:Find("bottom_stage")
	slot0_1.btnOperation = slot0_1.rtTopBottom:Find("btn/operation")
	slot0_1.btnSupply = slot0_1.rtTopBottom:Find("btn/supply")
	slot0_1.btnDockyard = slot0_1.rtTopBottom:Find("btn/dockyard")
	slot0_1.resPanel = WorldResource.New(slot0_1.rtTop:Find("title/resources"), slot0_1.event)

	slot0_1.resPanel:ExecuteAction("Show")

	slot0_1.rtTaskWindow = slot0_1._tf:Find("task_window")
	slot0_1.wsTasks = {}
	slot0_1.wsGoods = {}
	slot0_1.page = -1
	slot0_1.dirtyFlags = {}
	slot0_1.cdTF = slot0_1.rtShop:Find("timer_bg")
	slot0_1.emptyTF = slot0_1.rtShop:Find("frame/scrollview/empty")
	slot0_1.refreshBtn = slot0_1.rtShop:Find("refresh_btn")

	setActive(slot0_1.refreshBtn, false)

	slot0_1.glitchArtMaterial = slot0_1._tf:Find("resource/material1"):GetComponent(typeof(Image)).material
	slot0_1.singleWindow = OriginShopSingleWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.multiWindow = OriginShopMultiWindow.New(slot0_1._tf, slot0_1.event)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.isTweening then
			return
		end

		if slot0_1.port:IsTempPort() or slot0_1.page == slot0_0.PageMain then
			slot0_1:EaseOutUI(function ()
				slot0_1:closeView()
			end)
		else
			slot0_1:SetPage(slot0_0.PageMain)
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnOperation, function ()
		slot0_1:SetPage(slot0_0.PageTask)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnSupply, function ()
		if nowWorld():UsePortNShop() then
			slot0_1:SetPage(slot0_0.PageNShop)
		else
			slot0_1:SetPage(slot0_0.PageShop)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnDockyard, function ()
		slot0_1:emit(WorldPortMediator.OnOpenBay)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnPurchase, function ()
		slot0_1.shopPurchase:setShop(slot0_1.nGoodsPortDic[slot0_1.nShopPortId])
		slot0_1.shopPurchase:Switch()
	end)
	slot0_1:UpdatePainting(slot0_1:GetPaintingInfo())
	slot0_1:UpdateTaskTip()
	slot0_1:UpdateCDTip()
	slot0_1:UpdateNShopTip()

	if slot0_1.port:IsTempPort() then
		slot0_1.contextData.page = WorldPortLayer.PageShop
	elseif slot0_1.contextData.page == WorldPortLayer.PageDockyard then
		slot0_1.contextData.page = nil
	end

	slot0_1:SetPage(slot0_1.contextData.page or WorldPortLayer.PageMain)
	slot0_1:EaseInUI()
end

slot0_0.updateShopGoodList = function(slot0)
	slot0:UpdateNShopGoods(slot0.nShopPortId or slot0.port.id)
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.btnBack)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0:RecyclePainting(slot0.rtPainting)
	slot0.singleWindow:Destroy()
	slot0.multiWindow:Destroy()

	slot0.contextData.isEnter = true

	if slot0_0.BlurPages[slot0.page] then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtBlurPanel, slot0._tf)
	end

	slot0:CancelUITween()
	slot0:DisposeTopUI()
	slot0:DisposeTasks()
	slot0:DisposeGoods()
	slot0.atlas:RemoveListener(WorldAtlas.EventUpdateNGoodsCount, slot0.onUpdateNGoods)

	slot0.atlas = nil

	slot0.port:RemoveListener(WorldMapPort.EventUpdateTaskIds, slot0.onUpdateTasks)
	slot0.port:RemoveListener(WorldMapPort.EventUpdateGoods, slot0.onUpdateGoods)

	slot0.port = nil

	slot0.resPanel:Destroy()

	slot0.resPanel = nil

	slot0.refreshTimer:Stop()

	slot0.refreshTimer = nil

	slot0.inventory:RemoveListener(WorldInventoryProxy.EventUpdateItem, slot0.onUpdateMoneyCount)

	slot0.inventory = nil

	slot0.taskProxy:RemoveListener(WorldTaskProxy.EventUpdateTask, slot0.onUpdateTasks)

	slot0.taskProxy = nil

	slot0.wsWorldInfo:Dispose()

	slot0.wsWorldInfo = nil
end

slot0_0.GetPaintingInfo = function(slot0)
	if slot0.port:IsTempPort() then
		return "mingshi", false
	else
		return "tbniang", true
	end
end

slot0_0.UpdatePainting = function(slot0, slot1, slot2)
	slot0.paintingName = slot1

	slot0._loader:GetPaintingPrefab({
		slot0.rtPainting,
		slot1,
		"chuanwu"
	}, false, nil)

	if slot2 then
		slot0:AddGlitchArtEffectForPating(slot0.rtPainting)
	end
end

slot0_0.AddGlitchArtEffectForPating = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot7.material = slot0.glitchArtMaterial
	end
end

slot0_0.RecyclePainting = function(slot0, slot1)
	local slot3, slot4
	if slot1:Find("fitter").childCount > 0 then
		for slot6, slot7 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
			slot8 = Color.white

			if slot7.material ~= slot7.defaultGraphicMaterial then
				slot7.material = slot7.defaultGraphicMaterial

				slot7.material:SetColor("_Color", slot8)
			end
		end

		setGray(slot1, false, true)

		slot3 = slot1:Find("fitter"):GetChild(0)

		slot0._loader:RemoveInst(slot1)

		slot4 = slot3:Find("temp_mask")

		if slot4 then
			Destroy(slot4)
		end
	end
end

slot0_0.DisplayTopUI = function(slot0, slot1)
	setActive(slot0.rtImageTitle, slot1 == slot0_0.PageMain)
	setActive(slot0.rtImageTitleTask, slot1 == slot0_0.PageTask)
	setActive(slot0.rtImageTitleShop, slot1 == slot0_0.PageShop or slot1 == slot0_0.PageNShop)
	setActive(slot0.rtTopLeft, slot1 ~= slot0_0.PageNShop)
	setActive(slot0.rtTopRight, slot1 == slot0_0.PageMain)
	setActive(slot0.rtTopBottom, slot1 == slot0_0.PageMain)
	setActive(slot0.rtBg, slot1 ~= slot0_0.PageNShop)
	setActive(slot0.rtBgNShop, slot1 == slot0_0.PageNShop)
end

slot0_0.DisposeTopUI = function(slot0)
	slot0.wsPortLeft:Dispose()
end

slot0_0.NewPortLeft = function(slot0)
	slot1 = WSPortLeft.New()
	slot1.transform = slot0.rtTopLeft

	slot1:Setup()
	slot1:UpdateMap(nowWorld():GetActiveMap())

	return slot1
end

slot0_0.EnterPortAnim = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.rtEnterIcon:GetComponent(typeof(DftAniEvent))

	if slot2 then
		slot2:SetTriggerEvent(function (slot0)
			slot1_1()
		end)
		slot2:SetEndEvent(function (slot0)
			setActive(slot0_1.rtEnterIcon, false)
		end)
	end

	setActive(slot0_1.rtEnterIcon, true)
end

slot0_0.EaseInUI = function(slot0_1, slot1_1)
	local slot2
	slot0_1.isTweening = true
	slot2 = {}

	slot0_1:CancelUITween()

	if #slot0_1.enterIcon > 0 and not slot0_1.contextData.isEnter then
		table.insert(slot2, function (slot0_2)
			local slot1
			setActive(slot0_1.rtTop, false)

			slot1 = slot0_1

			slot1:EnterPortAnim(function ()
				setActive(slot0_1.rtTop, true)

				return slot0_2()
			end)
		end)
	else
		setActive(slot0_1.rtEnterIcon, false)
	end

	seriesAsync(slot2, function ()
		local slot0
		setAnchoredPosition(slot0_1.rtTopLeft, {
			x = -slot0_1.rtTopLeft.rect.width
		})
		setAnchoredPosition(slot0_1.rtTopRight, {
			x = slot0_1.rtTopRight.rect.width
		})
		setAnchoredPosition(slot0_1.rtTopTitle, {
			y = slot0_1.rtTopTitle.rect.height
		})
		setAnchoredPosition(slot0_1.rtTopBottom, {
			y = -slot0_1.rtTopRight.rect.height
		})

		slot0 = LeanTween.moveX(slot0_1.rtTopLeft, 0, WorldConst.UIEaseDuration)

		slot0:setEase(LeanTweenType.easeOutSine)

		slot0 = LeanTween.moveX(slot0_1.rtTopRight, 0, WorldConst.UIEaseDuration)

		slot0:setEase(LeanTweenType.easeOutSine)

		slot0 = LeanTween.moveY(slot0_1.rtTopTitle, 0, WorldConst.UIEaseDuration)

		slot0:setEase(LeanTweenType.easeOutSine)

		slot0 = LeanTween.moveY(slot0_1.rtTopBottom, 0, WorldConst.UIEaseDuration)
		slot0 = slot0:setEase(LeanTweenType.easeOutSine)

		slot0:setOnComplete(System.Action(function ()
			slot0_1.isTweening = false

			return existCall(slot1_1)
		end))
	end)
end

slot0_0.EaseOutUI = function(slot0_1, slot1_1)
	local slot2
	slot0_1:CancelUITween()

	slot2 = LeanTween.moveX(slot0_1.rtTopLeft, -slot0_1.rtTopLeft.rect.width, WorldConst.UIEaseDuration)

	slot2:setEase(LeanTweenType.easeOutSine)

	slot2 = LeanTween.moveX(slot0_1.rtTopRight, slot0_1.rtTopRight.rect.width, WorldConst.UIEaseDuration)

	slot2:setEase(LeanTweenType.easeOutSine)

	slot2 = LeanTween.moveY(slot0_1.rtTopTitle, slot0_1.rtTopTitle.rect.height, WorldConst.UIEaseDuration)

	slot2:setEase(LeanTweenType.easeOutSine)

	slot2 = LeanTween.moveY(slot0_1.rtTopBottom, -slot0_1.rtTopRight.rect.height, WorldConst.UIEaseDuration)
	slot2 = slot2:setEase(LeanTweenType.easeOutSine)

	slot2:setOnComplete(System.Action(function ()
		slot0_1.isTweening = false

		return existCall(slot1_1)
	end))
end

slot0_0.CancelUITween = function(slot0)
	LeanTween.cancel(go(slot0.rtTopTitle))
	LeanTween.cancel(go(slot0.rtTopLeft))
	LeanTween.cancel(go(slot0.rtTopRight))
	LeanTween.cancel(go(slot0.rtTopBottom))
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0.resPanel:ActionInvoke("setPlayer", slot1)
end

slot0_0.SetAtlas = function(slot0, slot1)
	local slot7
	slot0.atlas = slot1
	slot5 = slot0.onUpdateNGoods

	slot0.atlas:AddListener(WorldAtlas.EventUpdateNGoodsCount, slot5)

	slot0.nGoodsDic = {}
	slot0.nGoodsPortDic = {}

	for slot5, slot6 in pairs(slot1.nShopGoodsDic) do
		slot0.nGoodsDic[slot5] = Goods.Create({
			id = slot5,
			count = slot6
		}, Goods.TYPE_WORLD_NSHOP)
		slot7 = slot0.nGoodsDic[slot5]:getConfig("port_id")
		slot0.nGoodsPortDic[slot7] = slot0.nGoodsPortDic[slot7] or {}

		table.insert(slot0.nGoodsPortDic[slot7], slot0.nGoodsDic[slot5])
	end

	for slot5, slot6 in pairs(slot0.nGoodsPortDic) do
		table.sort(slot6, CompareFuncs({
			function (slot0)
				return -slot0:getConfig("priority")
			end,
			function (slot0)
				return slot0.id
			end
		}))
	end
end

slot0_0.SetPort = function(slot0_1, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = nowWorld()
	slot0_1.port = slot1

	slot0_1.port:AddListener(WorldMapPort.EventUpdateTaskIds, slot0_1.onUpdateTasks)
	slot0_1.port:AddListener(WorldMapPort.EventUpdateGoods, slot0_1.onUpdateGoods)
	slot0_1:SetBg(slot0_1.port.id)

	slot0_1.refreshTimer = Timer.New(function ()
		if slot0_1.port:IsValid() then
			slot0_1:UpdateRefreshTime(slot0_1.port.expiredTime - pg.TimeMgr.GetInstance():GetServerTime())
		else
			slot0_1:emit(WorldPortMediator.OnReqPort, slot2_1:GetActiveMap().id)
		end
	end, 1, -1)

	slot0_1.refreshTimer:Start()
	slot0_1.refreshTimer.func()

	slot3 = slot2_1:GetActiveMap():GetFleet()
	slot0_1.wsPortLeft = slot0_1:NewPortLeft()
	slot4 = slot0_1.port:GetRealm()

	setActive(slot0_1.btnOperation, slot4 == 0 or slot4 == slot2_1:GetRealm())
	setActive(slot0_1.btnDockyard, slot4 == 0 or slot4 == slot2_1:GetRealm())
	setActive(slot0_1.btnSupply, slot0_1.nGoodsPortDic[slot1.id])
	setActive(slot0_1.resPanel._tf, slot2_1:IsSystemOpen(WorldConst.SystemResource))

	slot0_1.inventory = slot2_1:GetInventoryProxy()

	slot0_1.inventory:AddListener(WorldInventoryProxy.EventUpdateItem, slot0_1.onUpdateMoneyCount)
	slot0_1:OnUpdateMoneyCount()

	slot0_1.taskProxy = slot2_1:GetTaskProxy()

	slot0_1.taskProxy:AddListener(WorldTaskProxy.EventUpdateTask, slot0_1.onUpdateTasks)
end

slot0_0.SetBg = function(slot0, slot1)
	slot0.portBg = pg.world_port_data[slot1].port_bg

	setImageAlpha(slot0.rtBg, #slot0.portBg > 0 and 1 or 0)

	if #slot0.portBg > 0 then
		GetImageSpriteFromAtlasAsync("world/port/" .. slot0.portBg, "", slot0.rtBg)
	end

	slot0.enterIcon = pg.world_port_data[slot1].port_entrance_icon

	setActive(slot0.rtEnterIcon, #slot0.enterIcon > 0)

	if #slot0.enterIcon > 0 then
		GetImageSpriteFromAtlasAsync("world/porttitle/" .. slot0.enterIcon, "", slot0.rtEnterIcon, false)
	end

	GetImageSpriteFromAtlasAsync("world/portword/" .. slot0.portBg, "", slot0.rtImageTitle, true)
	GetImageSpriteFromAtlasAsync("world/portword/" .. slot0.portBg .. "_en", "", slot0.rtImageTitle:Find("Image"), true)
end

slot0_0.OnUpdateTasks = function(slot0)
	slot0:UpdateTaskTip()
	slot0:SetPageDirty(slot0_0.PageTask)

	if slot0.page == slot0_0.PageTask then
		slot0:UpdateTasks()
	end
end

slot0_0.OnUpdateGoods = function(slot0)
	slot0:UpdateCDTip()
	slot0:SetPageDirty(slot0_0.PageShop)

	if slot0.page == slot0_0.PageShop then
		slot0:UpdateGoods()
	end
end

slot0_0.OnUpdateNGoods = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6
	if slot0.page == slot0_0.PageNShop then
		slot5 = slot0.nGoodsDic[slot3]
		slot5.buyCount = slot4
		slot6 = slot0.rtNGoodsDic[slot3]

		setText(slot6:Find("count_contain/count"), slot5:GetPurchasableCnt() .. "/" .. slot5:GetLimitGoodCount())
		setActive(slot6:Find("mask"), not slot5:canPurchase())
		setActive(slot6:Find("new"), false)

		if slot0.shopPurchase:IsOn() then
			slot0.shopPurchase:Switch()
		end
	else
		slot0:SetPageDirty(slot0_0.PageNShop)
	end
end

slot0_0.SetPage = function(slot0, slot1)
	if slot0.page ~= slot1 then
		if slot0_0.BlurPages[slot0.page or 0] ~= slot0_0.BlurPages[slot1] then
			if slot0_0.BlurPages[slot1] then
				pg.UIMgr.GetInstance():BlurPanel(slot0.rtBlurPanel)
			else
				pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtBlurPanel, slot0._tf)
			end
		end

		if slot1 == slot0_0.PageShop and slot0.paintingName == "buzhihuo_shop" then
			slot0:showRandomShipWord(pg.navalacademy_shoppingstreet_template[1].words_enter, true, "enter")
		end

		slot0.page = slot1

		slot0:UpdatePage()

		slot0.contextData.page = slot1
	end
end

slot0_0.SetPageDirty = function(slot0, slot1)
	slot0.dirtyFlags[slot1] = true
end

slot0_0.IsPageDirty = function(slot0, slot1)
	return slot0.dirtyFlags[slot1] == true or slot0.dirtyFlags[slot1] == nil
end

slot0_0.UpdatePage = function(slot0)
	local slot1
	slot1 = slot0.page

	if slot0.shopPurchase and slot0.shopPurchase:IsOn() and slot1 ~= slot0_0.PageNShop then
		slot0.shopPurchase:Switch()
	end

	slot0:DisplayTopUI(slot1)
	setActive(slot0.rtTasks, slot1 == slot0_0.PageTask)
	setActive(slot0.rtShop, slot1 == slot0_0.PageShop)
	setActive(slot0.rtNShop, slot1 == slot0_0.PageNShop)

	if slot0:IsPageDirty(slot1) then
		if slot1 == slot0_0.PageTask then
			slot0:UpdateTasks()
		elseif slot1 == slot0_0.PageShop then
			slot0:UpdateGoods()
		elseif slot1 == slot0_0.PageNShop then
			slot0:UpdateNShopPorts()
		end
	end
end

slot0_0.UpdateTasks = function(slot0_1)
	local slot1, slot2, slot3_1
	slot0_1.dirtyFlags[slot0_0.PageTask] = false
	slot1 = slot0_1.rtTasks:Find("frame/viewport/content")
	slot2 = slot1:GetChild(0)
	slot3_1 = _.map(slot0_1.port.taskIds, function (slot0)
		return WorldTask.New({
			id = slot0
		})
	end)

	table.sort(slot3_1, CompareFuncs(WorldTask.sortDic))
	UIItemList.StaticAlign(slot1, slot2, #slot3_1, function (slot0, slot1, slot2)
		local slot3, slot5
		slot3 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot4_2 = slot3_1[slot3]
			slot0_1.wsTasks[slot3] = slot0_1.wsTasks[slot3] or WSPortTask.New(slot2)
			slot5 = slot0_1.wsTasks[slot3]

			slot5:Setup(slot4_2)
			onButton(slot0_1, slot5.btnInactive, function ()
				slot0_1:emit(WorldPortMediator.OnAccepetTask, slot4_2, slot0_1.port.id)
			end, SFX_PANEL)
			onButton(slot0_1, slot5.btnOnGoing, function ()
				slot0_1:showTaskWindow(slot4_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot5.btnFinished, function ()
				slot0_1:emit(WorldPortMediator.OnSubmitTask, slot4_2)
			end, SFX_PANEL)

			slot5.onDrop = function(slot0)
				slot0_1:emit(slot0_0.ON_DROP, slot0)
			end
		end
	end)
	setActive(slot0_1.rtTasks:Find("frame/empty"), #slot3_1 == 0)
end

slot0_0.DisposeTasks = function(slot0)
	_.each(slot0.wsTasks, function (slot0)
		slot0:Dispose()
	end)

	slot0.wsTasks = {}
end

slot0_0.UpdateGoods = function(slot0_1)
	local slot1, slot2, slot3_1
	slot0_1.dirtyFlags[slot0_0.PageShop] = false
	slot1 = slot0_1.rtShop
	slot1 = slot1:Find("frame/scrollview/view")
	slot2 = slot1:GetChild(0)
	slot3_1 = underscore.to_array(slot0_1.port.goods)

	table.sort(slot3_1, CompareFuncs({
		function (slot0)
			return -slot0.config.priority
		end,
		function (slot0)
			return slot0.id
		end
	}))
	UIItemList.StaticAlign(slot1, slot2, #slot3_1, function (slot0, slot1, slot2)
		local slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1]
			slot0_1.wsGoods[slot1] = slot0_1.wsGoods[slot1] or WSPortGoods.New(slot2)
			slot4 = slot0_1.wsGoods[slot1]

			slot4:Setup(slot3_2)
			onButton(slot0_1, slot4.transform, function ()
				local slot0
				if slot3_2.count > 0 then
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						yesText = "text_buy",
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = slot3_2.item,
						onYes = function ()
							slot0_1:emit(WorldPortMediator.OnBuyGoods, slot3_2)
						end
					})
				end
			end, SFX_PANEL)
		end
	end)
end

slot0_0.DisposeGoods = function(slot0)
	_.each(slot0.wsGoods, function (slot0)
		slot0:Dispose()
	end)

	slot0.wsGoods = {}
end

slot0_0.UpdateNShopPorts = function(slot0_1)
	local slot1
	slot0_1.dirtyFlags[slot0_0.PageNShop] = false
	slot1 = underscore.keys(slot0_1.nGoodsPortDic)

	table.sort(slot1)

	for slot5, slot6_1 in ipairs(slot1) do
		local slot7_1
		if not slot0_1.poolTplPort[slot5] then
			table.insert(slot0_1.poolTplPort, cloneTplTo(slot0_1.tplPort, slot0_1.containerPort))
		end

		slot7_1 = slot0_1.poolTplPort[slot5]

		setText(slot7_1:Find("Text"), pg.world_port_data[slot6_1].name)
		setActive(slot7_1:Find("tip"), slot0_1.atlas.markPortDic.newGoods[slot6_1])
		onToggle(slot0_1, slot7_1, function (slot0)
			if slot0 then
				if slot0_1.nShopPortId == slot6_1 then
					return
				end

				setActive(slot7_1:Find("tip"), false)
				slot0_1.atlas:UpdatePortMarkNShop(slot6_1, false)
				slot0_1:UpdateNShopTip()
				slot0_1:UpdateNShopGoods(slot6_1)
				slot0_1.shopPurchase:setShop(slot0_1.nGoodsPortDic[slot0_1.nShopPortId])
				slot0_1.shopPurchase:Reset()
			end
		end, SFX_PANEL)
		triggerToggle(slot7_1, slot6_1 == slot0_1.port.id)
	end
end

slot0_0.UpdateNShopGoods = function(slot0_1, slot1)
	local slot10, slot2_1, slot3_1, slot4_1, slot5_1
	slot0_1.nShopPortId = slot1
	slot2_1 = slot0_1.atlas:GetPressingUnlockCount()
	slot3_1 = slot0_1.atlas:GetPressingUnlockRecordCount(slot1)
	slot4_1 = {}

	for slot8, slot9 in ipairs(slot0_1.nGoodsPortDic[slot1]) do
		slot10 = slot9:getConfig("unlock_num")
		slot4_1[slot10] = slot4_1[slot10] or {}

		table.insert(slot4_1[slot10], slot9)
	end

	slot0_1.rtNGoodsDic = {}
	slot5_1 = underscore.keys(slot4_1)

	table.sort(slot5_1)
	UIItemList.StaticAlign(slot0_1.rtNGoodsContainer, slot0_1.rtNGoodsContainer:Find("group"), #slot5_1, function (slot0, slot1, slot2)
		local slot4
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot5_1[slot1]

			setActive(slot2:Find("title"), slot1 > 1)
			setText(slot2:Find("title/other/Text"), i18n("world_instruction_port_goods_locked"))
			setText(slot2:Find("title/other/progress"), math.min(slot2_1, slot3_2) .. "/" .. slot3_2)

			slot4 = slot2:Find("container")

			UIItemList.StaticAlign(slot4, slot4:Find("item_tpl"), #slot4_1[slot3_2], function (slot0, slot1, slot2_3)
				local slot4, slot5, slot6
				slot1 = slot1 + 1

				if slot0 == UIItemList.EventUpdate then
					local slot3_3
					slot3_3 = slot4_1[slot3_2][slot1]
					slot0_1.rtNGoodsDic[slot3_3.id] = slot2_3
					slot4 = slot3_3:getDropInfo()

					updateDrop(slot2_3:Find("IconTpl"), slot4)
					setText(slot2_3:Find("name_mask/name"), shortenString(slot4:getConfig("name"), 6))

					slot5 = slot3_3:GetPriceInfo()

					GetImageSpriteFromAtlasAsync(slot5:getIcon(), "", slot2_3:Find("consume/contain/icon"), false)
					setText(slot2_3:Find("consume/contain/Text"), slot5.count)
					setText(slot2_3:Find("count_contain/count"), slot3_3:GetPurchasableCnt() .. "/" .. slot3_3:GetLimitGoodCount())
					setText(slot2_3:Find("count_contain/label"), i18n("activity_shop_exchange_count"))
					setText(slot2_3:Find("mask/tag/sellout_tag"), i18n("word_sell_out"))
					setActive(slot2_3:Find("mask"), not slot3_3:canPurchase())
					setText(slot2_3:Find("lock/Image/Text"), i18n("word_sell_lock"))
					setActive(slot2_3:Find("lock"), slot2_1 < slot3_2)
					setActive(slot2_3:Find("new"), slot3_3.buyCount == 0 and slot3_1 < slot3_2 and slot3_2 <= slot2_1)

					slot6 = slot0_1.shopPurchase:isInShoppingCart(slot3_3.id)

					setActive(slot2_3:Find("select"), slot3_2 <= slot2_1 and slot0_1.shopPurchase:IsOn())
					setActive(slot2_3:Find("select/on"), slot6)
					onButton(slot0_1, slot2_3, function ()
						local slot0
						if slot0_1.shopPurchase:IsOn() then
							slot0_1.shopPurchase:updateShoppingCart(slot3_3, function ()
								local slot0
								slot0 = slot0_1.shopPurchase:isInShoppingCart(slot3_3.id)

								setActive(slot2_3:Find("select/on"), slot0)

								if slot0 then
									setText(slot2_3:Find("count_contain/count"), string.format("%d/%d", slot0_1.shopPurchase:getGoodBuyCount(slot3_3.id), slot3_3:GetPurchasableCnt()))
									setText(slot2_3:Find("count_contain/label"), i18n("world_shop_purchase_count"))
								else
									setText(slot2_3:Find("count_contain/count"), slot3_3:GetPurchasableCnt() .. "/" .. slot3_3:GetLimitGoodCount())
									setText(slot2_3:Find("count_contain/label"), i18n("activity_shop_exchange_count"))
								end
							end)

							return
						end

						slot0 = slot3_3:GetLimitGoodCount() > 1 and slot0_1.multiWindow
						slot0 = slot0 or slot0_1.singleWindow

						slot0:ExecuteAction("Open", slot3_3, function (slot0, slot1)
							slot0_1:emit(WorldPortMediator.OnBuyNShopGoods, {
								[slot0.id] = {
									vo = slot0,
									buyCount = slot1
								}
							})
						end)
					end, SFX_PANEL)
				end
			end)
		end
	end)
	slot0_1.atlas:SetPressingUnlockRecordCount(slot1, slot2_1)
end

slot0_0.OnUpdateMoneyCount = function(slot0, slot1, slot2, slot3)
	if not slot1 or slot3.id == WorldItem.PortMoneyId then
		slot4 = slot0.inventory:GetItemCount(WorldItem.PortMoneyId)

		setText(slot0.rtShop:Find("quick_count/value"), slot4)
		setText(slot0.rtNShopRes:Find("Text"), slot4)
	end
end

slot0_0.UpdateRefreshTime = function(slot0, slot1)
	setText(slot0.cdTF:Find("Text"), pg.TimeMgr.GetInstance():DescCDTime(slot1))
end

slot0_0.UpdateCDTip = function(slot0)
	setActive(slot0.cdTF, #slot0.port.goods > 0 and not slot0.port:IsTempPort())
	setActive(slot0.emptyTF, #slot0.port.goods == 0)

	if not nowWorld():UsePortNShop() then
		setActive(slot0.btnSupply:Find("new"), nowWorld():GetAtlas().markPortDic.goods[slot0.port.id])
	end
end

slot0_0.UpdateTaskTip = function(slot0)
	setActive(slot0.btnOperation:Find("new"), false)
end

slot0_0.UpdateNShopTip = function(slot0)
	if nowWorld():UsePortNShop() then
		setActive(slot0.btnSupply:Find("new"), slot0.atlas:GetAnyPortMarkNShop())
	end
end

slot0_0.showTaskWindow = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot13
	slot2 = slot1_1.config.rare_task_icon
	slot3 = slot0_1.rtTaskWindow:Find("main_window/left_panel")

	setActive(slot3:Find("bg"), slot1_1:IsSpecialType())

	if #slot2 > 0 then
		GetImageSpriteFromAtlasAsync("shipyardicon/" .. slot2, "", slot3:Find("card"), true)
	else
		GetImageSpriteFromAtlasAsync("ui/worldportui_atlas", "nobody", slot3:Find("card"), true)
	end

	slot4 = slot0_1.rtTaskWindow:Find("main_window/right_panel")

	setText(slot4:Find("title/Text"), slot1_1.config.name)
	setText(slot4:Find("content/desc"), slot1_1.config.rare_task_text)
	setText(slot4:Find("content/slider_progress/Text"), slot1_1:getProgress() .. "/" .. slot1_1:getMaxProgress())
	setSlider(slot4:Find("content/slider"), 0, slot1_1:getMaxProgress(), slot1_1:getProgress())

	slot5 = slot4:Find("content/item_tpl")
	slot6 = slot4:Find("content/award_bg/panel/content")
	slot7 = slot1_1.config.show

	removeAllChildren(slot6)

	for slot11, slot12 in ipairs(slot7) do
		local slot14_1
		slot13 = cloneTplTo(slot5, slot6)
		slot14_1 = {
			type = slot12[1],
			id = slot12[2],
			count = slot12[3]
		}

		updateDrop(slot13, slot14_1)
		onButton(slot0_1, slot13, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot14_1)
		end, SFX_PANEL)
		setActive(slot13, true)
	end

	setActive(slot5, false)
	setActive(slot4:Find("content/award_bg/arror"), #slot7 > 3)
	onButton(slot0_1, slot4:Find("btn_close"), function ()
		slot0_1:hideTaskWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtTaskWindow:Find("bg"), function ()
		slot0_1:hideTaskWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot4:Find("btn_go"), function ()
		slot0_1:hideTaskWindow()
		slot0_1:emit(WorldPortMediator.OnTaskGoto, slot1_1.id)
	end, SFX_PANEL)
	setButtonEnabled(slot4:Find("btn_go"), slot1_1:GetFollowingAreaId() or slot1_1:GetFollowingEntrance())
	setActive(slot0_1.rtTaskWindow, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtTaskWindow)
end

slot0_0.hideTaskWindow = function(slot0)
	setActive(slot0.rtTaskWindow, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtTaskWindow, slot0._tf)
end

return slot0_0
