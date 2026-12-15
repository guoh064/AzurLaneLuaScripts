local slot0_0
slot0_0 = class("NewServerCarnivalScene", import("...base.BaseUI"))
slot0_0.TASK_PAGE = 1
slot0_0.SHOP_PAGE = 2
slot0_0.GIFT_PAGE = 3

slot0_0.getUIName = function(slot0)
	return "NewServerCarnivalUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot10, slot2_1
	slot1 = {
		"ui/newservershopui_atlas",
		"ui/iconcolorful",
		"weaponframes",
		"chargeicon/1"
	}
	slot2_1 = {}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot4 = pg.newserver_shop_template

	if slot4 then
		slot5 = ipairs
		slot6 = slot4.all or {}

		for slot8, slot9 in slot5(slot6) do
			slot10 = slot4[slot9]

			if slot10 then
				slot3(slot10.goods_icon)

				if slot10.resource_category and slot10.resource_type then
					slot3(Drop.New({
						type = slot10.resource_category,
						id = slot10.resource_type
					}):getIcon())
				end

				slot3("chargeicon/" .. (slot10.picture or ""))
			end
		end
	end

	for slot8, slot9 in ipairs(slot2_1) do
		if not table.contains(slot1, slot9) then
			table.insert(slot1, slot9)
		end
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0_2)
		pg.m02:sendNotification(GAME.GET_NEW_SERVER_SHOP, {
			callback = function (slot0)
				slot0_1:SetNewServerShop(slot0)
				slot0_2()
			end
		})
	end)
	parallelAsync(slot2, slot1)
end

slot0_0.SetNewServerShop = function(slot0, slot1)
	slot0.newServerShop = slot1
end

slot0_0.setData = function(slot0)
	local slot2, slot3, slot4
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_TASK)
	slot3 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP)
	slot4 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_GIFT)

	if slot2 and not slot2:isEnd() then
		slot0.taskActivity = slot2
	else
		slot0.taskActivity = nil
	end

	if slot3 and not slot3:isEnd() then
		slot0.shopActivity = slot3
	else
		slot0.shopActivity = nil
	end

	if slot4 and not slot4:isEnd() then
		slot0.giftActivity = slot4
	else
		slot0.giftActivity = nil
	end

	slot0.player = getProxy(PlayerProxy):getData()
end

slot0_0.init = function(slot0)
	local slot1
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.top = slot0.blurPanel:Find("adapt/top")
	slot0.resPanel = slot0.top:Find("res")
	slot0.backBtn = slot0.top:Find("back_btn")
	slot0.helpBtn = slot0.top:Find("help_btn")
	slot0.leftPanel = slot0._tf:Find("left")
	slot1 = slot0.leftPanel
	slot0.timeTF = slot1:Find("time")
	slot0.toggles = {
		slot0.leftPanel:Find("frame/toggle_group/task"),
		slot0.leftPanel:Find("frame/toggle_group/shop"),
		slot0.leftPanel:Find("frame/toggle_group/gift")
	}
	slot1 = slot0._tf
	slot0.main = slot1:Find("main")
	slot0.pages = {
		slot0.main:Find("task_container"),
		slot0.main:Find("shop_container"),
		slot0.main:Find("gift_container")
	}
	slot0.newServerTaskPage = NewServerTaskPage.New(slot0.pages[slot0_0.TASK_PAGE], slot0.event, slot0.contextData)
	slot0.newServerShopPage = NewServerShopPage.New(slot0.pages[slot0_0.SHOP_PAGE], slot0.event, slot0.contextData)
	slot1 = slot0.newServerShopPage

	slot1:SetShop(slot0.newServerShop)

	slot0.newServerGiftPage = NewServerGiftPage.New(slot0.pages[slot0_0.GIFT_PAGE], slot0.event, slot0.contextData)
	slot0.pageDic = {
		[slot0_0.TASK_PAGE] = slot0.newServerTaskPage,
		[slot0_0.SHOP_PAGE] = slot0.newServerShopPage,
		[slot0_0.GIFT_PAGE] = slot0.newServerGiftPage
	}
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot5, slot4_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.newserver_activity_tip.tip
		})
	end, SFX_PANEL)

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.resPanel:Find("gem/add_btn"), function ()
		local slot0, slot1
		slot0 = function()
			if not pg.m02:hasMediator(NewShopMainMediator.__cname) then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
					wrap = ChargeScene.TYPE_DIAMOND
				})
			else
				pg.m02:sendNotification(slot0_0.GO_MALL)
			end
		end

		if PLATFORM_CODE == PLATFORM_JP then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				fontSize = 23,
				yesText = "text_buy",
				content = i18n("word_diamond_tip", slot0_1.player:getFreeGem(), slot0_1.player:getChargeGem(), slot0_1.player:getTotalGem()),
				onYes = slot0,
				alignment = TextAnchor.UpperLeft
			})
		else
			slot0()
		end
	end, slot5)
	slot0_1:updateTime()

	slot3 = slot0_1.player
	slot4_1 = slot3

	setText(slot0_1.resPanel:Find("gem/gem_value"), slot3.getTotalGem(slot4_1))

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			local slot3
			slot0_1:updateLocalRedDotData(slot4_1)

			slot3 = slot4_1

			slot0_1:updatePages(slot3, slot0)
			setActive(slot0_1.resPanel, slot0 and slot4_1 == slot0_0.GIFT_PAGE)
		end)
	end

	setActive(slot0_1.toggles[slot0_0.TASK_PAGE], slot0_1.taskActivity)
	setActive(slot0_1.toggles[slot0_0.SHOP_PAGE], slot0_1.shopActivity)
	setActive(slot0_1.toggles[slot0_0.GIFT_PAGE], slot0_1.giftActivity)

	slot0_1.page = slot0_1.contextData.page or slot0_1.taskActivity and slot0_0.TASK_PAGE or slot0_0.SHOP_PAGE

	triggerToggle(slot0_1.toggles[slot0_1.page], true)
