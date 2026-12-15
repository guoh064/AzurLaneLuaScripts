local slot0_0
slot0_0 = class("IslandPostManagePage", import("...base.IslandBasePage"))
slot0_0.PAGE_PROD = "prod"
slot0_0.PAGE_REST = "rest"
slot0_0.PAGE_COLLECTION = "collection"
slot0_0.EVENT_SHOW_SP_EVENT_TIP = "IslandPostManagePage:EVENT_SHOW_SP_EVENT_TIP"

slot0_0.getUIName = function(slot0)
	return "IslandPostManageUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	setText(slot0_1._tf:Find("Adapt/top/title/Text"), i18n("island_post_manage"))

	slot1 = slot0_1._tf:Find("Adapt/pages")
	slot0_1.pages = {
		[slot0_0.PAGE_PROD] = IslandPostProdPanel.New(slot1, slot0_1.event, setmetatable({
			ShowMsgBox = function (slot0, slot1)
				slot0_1:ShowMsgBox(slot1)
			end
		}, {
			__index = slot0_1.contextData
		})),
		[slot0_0.PAGE_REST] = IslandPostRestPanel.New(slot1, slot0_1.event),
		[slot0_0.PAGE_COLLECTION] = IslandCollectionPanel.New(slot1, slot0_1.event, setmetatable({
			ShowMsgBox = function (slot0, slot1)
				slot0_1:ShowMsgBox(slot1)
			end
		}, {
			__index = slot0_1.contextData
		}))
	}
	slot0_1.togglesTF = slot0_1._tf:Find("Adapt/types/content")

	setText(slot0_1.togglesTF:Find("prod/unsel"), i18n("island_post_produce"))
	setText(slot0_1.togglesTF:Find("prod/sel/content/Text"), i18n("island_post_produce"))
	setText(slot0_1.togglesTF:Find("rest/unsel"), i18n("island_post_operate"))
	setText(slot0_1.togglesTF:Find("rest/sel/content/Text"), i18n("island_post_operate"))
	setText(slot0_1.togglesTF:Find("collection/unsel"), i18n("island_chara_gather_tip"))
	setText(slot0_1.togglesTF:Find("collection/sel/content/Text"), i18n("island_chara_gather_tip"))

	slot0_1.signInNoticeTF = slot0_1._tf:Find("Adapt/signInBtn/notice")
	slot0_1.bookBtn = slot0_1._tf:Find("Adapt/book_btn")
	slot0_1.awardDisplayPanel = IslandAwardDisplayInMainPanel.New(slot0_1._tf, slot0_1.event)

	setText(slot0_1.bookBtn:Find("Text"), i18n("island_post_btn_set_meal"))
	setText(slot0_1._tf:Find("Adapt/signInBtn/Text"), i18n("island_post_btn_sign"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:bind(slot0_0.EVENT_SHOW_SP_EVENT_TIP, function (slot0, slot1_2, slot2)
		setParent(slot0_1._tf, pg.UIMgr.GetInstance().UIMain)
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_ISLAND_POST_EVENT,
			rest = slot1_2,
			isNew = slot2,
			onHide = function ()
				setParent(slot0_1._tf, pg.UIMgr.GetInstance().OverlayMain)
			end,
			onYes = function ()
				slot0_1.pages[slot0_0.PAGE_REST]:TriggerEvent(slot1_2.id)
			end
		})
	end)
	onButton(slot0_1, slot0_1.bookBtn, function ()
		slot0_1:OpenPage(IslandSetMealHandbookPage)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Adapt/top/title/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = i18n("island_helpbtn_commission")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Adapt/top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Adapt/top/home"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Adapt/signInBtn"), function ()
		slot0_1:Hide()
		slot0_1:emit(IslandBaseMediator.SWITCH_MAP, IslandConst.AGORA_MAP_ID, IslandConst.SIGNIN_SP)
	end, SFX_PANEL)
	eachChild(slot0_1.togglesTF, function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1.curPage = slot0_2.name
				slot0_1.contextData.curPage = slot0_1.curPage

				slot0_1:SwitchPage()
			end
		end, SFX_PANEL)
	end)

	slot0_1.buildingIds = pg.island_set.post_manage_produce.key_value_varchar
	slot0_1.restIds = pg.island_set.post_manage_operate.key_value_varchar

	setActive(slot0_1.bookBtn, slot0_1:GetSelfIsland():GetAblityAgency():HasAbility(IslandAblityAgency.SET_MEAL_ID))
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_START_DELEGATION_DONE, slot0.FlushProdPage)
	slot0:AddListener(GAME.ISLAND_FINISH_DELEGATION_DONE, slot0.OnFlushProdPageAndShipExpDone)
	slot0:AddListener(GAME.ISLAND_GET_DELEGATION_AWARD_DONE, slot0.OnFlushProdPageAndShipExpDone)
	slot0:AddListener(GAME.ISLAND_OPEN_RESTAURANT_DONE, slot0.FlushRestPage)
	slot0:AddListener(GAME.ISLAND_CLOSE_RESTAURANT_DONE, slot0.FlushRestPage)
	slot0:AddListener(IslandManageAgecny.ADD_RESTAURANT, slot0.FlushRestPage)
	slot0:AddListener(IslandManageAgecny.ADD_ASSISTANT, slot0.FlushRestPage)
	slot0:AddListener(IslandManageAgecny.ON_DAILY_REFRESH, slot0.FlushRestPage)
	slot0:AddListener(GAME.ISLAND_GET_AUTO_COLLECTION_DATA_DONE, slot0.OnGetCollctionData)
	slot0:AddListener(GAME.ISLAND_TAKE_AUTO_COLLECTION_DONE, slot0.OnGetCollctionDone)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_START_DELEGATION_DONE, slot0.FlushProdPage)
	slot0:RemoveListener(GAME.ISLAND_FINISH_DELEGATION_DONE, slot0.OnFlushProdPageAndShipExpDone)
	slot0:RemoveListener(GAME.ISLAND_GET_DELEGATION_AWARD_DONE, slot0.OnFlushProdPageAndShipExpDone)
	slot0:RemoveListener(GAME.ISLAND_OPEN_RESTAURANT_DONE, slot0.FlushRestPage)
	slot0:RemoveListener(GAME.ISLAND_CLOSE_RESTAURANT_DONE, slot0.FlushRestPage)
	slot0:RemoveListener(IslandManageAgecny.ADD_RESTAURANT, slot0.FlushRestPage)
	slot0:RemoveListener(IslandManageAgecny.ADD_ASSISTANT, slot0.FlushRestPage)
	slot0:RemoveListener(IslandManageAgecny.ON_DAILY_REFRESH, slot0.FlushRestPage)
	slot0:RemoveListener(GAME.ISLAND_GET_AUTO_COLLECTION_DATA_DONE, slot0.OnGetCollctionData)
	slot0:RemoveListener(GAME.ISLAND_TAKE_AUTO_COLLECTION_DONE, slot0.OnGetCollctionDone)
