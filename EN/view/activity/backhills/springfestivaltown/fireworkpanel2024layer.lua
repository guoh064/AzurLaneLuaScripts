local slot0_0
slot0_0 = class("FireworkPanel2024Layer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "FireworkPanelUI"
end

slot0_0.init = function(slot0)
	slot0.leftPanel = slot0._tf:Find("main/left_panel")
	slot0.rightPanel = slot0._tf:Find("main/right_panel")
	slot0.fireBtn = slot0.rightPanel:Find("fire_btn")

	setText(slot0.rightPanel:Find("tip"), i18n("activity_yanhua_tip7"))

	slot0.leftItem = slot0.leftPanel:Find("scrollrect/content/item_tpl")
	slot0.leftItems = slot0.leftPanel:Find("scrollrect/content")
	slot0.leftUIList = UIItemList.New(slot0.leftItems, slot0.leftItem)
	slot0.rightItem = slot0.rightPanel:Find("content/item_tpl")
	slot0.rightItems = slot0.rightPanel:Find("content")
	slot0.rightUIList = UIItemList.New(slot0.rightItems, slot0.rightItem)
	slot0.arrowsTF = slot0.rightPanel:Find("arrows")

	slot0:initData()
end

slot0_0.initData = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_FIREWORK)

	assert(slot1 and not slot1:isEnd(), "烟花活动(type92)已结束")

	slot0.unlockCount = slot1:getData1()
	slot0.unlockIds = slot1:getData1List()
	slot0.allIds = pg.activity_template[slot1.id].config_data[3]
	slot0.actId = slot1.id
	slot0.playerId = getProxy(PlayerProxy):getData().id
	slot0.orderIds = slot0:getLocalData()
end

slot0_0.getLocalData = function(slot0)
	local slot1, slot6
	slot1 = {}

	for slot5 = 1, #slot0.allIds do
		slot6 = PlayerPrefs.GetInt("fireworks_" .. slot0.actId .. "_" .. slot0.playerId .. "_pos_" .. slot5)

		if slot6 ~= 0 then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.setLocalData = function(slot0)
	for slot4 = 1, #slot0.allIds do
		PlayerPrefs.SetInt("fireworks_" .. slot0.actId .. "_" .. slot0.playerId .. "_pos_" .. slot4, slot0.orderIds[slot4] or 0)
	end
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("main/mask"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
	onButton(slot0_1, slot0_1.rightPanel:Find("close_btn"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
	onButton(slot0_1, slot0_1.fireBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
	slot0_1:initLeft()
	slot0_1:initRight()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.initLeft = function(slot0_1)
	setActive(slot0_1.leftPanel:Find("empty"), #slot0_1.unlockIds == 0)
	setActive(slot0_1.leftPanel:Find("scrollrect"), #slot0_1.unlockIds > 0)
	slot0_1.leftUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot4 = "lock"

			if slot3 <= #slot0_1.unlockIds then
				slot4 = tostring(slot0_1.unlockIds[slot3])
			end

			slot2.name = slot4

			if slot4 == "lock" then
				setActive(slot2:Find("firework"), false)
			else
				local slot5_2, slot8_2
				slot5_2 = tonumber(slot2.name)
				slot6 = slot2:Find("firework/icon")
				slot7 = slot2:Find("firework/selected")

				setActive(slot2:Find("firework"), true)

				slot8_2 = table.contains(slot0_1.orderIds, slot5_2)

				setActive(slot7, slot8_2)
				GetImageSpriteFromAtlasAsync(Item.getConfigData(slot5_2).icon, "", slot6)
				onButton(slot0_1, slot2, function ()
					slot0_1:onLeftClick(slot5_2, slot8_2)
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.leftUIList:align(#slot0_1.allIds)
end

slot0_0.initRight = function(slot0_1)
	for slot4 = 1, #slot0_1.allIds - 2 do
		cloneTplTo(slot0_1.arrowsTF:Find("tpl"), slot0_1.arrowsTF)
	end

	slot0_1.rightUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot4 = "null"

			if slot3 <= #slot0_1.orderIds then
				slot4 = tostring(slot0_1.orderIds[slot3])
			end

			slot2.name = slot4
			slot5 = slot2:Find("icon")

			setActive(slot2:Find("add"), slot4 == "null")

			if slot4 == "null" then
				setActive(slot5, false)
			else
				local slot6_2
				slot6_2 = tonumber(slot2.name)

				setActive(slot5, true)
				GetImageSpriteFromAtlasAsync(Item.getConfigData(slot6_2).icon, "", slot5)
				onButton(slot0_1, slot5, function ()
					slot0_1:onRightClick(slot6_2)
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.rightUIList:align(#slot0_1.allIds)
end

slot0_0.onLeftClick = function(slot0, slot1, slot2)
	if slot2 then
		table.removebyvalue(slot0.orderIds, slot1)
	else
		table.insert(slot0.orderIds, slot1)
	end

	slot0:setLocalData()
	slot0.leftUIList:align(#slot0.allIds)
	slot0.rightUIList:align(#slot0.allIds)
end

slot0_0.onRightClick = function(slot0, slot1)
	table.removebyvalue(slot0.orderIds, slot1)
	slot0:setLocalData()
	slot0.leftUIList:align(#slot0.allIds)
	slot0.rightUIList:align(#slot0.allIds)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
