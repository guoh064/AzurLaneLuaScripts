local slot0_0
slot0_0 = class("NewEducateMapScene", import("view.newEducate.base.NewEducateBaseUI"))
slot0_0.DEFAULT_SCALE = 1
slot0_0.SCALE = 1.15
slot0_0.SPEED = 65
slot0_0.ALPHA_TIME = 0.25

slot0_0.getUIName = function(slot0)
	return "NewEducateMapUI"
end

slot0_0.SetData = function(slot0)
	slot0.shopSiteId = slot0.contextData.char:GetSiteId(NewEducateConst.SITE_TYPE.SHOP)
	slot0.workSiteId = slot0.contextData.char:GetSiteId(NewEducateConst.SITE_TYPE.WORK)
	slot0.travelSiteId = slot0.contextData.char:GetSiteId(NewEducateConst.SITE_TYPE.TRAVEL)
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot0_1.uiTF = slot0_1._tf:Find("ui")
	slot0_1.mapTF = slot0_1._tf:Find("map")

	setLocalScale(slot0_1.mapTF, {
		x = slot0_0.DEFAULT_SCALE,
		y = slot0_0.DEFAULT_SCALE,
		z = slot0_0.DEFAULT_SCALE
	})

	slot0_1.travelTF = slot0_1.mapTF:Find("content/travel")
	slot0_1.workTF = slot0_1.mapTF:Find("content/work")
	slot0_1.shopTF = slot0_1.mapTF:Find("content/shop")
	slot1 = slot0_1.mapTF:Find("content/events")
	slot0_1.eventUIList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot2 = slot0_1.mapTF:Find("content/ships")
	slot0_1.shipUIList = UIItemList.New(slot2, slot2:Find("tpl"))
	slot0_1.personalityTipPanel = NewEducatePersonalityTipPanel.New(slot0_1.adaptTF, slot0_1.event, slot0_1.contextData)

	slot0_1.personalityTipPanel:RegisterView(slot0_1)

	slot0_1.topPanel = NewEducateTopPanel.New(slot0_1.uiTF, slot0_1.event, setmetatable({
		showBack = true
	}, {
		__index = slot0_1.contextData
	}))

	slot0_1.topPanel:RegisterView(slot0_1)

	slot0_1.infoPanel = NewEducateInfoPanel.New(slot0_1.uiTF, slot0_1.event, setmetatable({
		hide = true
	}, {
		__index = slot0_1.contextData
	}))

	slot0_1.infoPanel:RegisterView(slot0_1)

	slot0_1.detailPanel = NewEducateSiteDetailPanel.New(slot0_1.uiTF, slot0_1.event, setmetatable({
		onHide = function ()
			slot0_1:OnDetailHide()
		end,
		onClickUpEntryGood = function (slot0)
			slot0_1:onClickUpEntryGood(slot0)
		end
	}, {
		__index = slot0_1.contextData
	}))

	slot0_1.detailPanel:RegisterView(slot0_1)

	slot0_1.nodePanel = NewEducateNodePanel.New(slot0_1.adaptTF, slot0_1.event, setmetatable({
		onHide = function ()
			slot0_1:OnDetailHide()
			slot0_1:FlushView()
		end,
		onSiteEnd = function ()
			slot0_1:ShowInfoUI(true)
		end,
		onNormal = function ()
			slot0_1.infoPanel:ExecuteAction("HidePanel", true)
			slot0_1.topPanel:ExecuteAction("Hide")
		end,
		view = slot0_1
	}, {
		__index = slot0_1.contextData
	}))

	slot0_1.nodePanel:RegisterView(slot0_1)

	slot0_1.extendLimit = Vector2(slot0_1.mapTF.rect.width - slot0_1._tf.rect.width, slot0_1.mapTF.rect.height - slot0_1._tf.rect.height) / 2
	slot0_1.duration = 0.5
	slot0_1.curSiteId = 0
	slot0_1.playerID = getProxy(PlayerProxy):getRawData().id
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:SetData()
	slot0_1.topPanel:Load()
	slot0_1.infoPanel:Load()
	onButton(slot0_1, slot0_1.travelTF, function ()
		slot0_1:FocusTF(slot0_1.travelTF)

		slot0_1.curSiteId = slot0_1.travelSiteId

		slot0_1.detailPanel:ExecuteAction("Show", slot0_1.travelSiteId)
		slot0_1:ShowInfoUI()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.workTF, function ()
		slot0_1:FocusTF(slot0_1.workTF)

		slot0_1.curSiteId = slot0_1.workSiteId

		slot0_1.detailPanel:ExecuteAction("Show", slot0_1.workSiteId)
		slot0_1:ShowInfoUI()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shopTF, function ()
		slot0_1:FocusTF(slot0_1.shopTF)

		slot0_1.curSiteId = slot0_1.shopSiteId

		slot0_1.detailPanel:ExecuteAction("Show", slot0_1.shopSiteId)
		slot0_1:ShowInfoUI()
		slot0_1.infoPanel:ExecuteAction("SetShopOpen", true)
	end, SFX_PANEL)
	slot0_1.eventUIList:make(function (slot0, slot1, slot2_2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.eventSiteIds[slot1 + 1]
			slot2_2.name = slot3_2
			slot4 = pg.child2_site_display[slot3_2]

			LoadImageSpriteAsync("neweducateicon/" .. slot4.event_icon, "", slot2_2, true)
			LoadImageSpriteAsync("neweducateicon/" .. slot4.event_title, "", slot2_2:Find("name"), true)
			setAnchoredPosition(slot2_2, {
				x = slot4.position[1],
				y = slot4.position[2]
			})
			onButton(slot0_1, slot2_2, function ()
				slot0_1:FocusTF(slot2_2)

				slot0_1.curSiteId = slot3_2

				slot0_1.detailPanel:ExecuteAction("Show", slot3_2)
				slot0_1:ShowInfoUI()
			end, SFX_PANEL)
		end
	end)
	slot0_1.shipUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShipSite(slot1, slot2)
		end
	end)
	slot0_1:FlushView()

	if slot0_1.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0_1.curSiteId = slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP):GetCurSiteId()

		slot0_1:ShowInfoUI()
		slot0_1:OnNodeStart(slot0_1.contextData.char:GetFSM():GetCurNode())
	else
		slot0_1:CheckEventPerformance()

		if slot0_1.contextData.openShop then
			triggerButton(slot0_1.shopTF)
		end
	end
