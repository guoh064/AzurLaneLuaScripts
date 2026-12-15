slot0 = class("WorldHelpLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "WorldHelpUI"
end

slot0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.rtTitle = slot1:Find("title")
	slot1 = slot0_1.rtTitle
	slot0_1.btnBack = slot1:Find("btn_back")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot2 = slot0_1.rtTitle
	slot3 = slot0_1.rtTitle
	slot0_1.groupList = UIItemList.New(slot2:Find("toggles"), slot3:Find("toggles/toggle"))
	slot1 = slot0_1.groupList

	slot1:make(function (slot0, slot1, slot2_2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.titles[slot1]

			setText(slot2_2:Find("Text"), pg.world_help_data[slot3_2].name)
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					if slot0_1.curGroupId ~= slot3_2 then
						slot0_1:toggleAnim(slot2_2, true)
						slot0_1:setCurGroup(slot3_2)
					end
				else
					slot0_1:toggleAnim(slot2_2, false)
				end
			end, SFX_PANEL)
		end
	end)

	slot1 = slot0_1._tf
	slot0_1.rtMain = slot1:Find("main")
	slot1 = slot0_1.rtMain
	slot0_1.rtScroll = slot1:Find("Scroll")
	slot3 = slot0_1.rtMain

	onButton(slot0_1, slot3:Find("left"), function ()
		local slot0
		if LeanTween.isTweening(go(slot0_1.rtScroll)) then
			return
		end

		if slot0_1.curPageIndex > 1 then
			slot0 = {}

			table.insert(slot0, function (slot0)
				slot0_1:pageAnim(false, slot0)
			end)
			table.insert(slot0, function (slot0)
				slot0_1:setCurPage(slot0_1.curPageIndex - 1)
				slot0()
			end)
			table.insert(slot0, function (slot0)
				slot0_1:pageAnim(true, slot0)
			end)
			seriesAsync(slot0, function ()
			end)
		end
	end)

	slot3 = slot0_1.rtMain

	onButton(slot0_1, slot3:Find("right"), function ()
		local slot0
		if LeanTween.isTweening(go(slot0_1.rtScroll)) then
			return
		end

		if slot0_1.curPageIndex < #slot0_1.pageList then
			slot0 = {}

			table.insert(slot0, function (slot0)
				slot0_1:pageAnim(false, slot0)
			end)
			table.insert(slot0, function (slot0)
				slot0_1:setCurPage(slot0_1.curPageIndex + 1)
				slot0()
			end)
			table.insert(slot0, function (slot0)
				slot0_1:pageAnim(true, slot0)
			end)
			seriesAsync(slot0, function ()
			end)
		end
	end)
end

slot0.setCurGroup = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	if slot0_1.curGroupId then
		table.insert(slot2, function (slot0)
			slot0_1:pageAnim(false, slot0)
		end)
	end

	slot0_1.curGroupId = slot1

	table.insert(slot2, function (slot0)
		local slot2
		slot0_1.pageList = {}
		slot2 = nowWorld():GetProgress()

		for slot6, slot7 in ipairs(pg.world_help_data[slot0_1.curGroupId].stage_help) do
			if slot7[1] <= slot2 then
				table.insert(slot0_1.pageList, {
					id = slot6,
					path = slot7[2]
				})
			end
		end

		if #slot0_1.pageList > 0 then
			slot0_1:setCurPage(1)
		end

		slot0()
	end)
	seriesAsync(slot2, function ()
		slot0_1:pageAnim(true)
	end)
end

slot0.setCurPage = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1.curPageIndex = slot1_1
	slot3 = slot0_1.rtMain

	setText(slot3:Find("page/Text"), slot0_1.curPageIndex .. "/" .. #slot0_1.pageList)

	slot2_1 = slot0_1.rtScroll
	slot2_1 = slot2_1:Find("Card")

	setImageAlpha(slot2_1:Find("Image"), 0)
	GetSpriteFromAtlasAsync(slot0_1.pageList[slot1_1].path, "", function (slot0)
		if slot0_1.curPageIndex == slot1_1 then
			setImageSprite(slot2_1:Find("Image"), slot0)
			setImageAlpha(slot2_1:Find("Image"), 1)
		end
	end)
end

slot0.getPageIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.pageList) do
		if slot6.id == slot1 then
			return slot5
		end
	end

	return 1
end

slot0.pageAnim = function(slot0, slot1, slot2_1)
	local slot3
	LeanTween.cancel(go(slot0.rtScroll))

	slot3 = GetOrAddComponent(slot0.rtScroll, "CanvasGroup")
	slot3.alpha = slot1 and 0 or 1

	LeanTween.alphaCanvas(slot3, slot1 and 1 or 0, 0.3):setOnComplete(System.Action(function ()
		return existCall(slot2_1)
	end))
end

slot0.toggleAnim = function(slot0, slot1_1, slot2_1)
	local slot4, slot3_1
	LeanTween.cancel(slot1_1.gameObject)

	slot3_1 = GetComponent(slot1_1, typeof(LayoutElement))

	if slot2_1 then
		slot4 = LeanTween.value(slot1_1.gameObject, slot3_1.preferredWidth, 238, 0.15)
		slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
			slot3_1.preferredWidth = slot0
		end))

		slot4:setOnComplete(System.Action(function ()
			setActive(slot1_1:Find("selected"), slot2_1)
		end))
	else
		setActive(slot1_1:Find("selected"), slot2_1)

		slot4 = LeanTween.value(slot1_1.gameObject, slot3_1.preferredWidth, 176, 0.15)

		slot4:setOnUpdate(System.Action_float(function (slot0)
			slot3_1.preferredWidth = slot0
		end))
	end
end

slot0.didEnter = function(slot0)
	local slot1
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)

	slot1 = nil
	slot0.titles = {}
	slot2 = nowWorld():GetProgress()

	for slot6, slot7 in ipairs(pg.world_help_data.all) do
		if pg.world_help_data[slot7].stage <= slot2 then
			table.insert(slot0.titles, slot7)

			if slot0.contextData.titleId == slot7 then
				slot1 = #slot0.titles
			end
		end
	end

	slot0.groupList:align(#slot0.titles)
	setActive(slot0.rtScroll, #slot0.titles > 0)

	if #slot0.titles > 0 then
		if slot1 then
			triggerToggle(slot0.groupList.container:GetChild(slot1 - 1), true)
			slot0:setCurPage(slot0:getPageIndex(slot0.contextData.pageId))
		else
			triggerToggle(slot0.groupList.container:GetChild(0), true)
		end
	end
end

slot0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.rtScroll))
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