end

slot0_0.SwitchPage = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		if slot4 == slot0.curPage then
			if slot0.curPage == slot0_0.PAGE_COLLECTION then
				pg.UIMgr.GetInstance():LoadingOn()
				slot0:emit(IslandMediator.GET_AUTO_COLLECTION_DATA, 1)
			else
				slot5:ExecuteAction("Show")
			end
		else
			slot5:ExecuteAction("Hide")
		end
	end
end

slot0_0.OnGetCollctionData = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_COLLECTION]:ExecuteAction("Show", slot1.data)
	PlayerPrefs.SetInt("IslandSignAutoCollectTime" .. tostring(getProxy(PlayerProxy):getPlayerId()), pg.TimeMgr.GetInstance():GetServerTime())
	slot0:FlushCollectionTip()
	pg.UIMgr.GetInstance():LoadingOff()
end

slot0_0.OnGetCollctionDone = function(slot0, slot1)
	slot0.pages[slot0_0.PAGE_COLLECTION]:ExecuteAction("OnGetCollctionDone", slot1)
end

slot0_0.OnShow = function(slot0)
	slot0:BlurPanel()
	triggerToggle(slot0.togglesTF:Find(slot0.contextData.curPage or slot0_0.PAGE_PROD), true)
	slot0:FlushTips()
	setActive(slot0.signInNoticeTF, getProxy(IslandProxy):GetIsland():GetSignInAgency():CanSignIn())
end

slot0_0.FlushTips = function(slot0)
	slot0:FlushProdTip()
	slot0:FlushRestTip()
	slot0:FlushCollectionTip()
end

slot0_0.FlushProdTip = function(slot0)
	slot1 = IslandMainBtnTipHelper.IsPostProdTip()

	setActive(slot0.togglesTF:Find("prod/unsel/tip"), slot1)
	setActive(slot0.togglesTF:Find("prod/sel/tip"), slot1)
end

slot0_0.FlushRestTip = function(slot0)
	slot1 = IslandMainBtnTipHelper.IsPostRestTip()

	setActive(slot0.togglesTF:Find("rest/unsel/tip"), slot1)
	setActive(slot0.togglesTF:Find("rest/sel/tip"), slot1)
end

slot0_0.FlushCollectionTip = function(slot0)
	slot1 = IslandMainBtnTipHelper.IsPostCollectionTip()

	setActive(slot0.togglesTF:Find("collection/unsel/tip"), slot1)
	setActive(slot0.togglesTF:Find("collection/sel/tip"), slot1)
end

slot0_0.OnFlushProdPageAndShipExpDone = function(slot0, slot1)
	if slot1.addShipExpData then
		slot2 = {}

		slot0.awardDisplayPanel:ExecuteAction("ShowAwards", {
			shipExp = true,
			icon = "island/IslandShipIcon/" .. IslandShip.StaticGetPrefab(slot1.addShipExpData.addShipId),
			num = slot1.addShipExpData.addExp
		})
	end

	slot0:FlushProdPage(slot1)
end

slot0_0.FlushProdPage = function(slot0, slot1)
	slot0:FlushProdTip()
	slot0.pages[slot0_0.PAGE_PROD]:ExecuteAction("FlushSlot", slot1.slotId)
end

slot0_0.FlushRestPage = function(slot0)
	slot0:FlushRestTip()
	slot0.pages[slot0_0.PAGE_REST]:ExecuteAction("Flush")
end

slot0_0.OnHide = function(slot0)
	slot0:UnBlurPanel()

	if slot0.awardDisplayPanel then
		slot0.awardDisplayPanel:Hide()
	end
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0_0.OnDestroy = function(slot0)
	slot0:UnBlurPanel()

	for slot4, slot5 in pairs(slot0.pages) do
		if slot5 then
			slot5:Destroy()

			slot5 = nil
		end
	end

	if slot0.awardDisplayPanel then
		slot0.awardDisplayPanel:Destroy()

		slot0.awardDisplayPanel = nil
	end
end

return slot0_0
