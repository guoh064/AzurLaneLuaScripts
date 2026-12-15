local slot0_0
slot0_0 = class("CrusingWindowLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CrusingWindowUI"
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2
	slot2 = getProxy(ActivityProxy)

	GetSpriteFromAtlasAsync("crusingwindow/map_20" .. pg.battlepass_event_pt[slot2:getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING).id].map_name, "", function (slot0)
		slot0_1.windowSprite = slot0

		slot1_1()
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0_0.super.getResource(slot0)
	slot3 = ipairs
	slot4 = {
		"crusingwindow"
	} or {}

	for slot6, slot7 in slot3(slot4) do
		if not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.init = function(slot0_1)
	local slot2_1
	setImageSprite(slot0_1._tf:Find("panel"), slot0_1.windowSprite, true)

	slot0_1.rtBg = slot0_1._tf:Find("bg")
	slot0_1.btnBack = slot0_1._tf:Find("panel/btn_back")
	slot0_1.btnGo = slot0_1._tf:Find("panel/btn_go")
	slot0_1.itemContent = slot0_1._tf:Find("panel/content")
	slot2_1 = pg.battlepass_event_pt[getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING).id].equip_skin
	slot2_1 = slot2_1 or {}
	slot0_1.itemList = UIItemList.New(slot0_1.itemContent, slot0_1.itemContent:GetChild(0))

	slot0_1.itemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = {}
			slot3_2.type, slot3_2.id, slot3_2.count = unpack(slot2_1[slot1])

			updateDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.itemList:align(#slot2_1)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnGo, function ()
		slot0_1:emit(CrusingWindowMediator.GO_CRUSING)
	end, SFX_CONFIRM)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
