local slot0_0
slot0_0 = class("MallMapScene", import("view.base.BaseUI"))
slot0_0.TYPE2INFOS = {
	[MallActivity.POINT_TYPE.SITE] = {
		"name_bg_blue",
		i18n("mall_point_name_type1"),
		"icon_site"
	},
	[MallActivity.POINT_TYPE.MAIN_STORY] = {
		"name_bg_green",
		i18n("mall_point_name_type2"),
		"icon_branch"
	},
	[MallActivity.POINT_TYPE.BRANCH_STORY] = {
		"name_bg_green",
		i18n("mall_point_name_type3"),
		"icon_branch"
	},
	[MallActivity.POINT_TYPE.INTERACT_STORY] = {
		"name_bg_orange",
		i18n("mall_point_name_type4"),
		""
	}
}

slot0_0.getUIName = function(slot0)
	return "MallMapUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot3
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHomeBtn, function ()
		slot0_1:quickExitFunc()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHelpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.mall_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiMallBtn, function ()
		slot0_1:emit(MallMapMediator.CHANGE_SCENE, SCENE.MALL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBookBtn, function ()
		slot0_1:emit(MallMapMediator.GO_SUBLAYER, Context.New({
			mediator = MallStoryLineMediator,
			viewComponent = MallStoryLineLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiOrderBtn, function ()
		slot0_1:emit(MallMapMediator.GO_SUBLAYER, Context.New({
			mediator = MallOrderMediator,
			viewComponent = MallOrderLayer,
			data = {
				onExit = function ()
					slot0_1:UpdateOrderTip()
				end
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSummaryBtn, function ()
		slot0_1:ShowSummaryBox()
	end, SFX_PANEL)

	slot3 = slot0_1.uiContentTF
	slot0_1.pointUIList = UIItemList.New(slot0_1.uiContentTF, slot3:Find("tpl"))
	slot1 = slot0_1.pointUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdatePointTpl(slot1, slot2)
		end
	end)

	slot0_1.siteBox = MallSiteBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.summaryBox = MallSummaryBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	setText(slot0_1.uiTitleText, i18n("mall_title"))
	setText(slot0_1.uiTitleEnText, i18n("mall_title_en"))
end

slot0_0.didEnter = function(slot0)
	slot0:UpdateData()
	slot0:UpdateView()
	slot0:UpdateBg()
	slot0:CheckGuide()
	slot0:CheckOrderStory()
end

slot0_0.CheckGuide = function(slot0)
	if not pg.NewStoryMgr.GetInstance():IsPlayed("MALL_GUIDE") then
		pg.NewGuideMgr.GetInstance():Play("MALL_GUIDE")
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = "MALL_GUIDE"
		})

		return
	end

	if not pg.NewStoryMgr.GetInstance():IsPlayed("MALL_GUIDE_2") then
		pg.NewGuideMgr.GetInstance():Play("MALL_GUIDE_2")
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = "MALL_GUIDE_2"
		})

		return
	end
end

slot0_0.CheckOrderStory = function(slot0)
	local slot2, slot3, slot9
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.activity:GetOrderData():GetFinishedList()) do
		local slot8_1
		slot8_1 = pg.activity_mall_custom_order[slot7]
		slot9 = slot8_1.story_unlock

		if slot9 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot9) then
			table.insert(slot2, slot9)
		end
	end

	if #slot2 > 0 then
		slot3 = {}

		for slot7, slot8_1 in ipairs(slot2) do
			table.insert(slot3, function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot8_1, slot0)
			end)
		end

		seriesAsync(slot3, function ()
		end)
	end
end

slot0_0.UpdateData = function(slot0_1)
	local slot1, slot8
	slot0_1.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)

	assert(slot0_1.activity and not slot0_1.activity:isEnd(), "not exist mall act, type: " .. ActivityConst.ACTIVITY_TYPE_MALL)

	slot0_1.triggeredIds = slot0_1.activity:GetTriggeredPointIds()
	slot1 = slot0_1.activity:GetLevelData():GetUnlockStoryIdsByType()
	slot0_1.showPointIds = {}

	for slot5, slot6 in pairs(slot1) do
		local slot7_1
		slot7_1 = slot5 ~= MallActivity.POINT_TYPE.SITE
		slot8 = underscore.detect(slot6, function (slot0)
			local slot1
			slot1 = pg.activity_mall_story[slot0]

			return not table.contains(slot0_1.triggeredIds, slot0) or slot7_1 and slot1.lua ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1.lua)
		end)

		if slot8 then
			table.insert(slot0_1.showPointIds, slot8)
		end
	end

	slot0_1.bgConfig = slot0_1.activity:getConfig("config_client").bg_switch
end

