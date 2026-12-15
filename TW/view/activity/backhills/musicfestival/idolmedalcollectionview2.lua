local slot0, slot1_0
slot0 = class("IdolMedalCollectionView2", import("view.base.BaseUI"))

slot0.GetContainerPositions = function(slot0)
	return {
		32.4,
		132.7
	}
end

slot0.GetActivityID = function(slot0)
	return ActivityConst.MUSIC_FESTIVAL_MEDALCOLLECTION_2020
end

slot0.getUIName = function(slot0)
	return "IdolMedalCollectionUI2"
end

slot0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0.didEnter = function(slot0)
	slot0:checkAward()
	slot0:UpdateView()
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.initData = function(slot0)
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.activityData = slot0.activityProxy:getActivityById(slot0:GetActivityID())
	slot0.allIDList = slot0.activityData:GetPicturePuzzleIds()
	slot0.activatableIDList = slot0.activityData.data1_list
	slot0.activeIDList = slot0.activityData.data2_list
end

slot1_0 = {}

slot0.findUI = function(slot0_1)
	local slot1, slot2, slot4, slot7, slot8
	slot0_1.bg = slot0_1._tf:Find("BG")
	slot1 = slot0_1._tf:Find("NotchAdapt")
	slot0_1.backBtn = slot1:Find("BackBtn")
	slot0_1.progressText = slot1:Find("ProgressText")
	slot0_1.helpBtn = slot1:Find("HelpBtn")
	slot0_1.top = slot1
	slot2 = slot0_1._tf:Find("MedalContainer")
	slot0_1.medalContainer = slot2
	slot0_1.buttonNext = slot2:Find("ButtonNext")
	slot0_1.buttonNextLocked = slot2:Find("ButtonNextLocked")
	slot0_1.buttonPrev = slot2:Find("ButtonPrev")
	slot0_1.buttonShare = slot2:Find("ButtonShare")
	slot0_1.buttonReset = slot2:Find("ButtonReset")
	slot0_1.pageCollection = slot2:Find("PageCollection")
	slot0_1.pageModified = slot2:Find("PageModified")
	slot0_1.OverlayPanel = slot2:Find("Overlay")
	slot0_1.pages = {
		slot0_1.pageCollection,
		slot0_1.pageModified
	}
	slot0_1.pageIndex = 1
	slot0_1.medalItemList = {}

	for slot6 = 1, #slot0_1.allIDList do
		table.insert(slot0_1.medalItemList, slot0_1.pageCollection:Find("Images/Medal" .. slot6))
	end

	slot0_1.medalTextList = {}

	for slot6 = 1, #slot0_1.allIDList do
		table.insert(slot0_1.medalTextList, slot0_1.pageCollection:Find("Texts/Medal" .. slot6))
	end

	slot0_1.selectPanel = slot2:Find("SelectPanel")
	slot0_1.selectPanelContainer = slot0_1.selectPanel:Find("Scroll/Container")
	slot0_1.allItems = {}
	slot0_1.selectedPositionsInPanels = {}
	slot0_1.listStayInPanel = {}
	slot0_1.listShowOnPanel = {}
	slot0_1.overlayingImage = nil

	for slot6 = 0, slot0_1.selectPanelContainer.childCount - 1 do
		slot7 = slot0_1.selectPanelContainer:GetChild(slot6)
		slot0_1.selectedPositionsInPanels[slot7] = slot7.anchoredPosition

		table.insert(slot0_1.listStayInPanel, slot7)
		table.insert(slot0_1.allItems, slot7)
	end

	for slot6, slot7 in pairs(slot1_0) do
		slot8 = slot0_1.allItems[slot6]

		setParent(slot8, slot0_1.pageModified)
		table.removebyvalue(slot0_1.listStayInPanel, slot8)
		table.insert(slot0_1.listShowOnPanel, slot8)
		setAnchoredPosition(slot8, slot7)
	end

	slot4 = slot0_1.pageModified

	setText(slot4:Find("TextTip"), i18n("collect_idol_tip"))
	slot0_1:AddLeanTween(function ()
		return LeanTween.alphaText(rtf(slot0_1.pageModified:Find("TextTip")), 1, 2):setFrom(0):setLoopPingPong()
	end)
end