end

slot0_0.CheckEventPerformance = function(slot0_1)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0_1.eventSiteIds) do
		local slot7_1, slot8_1
		slot7_1 = pg.child2_site_display[slot6].param
		slot8_1 = pg.child2_site_event_group[slot7_1].performance

		if #slot8_1 > 0 and PlayerPrefs.GetInt(slot0_1:GetEventLocalKey(slot7_1)) ~= 1 then
			table.insert(slot1, function (slot0)
				slot0_1.nodePanel:ExecuteAction("PlayWordIds", slot8_1, slot0)
				PlayerPrefs.SetInt(slot0_1:GetEventLocalKey(slot7_1), 1)
			end)
		end
	end

	seriesAsync(slot1, function ()
	end)
end

slot0_0.GetEventLocalKey = function(slot0, slot1)
	return NewEducateConst.NEW_EDUCATE_EVENT_TIP .. "_" .. slot0.playerID .. "_" .. slot0.contextData.char.id .. "_" .. slot0.contextData.char:GetGameCnt() .. "_" .. slot1
end

slot0_0.ShowInfoUI = function(slot0_1, slot1)
	local slot2, slot8
	slot0_1.infoPanel:ExecuteAction("ShowPanel")
	slot0_1.topPanel:ExecuteAction("Flush")

	if slot1 then
		return
	end

	slot0_1.hideTFList = {}
	slot2 = pg.child2_site_display[slot0_1.curSiteId].type

	if slot2 ~= NewEducateConst.SITE_TYPE.WORK then
		table.insert(slot0_1.hideTFList, slot0_1.workTF)
	end

	if slot2 ~= NewEducateConst.SITE_TYPE.TRAVEL then
		table.insert(slot0_1.hideTFList, slot0_1.travelTF)
	end

	if slot2 ~= NewEducateConst.SITE_TYPE.SHOP then
		table.insert(slot0_1.hideTFList, slot0_1.shopTF)
	end

	eachChild(slot0_1.eventUIList.container, function (slot0)
		if slot0_1.curSiteId ~= tonumber(slot0.name) then
			table.insert(slot0_1.hideTFList, slot0)
		end
	end)
	eachChild(slot0_1.shipUIList.container, function (slot0)
		if slot0_1.curSiteId ~= tonumber(slot0.name) then
			table.insert(slot0_1.hideTFList, slot0)
		end
	end)

	for slot6, slot7_1 in ipairs(slot0_1.hideTFList) do
		slot8 = slot0_1:managedTween(LeanTween.value, nil, go(slot7_1), 1, 0, slot0_0.ALPHA_TIME)

		slot8:setOnUpdate(System.Action_float(function (slot0)
			GetOrAddComponent(slot7_1, "CanvasGroup").alpha = slot0
		end))
	end