slot0_0.UpdateView = function(slot0)
	slot0.pointUIList:align(#slot0.showPointIds)
	slot0:UpdateOrderBtn()
	slot0:UpdateTips()
end

slot0_0.UpdateBg = function(slot0)
	local slot1
	slot1 = slot0:GetCurBg()

	if slot1 then
		setImageSprite(slot0.uiBgTF, LoadSprite("bg/" .. slot1), false)
	end
end

slot0_0.GetCurBg = function(slot0)
	local slot5
	for slot4 = #slot0.bgConfig, 1, -1 do
		slot5 = slot0.bgConfig[slot4]

		if pg.NewStoryMgr.GetInstance():IsPlayed(slot5[1]) then
			return slot5[2]
		end
	end

	return nil
end

slot0_0.UpdateOrderBtn = function(slot0)
	setActive(slot0.uiOrderTimeTF, false)

	slot0.orderData = slot0.activity:GetOrderData()

	if slot0.orderData.id ~= 0 then
		if pg.TimeMgr.GetInstance():GetServerTime() < slot0.orderData:GetEndTime() then
			setActive(slot0.uiOrderTimeTF, true)
			slot0:StartTimer()
		end
	else
		slot0:StopTimer()
	end
end

slot0_0.UpdateTips = function(slot0)
	setActive(slot0.uiMallTip, slot0_0.IsMallTip())
	slot0:UpdateOrderTip()
end

slot0_0.UpdateOrderTip = function(slot0)
	setActive(slot0.uiOrderTip, MallScene.IsOrderTip())
end

slot0_0.UpdatePointTpl = function(slot0_1, slot1, slot2)
	local slot6, slot7, slot3_1, slot4_1, slot5_1
	slot3_1 = slot0_1.showPointIds[slot1 + 1]
	slot2.name = slot3_1
	slot4_1 = pg.activity_mall_story[slot3_1]

	setAnchoredPosition(slot2, {
		x = slot4_1.posion[1],
		y = slot4_1.posion[2]
	})

	slot5_1 = slot4_1.type
	slot6 = slot0_0.TYPE2INFOS[slot5_1]

	GetImageSpriteFromAtlasAsync("ui/mallmapui_atlas", slot6[1], slot2:Find("name"), true)
	setText(slot2:Find("name/Text"), slot6[2])

	slot7 = slot5_1 == MallActivity.POINT_TYPE.INTERACT_STORY

	setActive(slot2:Find("ship"), slot7)
	setActive(slot2:Find("icon"), not slot7)

	if slot7 then
		GetImageSpriteFromAtlasAsync(slot4_1.icon, "", slot2:Find("ship"))
	else
		GetImageSpriteFromAtlasAsync("ui/mallmapui_atlas", slot6[3], slot2:Find("icon"), true)
	end

	onButton(slot0_1, slot2, function ()
		local slot0
		if not table.contains(slot0_1.triggeredIds, slot3_1) then
			slot0_1:emit(MallMapMediator.TRIGGER_POINT, slot0_1.activity.id, slot3_1)
		end

		if slot5_1 == MallActivity.POINT_TYPE.SITE then
			slot0_1.siteBox:ExecuteAction("Show", slot3_1)
		else
			slot0 = pg.NewStoryMgr.GetInstance()

			slot0:Play(slot4_1.lua, function ()
				slot0_1:didEnter()
			end)
		end
	end, SFX_PANEL)
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.orderEndTime = slot0_1.orderData:GetEndTime()
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot0_1.orderEndTime - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot0_1.uiOrderTimeTF:Find("Text"), pg.TimeMgr.GetInstance():DescCDTime(slot0))

		if slot0 <= 0 then
			slot0_1:UpdateOrderBtn()
			setActive(slot0_1.uiOrderTip, true)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.ShowSummaryBox = function(slot0)
	slot0.summaryBox:ExecuteAction("Show")
end

slot0_0.onBackPressed = function(slot0)
	if slot0.siteBox and slot0.siteBox:isShowing() then
		slot0.siteBox:ExecuteAction("Hide")

		return
	end

	if slot0.summaryBox and slot0.summaryBox:isShowing() then
		slot0.summaryBox:ExecuteAction("Hide")

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.siteBox then
		slot0.siteBox:Destroy()

		slot0.siteBox = nil
	end

	if slot0.summaryBox then
		slot0.summaryBox:Destroy()

		slot0.summaryBox = nil
	end

	slot0:StopTimer()
end

slot0_0.IsMallTip = function()
	return MallScene.IsAwardTip() or MallScene.IsOrderTip()
end

slot0_0.IsEntranceTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)

	if not slot0 or slot0:isEnd() then
		return false
	end

	return MallScene.IsMapTip() or slot0_0.IsMallTip()
end

return slot0_0
