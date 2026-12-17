local slot0_0
slot0_0 = class("EducateMapScene", import("..base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateMapUI"
end

slot0_0.preload = function(slot0, slot1)
	if getProxy(EducateProxy):NeedRequestOptsData() then
		pg.m02:sendNotification(GAME.EDUCATE_REQUEST_OPTION, {
			callback = slot1
		})
	else
		slot1()
	end
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot11, slot12, slot13, slot17, slot19, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {
		"ui/EducateDatePanel",
		"ui/EducateResPanel",
		"ui/EducateTopPanel",
		"ui/EducateTargetPanel",
		"ui/EducateArchivePanel",
		"ui/EducateSiteDetailUI",
		"ui/educatecommonui_atlas"
	}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot4 = getProxy(EducateProxy)
	slot5 = slot4 and slot4:GetShowSiteIds() or {}

	for slot9, slot10 in ipairs(slot5) do
		slot11 = pg.child_site[slot10]

		if slot11 then
			slot3("educatesite/" .. slot11.icon)
			slot3("educatesite/" .. slot11.name_pic)
			slot3("educatesite/" .. slot11.pic)

			slot12 = ipairs
			slot13 = slot11.option or {}

			for slot15, slot16 in slot12(slot13) do
				slot17 = pg.child_site_option[slot16]

				if slot17 and slot17.type == EducateSiteOption.TYPE_SITE then
					slot19 = pg.child_site[slot17.param[1]]

					if slot19 then
						slot3("educatesite/" .. slot19.pic)
					end
				end
			end
		end
	end

	for slot9, slot10 in ipairs(slot2_1) do
		if not table.contains(slot1, slot10) then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.config = pg.child_site
	slot0.siteIdList = getProxy(EducateProxy):GetShowSiteIds()
end

slot0_0.findUI = function(slot0_1)
	local slot2
	slot0_1.topTF = slot0_1._tf:Find("ui/top")
	slot0_1.homeBtn = slot0_1._tf:Find("ui/home_btn/home_btn")

	setText(slot0_1.homeBtn:Find("Text"), i18n("child_btn_home"))
	setActive(slot0_1.homeBtn, false)

	slot0_1.mapTF = slot0_1._tf:Find("map")
	slot0_1.mapContent = slot0_1.mapTF:Find("content")
	slot0_1.mapSiteTpl = slot0_1.mapTF:Find("site_tpl")

	setText(slot0_1.mapSiteTpl:Find("limit/Text"), i18n("child_option_limit"))
	setActive(slot0_1.mapSiteTpl, false)

	slot0_1.siteUIList = UIItemList.New(slot0_1.mapContent, slot0_1.mapSiteTpl)
	slot0_1.datePanel = EducateDatePanel.New(slot0_1.topTF:Find("date"), slot0_1.event)

	slot0_1.datePanel:RegisterView(slot0_1)
	slot0_1.datePanel:Load()

	slot0_1.resPanel = EducateResPanel.New(slot0_1.topTF:Find("res"), slot0_1.event, {
		showBg = true
	})

	slot0_1.resPanel:RegisterView(slot0_1)
	slot0_1.resPanel:Load()

	slot0_1.topPanel = EducateTopPanel.New(slot0_1.topTF:Find("top_right"), slot0_1.event)

	slot0_1.topPanel:RegisterView(slot0_1)
	slot0_1.topPanel:Load()

	slot0_1.targetPanel = EducateTargetPanel.New(slot0_1._tf:Find("ui/target"), slot0_1.event)

	slot0_1.targetPanel:RegisterView(slot0_1)
	slot0_1.targetPanel:Load()

	slot0_1.archivePanel = EducateArchivePanel.New(slot0_1._tf:Find("ui/archive_panel"), slot0_1.event)

	slot0_1.archivePanel:RegisterView(slot0_1)
	slot0_1.archivePanel:Load()

	slot2 = slot0_1._tf:Find("ui/detail_panel")
	slot0_1.detailPanel = EducateSiteDetailPanel.New(slot2, slot0_1.event, {
		onEnter = function ()
			slot0_1:MoveTargetPanelLeft()
		end,
		onExit = function ()
			slot0_1:MoveTargetPanelRight()
		end
	})

	slot0_1.detailPanel:RegisterView(slot0_1)
	slot0_1.detailPanel:Load()
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_CHANGE_SCENE, SCENE.EDUCATE)
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:OverlayPanel(slot0_1.topTF)

	slot1 = slot0_1.siteUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateSiteItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.siteUIList

	slot1:align(#slot0_1.siteIdList)
	slot0_1:playAnim()
	slot0_1:CheckTips(function ()
		slot0_1.siteUIList:align(#slot0_1.siteIdList)
	end)
end

slot0_0.playAnim = function(slot0_1)
	local slot1
	slot1 = slot0_1.siteUIList

	slot1:each(function (slot0, slot1)
		setActive(slot1, false)
	end)

	slot1 = {}

	table.insert(slot1, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:managedTween(LeanTween.delayedCall, function ()
			slot0_2()
		end, 0.165, nil)
	end)

	for slot5_1 = 1, #slot0_1.siteIdList do
		table.insert(slot1, function (slot0_2)
			local slot1, slot2
			slot2 = slot0_1.siteUIList.container

			setActive(slot2:GetChild(slot5_1 - 1), true)

			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.033, nil)
		end)
	end

	seriesAsync(slot1, function ()
	end)
end

slot0_0.CheckTips = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = EducateTipHelper.GetSiteUnlockTipIds()

	if #slot3 > 0 then
		slot0:emit(slot0_0.EDUCATE_ON_UNLOCK_TIP, {
			type = EducateUnlockTipLayer.UNLOCK_TYPE_SITE,
			list = slot3,
			onExit = slot1
		})
	end
end

slot0_0.updateSiteItem = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.config[slot0_1.siteIdList[slot1 + 1]]
	slot2.name = slot3_1.id

	LoadImageSpriteAsync("educatesite/" .. slot3_1.icon, "", slot2:Find("icon"), true)
	LoadImageSpriteAsync("educatesite/" .. slot3_1.name_pic, "", slot2:Find("name"), true)

	slot4 = getProxy(EducateProxy)

	setActive(slot2:Find("limit"), underscore.any(slot4:GetOptionsBySiteId(slot3_1.id), function (slot0)
		return slot0:IsShowLimit()
	end))
	setActive(slot2:Find("new"), EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_SITE, slot3_1.id))
	setAnchoredPosition(slot2, {
		x = slot3_1.coordinate[1],
		y = slot3_1.coordinate[2]
	})
	onButton(slot0_1, slot2, function ()
		slot0_1.detailPanel:Show(slot3_1.id)
	end, SFX_PANEL)
end

slot0_0.clearNewTip = function(slot0, slot1_1)
	eachChild(slot0.mapContent, function (slot0)
		if tonumber(slot0.name) == slot1_1 then
			setActive(slot0:Find("new"), false)
		end
	end)
end

slot0_0.updateRes = function(slot0)
	slot0.resPanel:Flush()
end

slot0_0.updateAttrs = function(slot0)
	slot0.archivePanel:Flush()
end

slot0_0.updateTime = function(slot0)
	slot0.siteUIList:align(#slot0.siteIdList)
	slot0.datePanel:Flush()
end

slot0_0.updateTarget = function(slot0)
	slot0.targetPanel:Flush()
end

slot0_0.updateTimeWeekDay = function(slot0, slot1)
	slot0.datePanel:UpdateWeekDay(slot1)
end

slot0_0.MoveTargetPanelLeft = function(slot0)
	slot0.targetPanel:SetPosLeft()
end

slot0_0.MoveTargetPanelRight = function(slot0)
	slot0.targetPanel:SetPosRight()
end

slot0_0.ShowSpecEvent = function(slot0, slot1, slot2, slot3, slot4)
	slot0.detailPanel:showSpecEvent(slot1, slot2, slot3, slot4)
end

slot0_0.ShowSitePerform = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0.detailPanel:showSitePerform(slot1, slot2, slot3, slot4, slot5)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.detailPanel:isShowing() then
		slot0.detailPanel:onClose()
	else
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.topTF, slot0._tf:Find("ui"))
	slot0.datePanel:Destroy()

	slot0.datePanel = nil

	slot0.resPanel:Destroy()

	slot0.resPanel = nil

	slot0.topPanel:Destroy()

	slot0.topPanel = nil

	slot0.targetPanel:Destroy()

	slot0.targetPanel = nil

	slot0.archivePanel:Destroy()

	slot0.archivePanel = nil

	slot0.detailPanel:Destroy()

	slot0.detailPanel = nil
end

return slot0_0