end

slot0_0.OnDetailHide = function(slot0_1)
	local slot1, slot2, slot6, slot5_1
	slot0_1.infoPanel:ExecuteAction("HidePanel")
	slot0_1.infoPanel:ExecuteAction("SetShopOpen", false)
	slot0_1.topPanel:ExecuteAction("Flush")
	slot0_1.topPanel:ExecuteAction("Show")
	slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.mapTF), slot0_0.SCALE, slot0_0.DEFAULT_SCALE, slot0_1.duration):setOnUpdate(System.Action_float(function (slot0)
		setLocalScale(slot0_1.mapTF, {
			x = slot0,
			y = slot0,
			z = slot0
		})
	end))
	SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), false)

	slot5_1 = 0
	slot0_1.twFocusId = LeanTween.move(slot0_1.mapTF, Vector3(0, slot5_1, 0), slot0_1.duration):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(function ()
		setSizeDelta(slot0_1.mapTF, Vector2(2400, 1478))
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), true)
	end)).uniqueId
	slot1 = ipairs
	slot2 = slot0_1.hideTFList or {}

	for slot4, slot5_1 in slot1(slot2) do
		slot6 = slot0_1:managedTween(LeanTween.value, nil, go(slot5_1), 0, 1, slot0_0.ALPHA_TIME)

		slot6:setOnUpdate(System.Action_float(function (slot0)
			GetOrAddComponent(slot5_1, "CanvasGroup").alpha = slot0
		end))
	end
end

slot0_0.onClickUpEntryGood = function(slot0, slot1)
	slot0:emit(slot0_0.GO_SUBLAYER, Context.New({
		mediator = NewEducateTarotEntryMediator,
		viewComponent = NewEducateTarotEntryLayer,
		data = {
			goodId = slot1.id,
			type = NewEducateTarotEntryLayer.TYPE.SHOP,
			cost = slot1:getConfig("resource_num")
		}
	}))
end

