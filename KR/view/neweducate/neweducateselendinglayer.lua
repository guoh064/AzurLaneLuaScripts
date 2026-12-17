slot0 = class("NewEducateSelEndingLayer", import("view.newEducate.base.NewEducateBaseUI"))

slot0.getUIName = function(slot0)
	return "NewEducateSelEndingUI"
end

slot0.init = function(slot0_1)
	local slot1
	slot0_1.rootTF = slot0_1._tf:Find("root")
	slot0_1.blurPanel = slot0_1.rootTF:Find("bg")
	slot0_1.scrollrect = slot0_1.blurPanel:Find("window/view")
	slot1 = slot0_1.blurPanel:Find("window/view/content")
	slot0_1.uiList = UIItemList.New(slot1, slot1:Find("tpl"))

	slot0_1.uiList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("selected"), slot0_1.selectedIdx == slot1 + 1)
		end
	end)

	slot0_1.sureBtn = slot0_1.blurPanel:Find("window/sure_btn")

	setText(slot0_1.sureBtn:Find("Image"), i18n("word_ok"))
end

slot0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1.blurPanel, {
		groupDelta = 1,
		pbList = {
			slot0_1.blurPanel
		}
	})
	onButton(slot0_1, slot0_1.sureBtn, function ()
		slot0_1:emit(NewEducateSelEndingMediator.ON_SELECT_ENDING, slot0_1.endingList[slot0_1.selectedIdx])
	end, SFX_PANEL)

	slot0_1.selectedIdx = 1

	slot0_1:RefreshView()
end

slot0.InitItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot3_1
	slot3_1 = slot1 + 1
	slot4 = slot0_1.endingList[slot3_1]
	slot5 = pg.child2_ending[slot4]

	setScrollText(slot2:Find("name_mask/name"), slot5.name)
	LoadImageSpriteAsync("neweducateicon/" .. slot5.pic_preview, "", slot2:Find("Image"))
	setActive(slot2:Find("complete"), table.contains(slot0_1.completeList, slot4))
	onButton(slot0_1, slot2, function ()
		slot0_1.selectedIdx = slot3_1

		slot0_1.uiList:align(#slot0_1.endingList)
	end, SFX_PANEL)
end

slot0.RefreshView = function(slot0_1)
	slot0_1.endingList = slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.ENDING):GetEndings()
	slot0_1.completeList = slot0_1.contextData.char:GetPermanentData():GetFinishedEndings()

	table.sort(slot0_1.endingList, CompareFuncs({
		function (slot0)
			return table.contains(slot0_1.completeList, slot0) and 1 or 0
		end,
		function (slot0)
			return -slot0
		end
	}))
	slot0_1.uiList:align(#slot0_1.endingList)
	scrollTo(slot0_1.scrollrect, slot0_1.uiList.container.rect.width / 2, 0)
end

slot0.OnSelDone = function(slot0_1, slot1)
	NewEducateHelper.PlaySpecialStory(pg.child2_ending[slot1].performance, function ()
		slot0_1:closeView()
	end, true)
end

slot0.onBackPressed = function(slot0)
end

slot0.willExit = function(slot0)
	existCall(slot0.contextData.onExit)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
end

return slot0
