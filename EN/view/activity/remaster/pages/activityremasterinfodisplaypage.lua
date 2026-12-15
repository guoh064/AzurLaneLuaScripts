local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("ActivityRemasterInfoDisplayPage", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0.getUIName = function(slot0)
	return "ActivityRemasterInfoDisplayPage"
end

slot0.OnLoaded = function(slot0)
	slot0.toggles = {
		[slot1_0] = slot0._tf:Find("window/middle/toggles/ship"),
		[slot2_0] = slot0._tf:Find("window/middle/toggles/es"),
		[slot3_0] = slot0._tf:Find("window/middle/toggles/other")
	}
	slot0.uiItemList = {
		[slot1_0] = UIItemList.New(slot0._tf:Find("window/middle/view/ship/content"), slot0._tf:Find("window/middle/view/ship/content/ship_tpl")),
		[slot2_0] = UIItemList.New(slot0._tf:Find("window/middle/view/es/content"), slot0._tf:Find("window/middle/view/es/content/ship_tpl")),
		[slot3_0] = UIItemList.New(slot0._tf:Find("window/middle/view/other/content"), slot0._tf:Find("window/middle/view/es/content/ship_tpl"))
	}

	setText(slot0._tf:Find("window/middle/title_bg/Text"), i18n("ActivityRemasterCore_award_preview_title"))

	slot0.awardPage = ActivityRemasterInfoAwardPage.New(slot0._tf, slot0.event)
end

slot0.OnInit = function(slot0)
	slot0:CommonSetting({})
end

slot0.Show = function(slot0, slot1, slot2, slot3)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.onConfirm = slot3
	slot0.remasterData = ActivityRemasterData.New({
		id = slot1
	})

	setText(slot0._tf:Find("window/middle/content"), slot2)
	setActive(slot0._tf, true)
	slot0:InitToggles()
	triggerToggle(slot0.toggles[slot1_0], true)
end

slot0.Hide = function(slot0, slot1)
	if not slot0._tf then
		return
	end

	setActive(slot0._tf, false)

	slot0.onConfirm = nil

	if slot0.awardPage and slot0.awardPage:GetLoaded() then
		slot0.awardPage:Hide()
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().OverlayMain)
end

slot4_0 = function(slot0, slot1)
	local slot2
	slot2 = ""

	if slot1 == slot1_0 then
		slot2 = slot0:GetShipOwnStr()
	elseif slot1 == slot2_0 then
		slot2 = slot0:GetEsOwnStr()
	elseif slot1 == slot3_0 then
		slot2 = slot0:GetOtherOwnStr()
	end

	return ({
		[slot1_0] = i18n("ActivityRemasterCore_award_preview_ship", slot2),
		[slot2_0] = i18n("ActivityRemasterCore_award_preview_es", slot2),
		[slot3_0] = i18n("ActivityRemasterCore_award_preview_other", slot2)
	})[slot1]
end

slot0.InitToggles = function(slot0_1)
	for slot4_1, slot5_1 in pairs(slot0_1.toggles) do
		local slot6_1
		slot6_1 = slot4_0(slot0_1.remasterData, slot4_1)

		onToggle(slot0_1, slot5_1, function (slot0)
			setText(slot5_1:Find("Text"), setColorStr(slot6_1, slot0 and COLOR_WHITE or "#393a3c"))

			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)
		setText(slot5_1:Find("Text"), setColorStr(slot6_1, "#393a3c"))
	end
end

slot0.GetDisplayData = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = slot0.remasterData

	if slot1 == slot1_0 then
		slot2 = slot3:GetRawCollectableShipIdList()
	elseif slot1 == slot2_0 then
		slot2 = slot3:GetRawCollectableEsList()
	elseif slot1 == slot3_0 then
		slot2 = slot3:GetRawCollectableOtherList()
	end

	return slot2
end

