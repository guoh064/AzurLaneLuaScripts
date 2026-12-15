local slot0_0
slot0_0 = class("BuildShipRemindLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BuildShipRemindUI"
end

slot0_0.setShips = function(slot0, slot1)
	slot0.ships = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._tf
	slot1 = slot1:Find("window")

	setText(slot1:Find("top/bg/infomation/title"), i18n("title_info"))

	slot0_1.btnBack = slot1:Find("top/btnBack")
	slot0_1.btnConfirm = slot1:Find("button_container/confirm")
	slot3 = slot0_1.btnConfirm

	setText(slot3:Find("pic"), i18n("text_confirm"))

	slot2 = slot1:Find("item_panel")

	setText(slot2:Find("word/Text"), i18n("last_building_not_shown"))

	slot0_1.toggleLock = slot2:Find("lock_toggle")
	slot3 = slot2:Find("scrollview")
	slot0_1.shipItemList = UIItemList.New(slot3, slot3:Find("item_tpl"))
	slot4 = slot0_1.shipItemList

	slot4:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.ships[slot1]
			slot4_2 = {
				count = 1,
				type = DROP_TYPE_SHIP,
				id = slot3_2.configId,
				virgin = slot3_2.virgin
			}

			updateDrop(slot2:Find("IconTpl"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot4_2)
			end, SFX_PANEL)
			onLongPressTrigger(slot0_1, slot2, function ()
				slot0_1:emit(BuildShipRemindMediator.SHOW_NEW_SHIP, slot3_2)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.didEnter = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:exitCheck()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:exitCheck()
	end, SFX_CONFIRM)
	onToggle(slot0_1, slot0_1.toggleLock, function (slot0)
		slot0_1.isLockNew = slot0
	end, SFX_PANEL)
	triggerToggle(slot0_1.toggleLock, false)
	slot0_1.shipItemList:align(#slot0_1.ships)
end

slot0_0.exitCheck = function(slot0_1)
	local slot1
	slot1 = {}

	if slot0_1.isLockNew then
		local slot2_1
		slot2_1 = underscore(slot0_1.ships):chain():filter(function (slot0)
			return slot0.virgin
		end):map(function (slot0)
			return slot0.id
		end):value()

		if #slot2_1 > 0 then
			table.insert(slot1, function (slot0)
				slot0_1:emit(BuildShipRemindMediator.ON_LOCK, slot2_1, Ship.LOCK_STATE_LOCK, slot0)
			end)
		end
	end

	seriesAsync(slot1, function ()
		slot0_1:closeView()
	end)
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