slot0.addListener = function(slot0_1)
	local slot8, slot5_1, slot1_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.music_collection.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:SwitchSelectedImage(nil)
	end)
	onButton(slot0_1, slot0_1.selectPanelContainer, function ()
		slot0_1:SwitchSelectedImage(nil)
	end)
	onButton(slot0_1, slot0_1.buttonNext, function ()
		slot0_1:SwitchPage(1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buttonNextLocked, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("hand_account_tip"))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buttonPrev, function ()
		slot0_1:SwitchPage(-1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buttonReset, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("hand_account_resetting_tip"),
			onYes = function ()
				slot0_1:ResetPanel()
			end
		})
	end, SFX_PANEL)

	slot5_1 = SFX_PANEL

	onButton(slot0_1, slot0_1.buttonShare, function ()
		setAnchoredPosition(slot0_1.medalContainer, {
			x = slot0_1:GetContainerPositions()[1]
		})
		setActive(slot0_1.selectPanel, false)
		setActive(slot0_1.buttonNext, false)
		setActive(slot0_1.buttonNextLocked, false)
		setActive(slot0_1.buttonPrev, false)
		setActive(slot0_1.buttonShare, false)
		setActive(slot0_1.buttonReset, false)
		setActive(slot0_1.top, false)
		setActive(slot0_1.pageModified:Find("TextTip"), false)
		slot0_1:SwitchSelectedImage(nil)
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypePoraisMedals)
		setActive(slot0_1.top, true)
		setActive(slot0_1.pageModified:Find("TextTip"), true)
		slot0_1:SwitchSelectedImage(slot0_1.lastSelectedImage)
		slot0_1:UpdateView()
	end, slot5_1)

	slot1_1 = GameObject.Find("OverlayCamera"):GetComponent("Camera")

	for slot5_1, slot6_1 in ipairs(slot0_1.allItems) do
		local slot7_1, slot9_1, slot10_1
		slot7_1 = slot0_1.selectedPositionsInPanels[slot6_1]

		setActive(slot6_1:Find("Selected"), false)

		slot8 = GetOrAddComponent(slot6_1, "EventTriggerListener")

		slot9_1 = function()
			local slot0
			if not slot0_1.overlayingImage then
				return
			end

			slot0 = slot0_1.overlayingImage
			slot0_1.overlayingImage = nil

			for slot4, slot5 in ipairs(slot0_1.listStayInPanel) do
				if slot5 == slot0 then
					setParent(slot0, slot0_1.selectPanelContainer)
					setAnchoredPosition(slot0, slot0_1.selectedPositionsInPanels[slot0])

					return
				end
			end

			for slot4, slot5 in ipairs(slot0_1.listShowOnPanel) do
				if slot5 == slot0 then
					setParent(slot0, slot0_1.pageModified)
					slot0:SetAsLastSibling()

					return
				end
			end
		end

		slot10_1 = nil

		slot8:AddPointClickFunc(function (slot0, slot1)
			if slot10_1 then
				return
			end

			if slot0_1.lastSelectedImage == slot6_1 then
				slot0_1:SwitchSelectedImage(nil)
			else
				slot0_1:SwitchSelectedImage(slot6_1)
				slot6_1:SetAsLastSibling()
			end
		end)
		slot8:AddBeginDragFunc(function (slot0, slot1)
			slot10_1 = slot1.position

			slot9_1()
			setParent(slot6_1, slot0_1.OverlayPanel)

			slot0_1.overlayingImage = slot6_1

			slot0_1:SwitchSelectedImage(slot6_1)
		end)
		slot8:AddDragFunc(function (slot0, slot1)
			setAnchoredPosition(slot6_1, LuaHelper.ScreenToLocal(rtf(slot0_1.OverlayPanel), slot1.position, slot1_1))
		end)
		slot8:AddDragEndFunc(function (slot0, slot1)
			local slot4
			slot10_1 = nil

			if slot10_1 and slot10_1:Sub(slot1.position):SqrMagnitude() < 1 then
				slot9_1()

				return
			end

			slot4 = LuaHelper.ScreenToLocal(rtf(slot0_1.pageModified), slot1.position, slot1_1)

			if not rtf(slot0_1.pageModified).rect:Contains(slot4) then
				setParent(slot6_1, slot0_1.selectPanelContainer)
				table.removebyvalue(slot0_1.listStayInPanel, slot6_1)
				table.removebyvalue(slot0_1.listShowOnPanel, slot6_1)
				table.insert(slot0_1.listStayInPanel, slot6_1)

				slot1_0[slot5_1] = nil

				setAnchoredPosition(slot6_1, slot7_1)
				slot6_1:SetAsLastSibling()
			else
				setParent(slot6_1, slot0_1.pageModified)
				table.removebyvalue(slot0_1.listStayInPanel, slot6_1)
				table.removebyvalue(slot0_1.listShowOnPanel, slot6_1)
				table.insert(slot0_1.listShowOnPanel, slot6_1)

				slot1_0[slot5_1] = slot4

				setAnchoredPosition(slot6_1, slot4)
				slot6_1:SetAsLastSibling()
			end

			slot0_1.overlayingImage = nil
		end)
	end