slot0.SwitchPage = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = slot0_1.uiItemList[slot1_1]
	slot3_1 = slot0_1:GetDisplayData(slot1_1)

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			if slot1_1 == slot1_0 then
				slot0_1:UpdateShipCard(slot2, slot3_1[slot1 + 1])
			elseif slot1_1 == slot2_0 or slot1_1 == slot3_0 then
				slot0_1:UpdateItemCard(slot2, slot3_1[slot1 + 1])
			end
		end
	end)
	slot2:align(#slot3_1)
	scrollToBottom(slot2.container.parent)
end

slot0.UpdateShipCard = function(slot0_1, slot1, slot2_1)
	local slot4, slot7, slot8, slot5_1
	slot4 = slot2_1:GetRawDropData()[2]
	slot5_1 = ShipGroup.getDefaultShipConfig(slot4)
	slot7 = pg.ship_skin_template[slot5_1.skin_id]

	GetImageSpriteFromAtlasAsync("shipYardIcon/" .. slot7.painting, slot7.painting, slot1:Find("tpl/ico"))

	slot8 = getProxy(CollectionProxy)

	setActive(slot1:Find("tpl/mask"), slot8:getShipGroup(slot4))
	setScrollText(slot1:Find("name/mask/Text"), slot5_1.name)
	onButton(slot0_1, slot1, function ()
		local slot0
		slot0 = slot5_1.id

		slot0_1:OpenDesc(slot2_1)
	end, SFX_PANEL)
end

slot0.UpdateItemCard = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = Drop.Create(slot2_1:GetRawDropData())

	updateDrop(slot1:Find("award"), slot3)
	setScrollText(slot1:Find("name/mask/Text"), slot3.cfg.name)
	setActive(slot1:Find("award/mask"), slot3:getOwnedCount() > 0)
	onButton(slot0_1, slot1, function ()
		slot0_1:OpenDesc(slot2_1)
	end, SFX_PANEL)
end

slot0.OpenDesc = function(slot0, slot1)
end

slot0.CommonSetting = function(slot0_1, slot1_1)
	local slot2, slot3, slot9
	setText(slot0_1._tf:Find("window/top/title"), slot1_1.title or i18n("words_information"))

	slot0_1.hideCall = function()
		slot0_1.hideCall = nil

		existCall(slot1_1.onClose)
	end

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		existCall(slot0_1.hideCall)
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("window/top/btn_close"), function ()
		existCall(slot0_1.hideCall)
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.confirmCall = function()
		slot0_1.confirmCall = nil

		existCall(slot0_1.onConfirm)
	end

	if not slot1_1.btnList then
		slot2 = {}
		slot2[1] = {
			type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.cancel,
			name = i18n("msgbox_text_cancel"),
			func = function ()
				existCall(slot0_1.hideCall)
			end,
			sound = SFX_CANCEL
		}
		slot2[2] = {
			type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
			name = i18n("msgbox_text_confirm"),
			func = function ()
				existCall(slot0_1.confirmCall)
			end,
			sound = SFX_CONFIRM
		}
	end

	slot3 = slot0_1._tf
	slot3 = slot3:Find("window/bottom/button_container")

	eachChild(slot3, function (slot0)
		setActive(slot0, false)
	end)

	for slot7, slot8_1 in ipairs(slot2) do
		slot9 = slot3:Find(slot8_1.type)

		if slot9:GetSiblingIndex() < slot3.childCount - slot7 + 1 then
			slot9:SetAsLastSibling()
			setActive(slot9, true)
		else
			slot9 = cloneTplTo(slot9, slot3, slot9.name)
		end

		setText(slot9:Find("Text"), slot8_1.name)
		onButton(slot0_1, slot9, function ()
			existCall(slot8_1.func)
			slot0_1:Hide()
		end, slot8_1.sound or SFX_CONFIRM)
	end
end

slot0.onBackPressed = function(slot0)
	if slot0.awardPage and slot0.awardPage:GetLoaded() and slot0.awardPage:isShowing() then
		slot0.awardPage:Hide()

		return
	end

	slot0:Hide()
end

slot0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	if slot0.awardPage and slot0.awardPage:GetLoaded() then
		slot0.awardPage:Destroy()
	end

	slot0.awardPage = nil
end

return slot0
