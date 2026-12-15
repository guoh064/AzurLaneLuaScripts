local slot0_0
slot0_0 = class("DreamlandHotSpringPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "DreamlandHotSpringUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.slots = {}
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("bg/list"), slot0._tf:Find("bg/list/tpl"))
	slot0.iconList = {
		"icon_1",
		"icon_2",
		"icon_3"
	}

	setText(slot0._tf:Find("bg/list/tpl/lock/Text"), i18n("dreamland_spring_lock_tip"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	slot0_1:bind(DreamlandScene.ON_SPRING_DATA_UPDATE, function (slot0, slot1)
		slot0_1:UpdateSpringActUpdate(slot1.data)
	end)
	slot0_1:InitSlots()
end

slot0_0.UpdateSpringActUpdate = function(slot0, slot1)
	if not slot0:isShowing() then
		return
	end

	slot0:Flush(slot1)
end

slot0_0.InitSlots = function(slot0_1)
	local slot1
	slot1 = slot0_1.uiItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateSlot(slot2, slot1)
		end
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:Flush(slot1)
end

slot0_0.Flush = function(slot0, slot1)
	local slot2
	slot0.shipList = slot1:GetHotSpringData()
	slot2 = slot1:GetHotSpringMaxCnt()

	setText(slot0._tf:Find("bg/Text"), i18n("dreamland_spring_tip", slot1:GetHotSpringAddition()))

	slot0.gameData = slot1

	slot0.uiItemList:align(slot2)
end

slot0_0.UpdateSlot = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1, slot5_1
	slot3_1 = slot0_1.shipList[slot2_1 + 1]
	slot4_1 = slot0_1.gameData
	slot5_1 = slot4_1
	slot4_1 = slot4_1.IsLockSpringSlot(slot5_1, slot2_1 + 1)
	slot5_1 = slot3_1 and slot3_1 > 0

	setActive(slot1:Find("add"), not slot4_1 and not slot5_1)
	setActive(slot1:Find("ship"), not slot4_1 and slot5_1)
	setActive(slot1:Find("lock"), slot4_1)
	onButton(slot0_1, slot1, function ()
		local slot0
		if slot4_1 then
			return
		end

		slot0 = nil

		if slot5_1 then
			slot0 = getProxy(BayProxy):getShipById(slot3_1)
		end

		slot0_1:emit(DreamlandScene.ON_SPRING_OP)
		slot0_1:emit(DreamlandMediator.HOT_SPRING_OP, slot2_1 + 1, slot0_1.gameData:GetUnlockSpringCnt(), slot0)
	end, SFX_PANEL)

	if not slot5_1 then
		return
	end

	slot0_1:UpdateShipSlot(slot1, slot3_1)
end

slot0_0.UpdateShipSlot = function(slot0, slot1, slot2)
	slot1:Find("ship"):GetComponent(typeof(Image)).sprite = LoadSprite("qicon/" .. getProxy(BayProxy):RawGetShipById(slot2):getPrefab())
	slot8 = slot1:Find("ship/icon"):GetComponent(typeof(Image))
	slot8.sprite = GetSpriteFromAtlas("ui/DlHotSpringUI_atlas", slot0.iconList[math.random(1, #slot0.iconList)])

	slot8:SetNativeSize()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