end

slot0.SwitchSelectedImage = function(slot0, slot1)
	if slot0.lastSelectedImage == slot1 then
		return
	end

	if slot0.lastSelectedImage then
		setActive(slot0.lastSelectedImage:Find("Selected"), false)
	end

	slot0.lastSelectedImage = slot1

	if slot1 then
		setActive(slot1:Find("Selected"), true)
	end
end

slot0.ResetPanel = function(slot0)
	for slot4, slot5 in ipairs(slot0.listShowOnPanel) do
		table.insert(slot0.listStayInPanel, slot5)
		setParent(slot5, slot0.selectPanelContainer)
		setAnchoredPosition(slot5, slot0.selectedPositionsInPanels[slot5] or Vector2.zero)
	end

	table.clean(slot0.listShowOnPanel)
	table.clear(slot1_0)
end

slot0.UpdateView = function(slot0)
	local slot1
	if slot0.pageIndex == 1 then
		slot0:updateMedalContainerView()
	end

	for slot4 = 1, #slot0.pages do
		setActive(slot0.pages[slot4], slot4 == slot0.pageIndex)
	end

	setAnchoredPosition(slot0.medalContainer, {
		x = slot0:GetContainerPositions()[slot0.pageIndex]
	})
	setActive(slot0.selectPanel, slot0.pageIndex == 2)

	slot1 = #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 == 1

	setActive(slot0.buttonNext, slot1 and slot0.pageIndex == 1)
	setActive(slot0.buttonNextLocked, not slot1 and slot0.pageIndex == 1)
	setActive(slot0.buttonPrev, slot0.pageIndex == 2)
	setActive(slot0.buttonShare, slot0.pageIndex == 2)
	setActive(slot0.buttonReset, slot0.pageIndex == 2)
	setText(slot0.progressText, setColorStr(tostring(#slot0.activeIDList), COLOR_RED) .. "/" .. #slot0.allIDList)
end

slot0.updateMedalContainerView = function(slot0)
	for slot4, slot5 in ipairs(slot0.allIDList) do
		slot0:updateMedalView(slot0.allIDList, slot5)
	end
end

slot0.updateMedalView = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot7, slot8, slot9, slot10, slot5_1
	slot3 = table.indexof(slot1, slot2_1, 1)
	slot4 = table.contains(slot0_1.activeIDList, slot2_1)
	slot5_1 = table.contains(slot0_1.activatableIDList, slot2_1)
	slot5_1 = slot5_1 and not slot4
	slot7 = slot0_1.medalItemList[slot3]
	slot8 = slot0_1.medalTextList[slot3]
	slot9 = slot8:Find("Activable")
	slot10 = slot8:Find("DisActive")

	setImageAlpha(slot7, slot4 and 1 or 0)
	setActive(slot9, slot5_1)
	setActive(slot10, not slot4 and not slot5_1)
	onButton(slot0_1, slot7, function ()
		if not slot5_1 then
			return
		end

		pg.m02:sendNotification(GAME.MEMORYBOOK_UNLOCK, {
			id = slot2_1,
			actId = slot0_1.activityData.id
		})
	end, SFX_PANEL)
	setText(slot10, "")
end

slot0.updateAfterSubmit = function(slot0)
end

slot0.UpdateActivity = function(slot0)
	slot0:initData()
	slot0:checkAward()
	slot0:UpdateView()
end

slot0.SwitchPage = function(slot0, slot1)
	slot0.pageIndex = math.clamp(slot0.pageIndex + slot1, 1, #slot0.pages)

	slot0:UpdateView()
end

slot0.checkAward = function(slot0)
	if #slot0.activeIDList == #slot0.allIDList and slot0.activityData.data1 ~= 1 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot0.activityData.id
		})
	end
end

return slot0
