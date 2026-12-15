local slot0_0
slot0_0 = class("CombatSkinInfoLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CombatSkinInfoUI"
end

slot0_0.init = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.closeBtn = slot0._tf:Find("display/top/btnBack")
	slot0.confirm = slot0._tf:Find("display/actions/confirm")
	slot0.skinViewTF = slot0._tf:Find("display")
	slot0.toggleList = UIItemList.New(slot0._tf:Find("display/info/display_panel/combat_skin/elementList"), slot0._tf:Find("display/info/display_panel/combat_skin/elementList/main"))

	setText(slot0.confirm:Find("upgrade"), i18n("text_consume"))
	setText(slot0._tf:Find("display/top/bg/infomation/title"), i18n("words_information"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirm, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	slot0_1:InitPanel()
end

slot0_0.InitPanel = function(slot0_1)
	local slot2, slot4, slot8, slot1_1, slot5_1
	slot1_1 = slot0_1.contextData.skinID
	slot2 = pg.item_data_battleui[slot1_1]
	slot4 = slot0_1.skinViewTF:Find("info/display_panel/desc/Text")

	setText(slot0_1.skinViewTF:Find("info/display_panel/name_container/name"), slot2.name)
	setText(slot4, slot2.desc)

	slot5_1 = slot2.rare_display

	slot0_1.toggleList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot5_1[slot1 + 1]

			GetImageSpriteFromAtlasAsync("ui/combatskinrare", CombatSkinConst.TYPE_ICON_NAME[slot3], slot2:Find("icon"), true)
			setScrollText(slot2:Find("TextMask/Text"), i18n("battleui_display" .. slot3))
		end
	end)
	slot0_1.toggleList:align(#slot5_1)
	onButton(slot0_1, slot0_1.skinViewTF:Find("info/play_btn"), function ()
		slot0_1.combatPreview = CombatPreviewLayer.New(pg.UIMgr.GetInstance().OverlayMain)

		slot0_1.combatPreview:ExecuteAction("Show", slot1_1, function ()
			slot0_1.combatPreview:Destroy()

			slot0_1.combatPreview = nil
		end)
	end, SPX_PANEL)

	slot8 = slot0_1.skinViewTF:Find("info/equip")

	updateDrop(slot8, Drop.New({
		count = 1,
		type = DROP_TYPE_COMBAT_UI_STYLE,
		id = slot1_1
	}))
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.combatPreview then
		slot0.combatPreview:Destroy()

		slot0.combatPreview = nil
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

return slot0_0