end

slot0_0.updateShopDedDot = function(slot0)
	setActive(slot0.toggles[slot0_0.SHOP_PAGE]:Find("tip"), slot0.newServerShopPage:isTip())
end

slot0_0.updatePages = function(slot0, slot1, slot2)
	if slot0.pageDic[slot1]:isShowing() ~= slot2 then
		if slot2 then
			if slot1 == slot0_0.SHOP_PAGE then
				slot0.pageDic[slot1]:ExecuteAction("Flush")
			else
				slot0.pageDic[slot1]:ExecuteAction("Show")
			end
		else
			slot0.pageDic[slot1]:ExecuteAction("Hide")
		end
	end
end

slot0_0.updateTips = function(slot0)
	if slot0.taskActivity then
		setActive(slot0.toggles[slot0_0.TASK_PAGE]:Find("tip"), slot0.newServerTaskPage:isTip())
	end

	if slot0.shopActivity then
		setActive(slot0.toggles[slot0_0.SHOP_PAGE]:Find("tip"), slot0.newServerShopPage:isTip())
	end

	if slot0.giftActivity then
		setActive(slot0.toggles[slot0_0.GIFT_PAGE]:Find("tip"), slot0.newServerGiftPage:isTip())
	end
end

slot0_0.updateLocalRedDotData = function(slot0, slot1)
	if slot1 == slot0_0.SHOP_PAGE then
		if slot0.newServerShopPage:isTip() and PlayerPrefs.GetInt("newserver_shop_first_" .. slot0.player.id) == 0 then
			PlayerPrefs.SetInt("newserver_shop_first_" .. slot0.player.id, 1)
		end
	elseif slot1 == slot0_0.GIFT_PAGE and slot0.newServerGiftPage:isTip() then
		PlayerPrefs.SetInt("newserver_gift_first_" .. slot0.player.id, 1)
	end
end

slot0_0.updateTime = function(slot0)
	slot3 = (slot0.taskActivity and slot0.taskActivity.stopTime or slot0.shopActivity.stopTime) - pg.TimeMgr.GetInstance():GetServerTime()
	slot4 = math.floor(slot3 / 86400)

	setText(slot0.timeTF, i18n("newserver_time", slot4, math.floor((slot3 - slot4 * 86400) / 3600)))
	setActive(slot0.timeTF:Find("title_activity"), slot0.taskActivity)
	setActive(slot0.timeTF:Find("title_shop"), not slot0.taskActivity)
end

slot0_0.onUpdateTask = function(slot0)
	slot0.newServerTaskPage:ActionInvoke("onUpdateTask")
	slot0.newServerShopPage:ActionInvoke("UpdateRes")
	slot0:updateTips()
end

slot0_0.onUpdatePlayer = function(slot0, slot1)
	slot0.player = slot1

	setText(slot0.resPanel:Find("gem/gem_value"), slot0.player:getTotalGem())
	slot0.newServerGiftPage:onUpdatePlayer(slot1)
end

slot0_0.onUpdateGift = function(slot0)
	slot0.newServerGiftPage:ActionInvoke("onUpdateGift")
	slot0:updateTips()
end

slot0_0.willExit = function(slot0)
	slot0.newServerTaskPage:Destroy()
	slot0.newServerShopPage:Destroy()
	slot0.newServerGiftPage:Destroy()
end

slot0_0.isShow = function()
	local slot1, slot2, slot3, slot4
	slot0 = getProxy(ActivityProxy)
	slot1 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_TASK)
	slot2 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP)
	slot4 = slot0
	slot3 = slot0.getActivityByType(slot4, ActivityConst.ACTIVITY_TYPE_NEWSERVER_GIFT)

	return slot1 and not slot1:isEnd() or slot2 and not slot2:isEnd() or slot3 and not slot3:isEnd()
end

slot0_0.isTip = function()
	return false
end

return slot0_0
