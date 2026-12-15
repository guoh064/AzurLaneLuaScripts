local slot0_0
slot0_0 = class("Dorm3dCollectionLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dCollectionUI"
end

slot0_0.SetApartment = function(slot0, slot1)
	slot0.contextData.apartment = slot1
end

slot0_0.SetRoom = function(slot0, slot1)
	slot0.room = getProxy(ApartmentProxy):getRoom(slot1)
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_PANEL)

	slot1 = slot0_1._tf:Find("window")

	eachChild(slot1:Find("toggles"), function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1:SetPage(slot0_2.name)
			end
		end, SFX_PANEL)
	end)

	slot2 = slot1:Find("content")
	slot0_1.memoryView = Dorm3dMemorySubView.New(slot2:Find("memory"), slot0_1.event, slot0_1.contextData)
	slot0_1.collectItemView = Dorm3dCollectionItemSubView.New(slot2:Find("item"), slot0_1.event, slot0_1.contextData)

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.SetPage = function(slot0, slot1)
	for slot5, slot6 in pairs({
		memory = slot0.memoryView,
		item = slot0.collectItemView
	}) do
		if slot5 == slot1 then
			slot6:Show()
		else
			slot6:Hide()
		end
	end
end

slot0_0.didEnter = function(slot0)
	if slot0.room:isPersonalRoom() then
		triggerToggle(slot0._tf:Find("window/toggles/memory"), true)
	else
		triggerToggle(slot0._tf:Find("window/toggles/item"), true)
		setActive(slot0._tf:Find("window/toggles/memory"), false)
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.memoryView:Dispose()
	slot0.collectItemView:Dispose()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