slot0_0.FlushView = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP)
	slot0_1.eventSiteIds = underscore.map(slot1_1:GetEvents(), function (slot0)
		return slot0_1.contextData.char:GetSiteId(NewEducateConst.SITE_TYPE.EVENT, slot0)
	end)

	table.sort(slot0_1.eventSiteIds, CompareFuncs({
		function (slot0)
			return pg.child2_site_display[slot0].position[1]
		end
	}))

	slot0_1.shipSiteIds = underscore.map(underscore.select(slot0_1.contextData.char:GetShipIds(), function (slot0)
		return not slot0_1:IsMaxShip(slot0) and not slot1_1:IsSelectedShip(slot0)
	end), function (slot0)
		return slot0_1.contextData.char:GetSiteId(NewEducateConst.SITE_TYPE.SHIP, slot0)
	end)

	slot0_1.eventUIList:align(#slot0_1.eventSiteIds)
	slot0_1.shipUIList:align(#slot0_1.shipSiteIds)
	slot0_1:InitPermanentNodes()
	setActive(slot0_1.shopTF, slot0_1.contextData.char:IsUnlock("shop"))
	slot0_1:CheckUpgradeNormalSite()
end

slot0_0.InitPermanentNodes = function(slot0)
	if slot0.travelSiteId then
		slot0:InitPermanent(slot0.travelSiteId, slot0.travelTF)
	end

	if slot0.workSiteId then
		slot0:InitPermanent(slot0.workSiteId, slot0.workTF)
	end

	if slot0.shopSiteId then
		slot0:InitPermanent(slot0.shopSiteId, slot0.shopTF)
	end
end

slot0_0.InitPermanent = function(slot0, slot1, slot2)
	slot3 = pg.child2_site_display[slot1]

	LoadImageSpriteAsync("neweducateicon/" .. slot3.event_icon, "", slot2, true)
	LoadImageSpriteAsync("neweducateicon/" .. slot3.event_title, "", slot2:Find("name"), true)
	setAnchoredPosition(slot2, {
		x = slot3.position[1],
		y = slot3.position[2]
	})
end

slot0_0.IsMaxShip = function(slot0, slot1)
	local slot2_1
	slot2_1 = pg.child2_site_character[slot1]

	return not underscore.detect(pg.child2_site_character.get_id_list_by_group[slot2_1.group], function (slot0)
		return pg.child2_site_character[slot0].level == slot2_1.level + 1
	end)
end

slot0_0.IsMaxNormal = function(slot0, slot1)
	local slot2_1
	slot2_1 = pg.child2_site_normal[slot1]

	return not underscore.detect(pg.child2_site_normal.get_id_list_by_character[slot0.contextData.char.id], function (slot0)
		local slot1
		slot1 = pg.child2_site_normal[slot0]

		return slot1.type == slot2_1.type and slot1.site_lv == slot2_1.site_lv + 1
	end)
end

slot0_0.CheckUpgradeNormalSite = function(slot0_1)
	local slot1, slot2, slot9
	slot1 = {}

	for slot5, slot6 in pairs(NewEducateConst.SITE_NORMAL_TYPE) do
		local slot7_1
		slot7_1 = slot0_1.contextData.char:GetNormalIdByType(slot6)
		slot9 = slot0_1.contextData.char:IsMatchComplex(pg.child2_site_normal[slot7_1].special_args)

		if not slot0_1:IsMaxNormal(slot7_1) and slot9 then
			table.insert(slot1, slot7_1)
		end
	end

	if #slot1 > 0 then
		slot2 = {}

		for slot6, slot7_1 in ipairs(slot1) do
			table.insert(slot2, function (slot0)
				slot0_1:emit(NewEducateMapMediator.ON_UPGRADE_NORMAL, slot7_1, slot0)
			end)
		end

		seriesAsync(slot2, function ()
			if slot0_1.detailPanel:isShowing() then
				slot0_1.detailPanel:ExecuteAction("Flush")
			end
		end)
	end
end

slot0_0.UpdateShipSite = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1, slot6_1
	slot3_1 = slot0_1.shipSiteIds[slot1 + 1]
	slot2_1.name = slot3_1
	slot4 = pg.child2_site_display[slot3_1]

	setScrollText(slot2_1:Find("bottom/name_mask/name"), slot4.name)
	setAnchoredPosition(slot2_1, {
		x = slot4.position[1],
		y = slot4.position[2]
	})
	LoadImageSpriteAsync("squareicon/" .. slot4.icon, "", slot2_1:Find("top/mask/icon"), true)

	slot6_1 = pg.child2_site_character[slot4.param].level

	eachChild(slot2_1:Find("top/lv"), function (slot0)
		setActive(slot0, tonumber(slot0.name) <= slot6_1)
	end)
	setActive(slot2_1:Find("top/red"), slot4.bg == "red")
	setActive(slot2_1:Find("top/blue"), slot4.bg == "blue")
	setActive(slot2_1:Find("bottom/red"), slot4.bg == "red")
	setActive(slot2_1:Find("bottom/blue"), slot4.bg == "blue")
	setActive(slot2_1:Find("bottom/grey"), false)
	onButton(slot0_1, slot2_1, function ()
		if slot0_1.contextData.char:GetFSM():CheckPriorityStystem() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

			return
		end

		slot0_1:FocusTF(slot2_1)

		slot0_1.curSiteId = slot3_1

		slot0_1.detailPanel:ExecuteAction("Show", slot3_1)
		slot0_1:ShowInfoUI()
	end, SFX_PANEL)
end

slot0_0.UpdateShipLv = function(slot0_1)
	eachChild(slot0_1.shipUIList.container, function (slot0)
		if tonumber(slot0.name) == slot0_1.curSiteId then
			local slot2_2
			slot2_2 = pg.child2_site_character[pg.child2_site_display[slot0_1.curSiteId].param].level + 1

			eachChild(slot0:Find("top/lv"), function (slot0)
				setActive(slot0, tonumber(slot0.name) <= slot2_2)
			end)
		end
	end)
end

slot0_0.OnShoppingDone = function(slot0)
	slot0.detailPanel:ExecuteAction("FlushShop")
	slot0:emit(slot0_0.ON_PRIORITY_STATE)
end

slot0_0.OnRefreshShopDone = function(slot0)
	slot0.detailPanel:ExecuteAction("FlushShop")
end

slot0_0.OnResUpdate = function(slot0)
	slot0.topPanel:ExecuteAction("FlushRes")
end

slot0_0.OnAttrUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushAttrs")
	slot0.topPanel:ExecuteAction("FlushProgress")
end

slot0_0.OnPersonalityUpdate = function(slot0, slot1, slot2)
	slot0.personalityTipPanel:ExecuteAction("FlushPersonality", slot1, slot2)
end

slot0_0.OnTalentUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushTalents")
end

slot0_0.OnStatusUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushStatus")
end

slot0_0.OnTarotUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushTarot")
end

slot0_0.OnNodeStart = function(slot0, slot1)
	slot0.nodePanel:ExecuteAction("StartNode", slot1)
end

slot0_0.OnNextNode = function(slot0, slot1)
	slot0.nodePanel:ExecuteAction("ProceedNode", slot1.node, slot1.drop, slot1.noNextCb)
end

slot0_0.FocusTF = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	setSizeDelta(slot0_1.mapTF, Vector2(3280, 2038))

	slot0_1.extendLimit = Vector2(slot0_1.mapTF.rect.width * slot0_0.SCALE - slot0_1._tf.rect.width, slot0_1.mapTF.rect.height * slot0_0.SCALE - slot0_1._tf.rect.height) / 2
	slot3_1 = slot1.anchoredPosition * -1
	slot3_1.x = math.clamp(slot3_1.x, -slot0_1.extendLimit.x, slot0_1.extendLimit.x) * slot0_0.SCALE
	slot3_1.y = math.clamp(slot3_1.y, -slot0_1.extendLimit.y, slot0_1.extendLimit.y) * slot0_0.SCALE

	if slot0_1.twFocusId then
		LeanTween.cancel(slot0_1.twFocusId)

		slot0_1.twFocusId = nil
	end

	slot4 = {}

	table.insert(slot4, function (slot0)
		local slot1, slot2, slot3
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), false)

		slot1 = (slot0_1.mapTF.anchoredPosition - slot3_1).magnitude
		slot2 = slot0_1
		slot3 = slot1 > 0 and slot1 / (slot0_0.SPEED * math.sqrt(slot1))
		slot2.duration = slot3 or 0

		slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.mapTF), slot0_0.DEFAULT_SCALE, slot0_0.SCALE, slot0_1.duration):setOnUpdate(System.Action_float(function (slot0)
			setLocalScale(slot0_1.mapTF, {
				x = slot0,
				y = slot0,
				z = slot0
			})
		end))

		slot0_1.twFocusId = LeanTween.move(slot0_1.mapTF, Vector3(slot3_1.x, slot3_1.y, 0), slot0_1.duration):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot0)).uniqueId
	end)
	seriesAsync(slot4, function ()
		SetCompomentEnabled(slot0_1.mapTF, typeof(ScrollRect), true)

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.nodePanel:isShowing() then
		return
	end

	if slot0.detailPanel:isShowing() then
		slot0.detailPanel:Hide()
	else
		slot0.super.onBackPressed(slot0)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.topPanel then
		slot0.topPanel:Destroy()

		slot0.topPanel = nil
	end

	if slot0.infoPanel then
		slot0.infoPanel:Destroy()

		slot0.infoPanel = nil
	end

	if slot0.detailPanel then
		slot0.detailPanel:Destroy()

		slot0.detailPanel = nil
	end

	if slot0.personalityTipPanel then
		slot0.personalityTipPanel:Destroy()

		slot0.personalityTipPanel = nil
	end

	if slot0.nodePanel then
		slot0.nodePanel:Destroy()

		slot0.nodePanel = nil
	end
end

return slot0_0
