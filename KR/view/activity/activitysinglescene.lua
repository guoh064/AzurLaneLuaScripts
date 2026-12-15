local slot0_0
slot0_0 = class("ActivitySingleScene", import("..base.BaseUI"))
slot0_0.EXIT = "exit"

slot0_0.preload = function(slot0, slot1)
	slot1()
end

slot0_0.getResource = function(slot0)
	local slot1, slot2
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = slot0.contextData.activity

	if not slot2 and slot0.contextData.id then
		slot2 = getProxy(ActivityProxy):getActivityById(slot0.contextData.id)
	end

	if slot2 and not slot2:isEnd() then
		table.insertto(slot1, slot2:getPageABNames())
	end

	return slot1
end

slot0_0.getUIName = function(slot0)
	return "ActivitySingleUI"
end

slot0_0.init = function(slot0)
	slot0.shareData = ActivityShareData.New()
	slot0.pageContainer = slot0._tf

	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:bind(slot0_0.EXIT, function (slot0)
		slot0_1:emit(slot0_0.ON_BACK)
	end)
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.shareData:SetPlayer(slot1)
end

slot0_0.setFlagShip = function(slot0, slot1)
	slot0.shareData:SetFlagShip(slot1)
end

slot0_0.updateTaskLayers = function(slot0)
	if not slot0.activity then
		return
	end

	slot0:updateActivity(slot0.activity)
end

slot0_0.selectActivity = function(slot0, slot1)
	local slot2
	slot0.activity = slot1
	slot2 = slot1:getConfig("page_info")

	if slot2.class_name and not slot1:isEnd() then
		slot0.actPage = import("view.activity.subPages." .. slot2.class_name).New(slot0.pageContainer, slot0.event, slot0.contextData)

		if slot0.actPage:UseSecondPage(slot1) then
			slot0.actPage:SetUIName(slot2.ui_name2)
		else
			slot0.actPage:SetUIName(slot2.ui_name)
		end

		slot0.actPage:SetShareData(slot0.shareData)
		slot0.actPage:Load()
		slot0.actPage:ActionInvoke("Flush", slot0.activity)
		slot0.actPage:ActionInvoke("ShowOrHide", true)
	end
end

slot0_0.updateActivity = function(slot0, slot1)
	if ActivityConst.PageIdLink[slot1.id] then
		slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.PageIdLink[slot1.id])
	end

	if slot1:isShow() and slot1:isCorePage(slot0.contextData.coreName or "") and not slot1:isEnd() and slot0.activity and slot0.activity.id == slot1.id then
		slot0.activity = slot1

		slot0.actPage:ActionInvoke("Flush", slot1)
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0.actPage:ActionInvoke("onBackPressed")
	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.willExit = function(slot0)
	slot0.shareData = nil

	if slot0.actPage then
		slot0.actPage:Destroy()
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
