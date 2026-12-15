local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0
pg = pg or {}
slot0_0 = pg
slot1_0 = singletonClass("MsgboxMgr")
slot0_0.MsgboxMgr = slot1_0
slot1_0.BUTTON_BLUE = 1
slot1_0.BUTTON_GRAY = 2
slot1_0.BUTTON_RED = 3
slot1_0.BUTTON_MEDAL = 4
slot1_0.BUTTON_RETREAT = 5
slot1_0.BUTTON_PREPAGE = 6
slot1_0.BUTTON_NEXTPAGE = 7
slot1_0.BUTTON_BLUE_WITH_ICON = 8
slot1_0.BUTTON_YELLOW = 9
slot1_0.TITLE_INFORMATION = "infomation"
slot1_0.TITLE_SETTING = "setting"
slot1_0.TITLE_WARNING = "warning"
slot1_0.TITLE_OBTAIN = "obtain"
slot1_0.TITLE_CADPA = "cadpa"
slot1_0.TEXT_CANCEL = "text_cancel"
slot1_0.TEXT_CONFIRM = "text_confirm"
MSGBOX_TYPE_NORMAL = 1
MSGBOX_TYPE_INPUT = 2
MSGBOX_TYPE_SINGLE_ITEM = 3
MSGBOX_TYPE_EXCHANGE = 4
MSGBOX_TYPE_DROP_ITEM = 5
MSGBOX_TYPE_ITEM_BOX = 6
MSGBOX_TYPE_HELP = 7
MSGBOX_TYPE_SECONDPWD = 8
MSGBOX_TYPE_OBTAIN = 9
MSGBOX_TYPE_ITEMTIP = 10
MSGBOX_TYPE_JUST_FOR_SHOW = 11
MSGBOX_TYPE_MONTH_CARD_TIP = 12
MSGBOX_TYPE_WORLD_RESET = 13
MSGBOX_TYPE_WORLD_STAMINA_EXCHANGE = 14
MSGBOX_TYPE_STORY_CANCEL_TIP = 15
MSGBOX_TYPE_META_SKILL_UNLOCK = 16
MSGBOX_TYPE_CONFIRM_REFORGE_SPWEAPON = 17
MSGBOX_TYPE_ACCOUNTDELETE = 18
MSGBOX_TYPE_STRENGTHEN_BACK = 19
MSGBOX_TYPE_CONTENT_ITEMS = 20
MSGBOX_TYPE_BLUEPRINT_UNLOCK_ITEM = 21
MSGBOX_TYPE_CONFIRM_DELETE = 22
MSGBOX_TYPE_SUBPATTERN = 23
MSGBOX_TYPE_FILE_DOWNLOAD = 24
MSGBOX_TYPE_LIKN_COLLECT_GUIDE = 25
MSGBOX_TYPE_DROP_ITEM_ESKIN = 26
slot1_0.enable = false
slot2_0 = require("Mgr.const.MsgboxBtnNameMap")

slot1_0.Init = function(slot0_1, slot1_1)
	print("initializing msgbox manager...")
	LoadAnyAsync("ui/MsgBox", "", typeof(GameObject), function (slot0)
		local slot1
		slot0_1._go = slot0

		slot0_1._go:SetActive(false)

		slot0_1._tf = slot0_1._go.transform

		slot0_1._tf:SetParent(slot0_0.UIMgr.GetInstance().OverlayMain, false)

		slot0_1._window = slot0_1._tf:Find("window")

		setActive(slot0_1._window, true)

		slot0_1._top = slot0_1._window:Find("top")
		slot0_1._titleList = slot0_1._top:Find("bg")
		slot0_1._closeBtn = slot0_1._top:Find("btnBack")

		setText(slot0_1._titleList:Find("infomation/title"), i18n("words_information"))
		setText(slot0_1._titleList:Find("cadpa/title"), i18n("cadpa_tip1"))

		slot0_1._res = slot0_1._tf:Find("res")
		slot0_1._msgPanel = slot0_1._window:Find("msg_panel")
		slot0_1.contentText = slot0_1._msgPanel:Find("content"):GetComponent("RichText")

		slot0_1.contentText:AddSprite("diamond", slot0_1._res:Find("diamond"):GetComponent(typeof(Image)).sprite)
		slot0_1.contentText:AddSprite("gold", slot0_1._res:Find("gold"):GetComponent(typeof(Image)).sprite)
		slot0_1.contentText:AddSprite("oil", slot0_1._res:Find("oil"):GetComponent(typeof(Image)).sprite)
		slot0_1.contentText:AddSprite("world_money", slot0_1._res:Find("world_money"):GetComponent(typeof(Image)).sprite)
		slot0_1.contentText:AddSprite("port_money", slot0_1._res:Find("port_money"):GetComponent(typeof(Image)).sprite)
		slot0_1.contentText:AddSprite("guildicon", slot0_1._res:Find("guildicon"):GetComponent(typeof(Image)).sprite)

		slot0_1._exchangeShipPanel = slot0_1._window:Find("exchange_ship_panel")
		slot0_1._itemPanel = slot0_1._window:Find("item_panel")
		slot0_1._itemText = slot0_1._itemPanel:Find("Text"):GetComponent(typeof(Text))
		slot0_1._itemListItemContainer = slot0_1._itemPanel:Find("scrollview/list")
		slot0_1._itemListItemTpl = slot0_1._itemListItemContainer:Find("item")
		slot0_1._eskinPanel = slot0_1._window:Find("eskin_panel")
		slot0_1._eskinText = slot0_1._eskinPanel:Find("Text"):GetComponent(typeof(Text))
		slot0_1._eskinListItemContainer = slot0_1._eskinPanel:Find("scrollview/list")
		slot0_1._eskinListItemTpl = slot0_1._eskinListItemContainer:Find("item")
		slot0_1._sigleItemPanel = slot0_1._window:Find("single_item_panel")
		slot0_1._singleItemshipTypeTF = slot0_1._sigleItemPanel:Find("display_panel/name_container/shiptype")
		slot0_1.singleItemIntro = slot0_1._sigleItemPanel:Find("display_panel/desc/Text")
		slot1 = slot0_1.singleItemIntro:GetComponent("RichText")

		slot1:AddSprite("diamond", slot0_1._res:Find("diamond"):GetComponent(typeof(Image)).sprite)
		slot1:AddSprite("gold", slot0_1._res:Find("gold"):GetComponent(typeof(Image)).sprite)
		slot1:AddSprite("oil", slot0_1._res:Find("oil"):GetComponent(typeof(Image)).sprite)
		slot1:AddSprite("world_money", slot0_1._res:Find("world_money"):GetComponent(typeof(Image)).sprite)
		slot1:AddSprite("port_money", slot0_1._res:Find("port_money"):GetComponent(typeof(Image)).sprite)
		slot1:AddSprite("world_boss", slot0_1._res:Find("world_boss"):GetComponent(typeof(Image)).sprite)

		slot0_1._singleItemSubIntroTF = slot0_1._sigleItemPanel:Find("sub_intro")

		setText(slot0_1._sigleItemPanel:Find("ship_group/locked/Text"), i18n("tag_ship_locked"))
		setText(slot0_1._sigleItemPanel:Find("ship_group/unlocked/Text"), i18n("tag_ship_unlocked"))

		slot0_1._inputPanel = slot0_1._window:Find("input_panel")
		slot0_1._inputTitle = slot0_1._inputPanel:Find("label"):GetComponent(typeof(Text))
		slot0_1._inputTF = slot0_1._inputPanel:Find("InputField")
		slot0_1._inputField = slot0_1._inputTF:GetComponent(typeof(InputField))
		slot0_1._placeholderTF = slot0_1._inputTF:Find("Placeholder"):GetComponent(typeof(Text))
		slot0_1._inputConfirmBtn = slot0_1._inputPanel:Find("btns/confirm_btn")
		slot0_1._inputCancelBtn = slot0_1._inputPanel:Find("btns/cancel_btn")
		slot0_1._helpPanel = slot0_1._window:Find("help_panel")
		slot0_1._helpBgTF = slot0_1._tf:Find("bg_help")
		slot0_1._helpList = slot0_1._helpPanel:Find("list")
		slot0_1._helpTpl = slot0_1._helpPanel:Find("list/help_tpl")
		slot0_1._worldResetPanel = slot0_1._window:Find("world_reset_panel")
		slot0_1._worldShopBtn = slot0_1._window:Find("world_shop_btn")
		slot0_1._remasterPanel = slot0_1._window:Find("remaster_info")
		slot0_1._obtainPanel = slot0_1._window:Find("obtain_panel")
		slot0_1._otherPanel = slot0_1._window:Find("other_panel")
		slot0_1._countSelect = slot0_1._window:Find("count_select")
		slot0_1._pageUtil = PageUtil.New(slot0_1._countSelect:Find("value_bg/left"), slot0_1._countSelect:Find("value_bg/right"), slot0_1._countSelect:Find("max"), slot0_1._countSelect:Find("value_bg/value"))
		slot0_1._countDescTxt = slot0_1._countSelect:Find("desc_txt")
		slot0_1._sliders = slot0_1._window:Find("sliders")
		slot0_1._discountInfo = slot0_1._sliders:Find("discountInfo")
		slot0_1._discountDate = slot0_1._sliders:Find("discountDate")
		slot0_1._discount = slot0_1._sliders:Find("discountInfo/discount")
		slot0_1._strike = slot0_1._sliders:Find("strike")
		slot0_1.stopRemindToggle = slot0_1._window:Find("stopRemind"):GetComponent(typeof(Toggle))
		slot0_1.stopRemindText = tf(slot0_1.stopRemindToggle.gameObject):Find("Label"):GetComponent(typeof(Text))
		slot0_1._btnContainer = slot0_1._window:Find("button_container")
		slot0_1._defaultSize = Vector2(930, 620)
		slot0_1._defaultHelpSize = Vector2(870, 480)
		slot0_1._defaultHelpPos = Vector2(0, -40)
		slot0_1.pools = {}
		slot0_1.panelDict = {}
		slot0_1.timers = {}

		slot1_1()
	end, true, true)
end

slot1_0.GetLoader = function(slot0)
	return slot0_0.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot1_0.getMsgBoxOb = function(slot0)
	return slot0._go
end

slot3_0 = function(slot0, slot1)
	slot0:commonSetting(slot1)
	SetActive(slot0._msgPanel, true)

	slot0.contentText.alignment = slot0.settings.alignment or TextAnchor.MiddleCenter
	slot0.contentText.fontSize = slot0.settings.fontSize or 36
	slot0.contentText.text = slot0.settings.content or ""

	slot0:Loaded(slot1)
end

slot4_0 = function(slot0_1, slot1_1)
	slot0_1:commonSetting(slot1_1)
	setActive(slot0_1._inputPanel, true)
	setActive(slot0_1._btnContainer, false)

	slot0_1._inputTitle.text = slot1_1.title or ""
	slot0_1._placeholderTF.text = slot1_1.placeholder or ""
	slot0_1._inputField.characterLimit = slot1_1.limit or 0

	setActive(slot0_1._inputCancelBtn, not slot1_1.hideNo)
	slot0_1:updateButton(slot0_1._inputCancelBtn, slot1_1.noText or slot1_0.TEXT_CANCEL)
	slot0_1:updateButton(slot0_1._inputConfirmBtn, slot1_1.yesText or slot1_0.TEXT_CONFIRM)
	onButton(slot0_1, slot0_1._inputCancelBtn, function ()
		slot0_1:hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._inputConfirmBtn, function ()
		if slot1_1.onYes then
			slot1_1.onYes(slot0_1._inputField.text)
		end

		slot0_1:hide()
	end, SFX_CONFIRM)
	slot0_1:Loaded(slot1_1)
end

slot5_0 = function(slot0, slot1_1)
	local slot2, slot3, slot5, slot6, slot7, slot8
	slot0:commonSetting(slot1_1)
	SetActive(slot0._exchangeShipPanel, true)
	setActive(findTF(slot0._exchangeShipPanel, "icon_bg/own"), false)
	updateDrop(slot0._exchangeShipPanel, slot1_1.drop)

	slot2 = slot0._exchangeShipPanel:Find("intro_view/Viewport/intro")

	SetActive(slot2, slot1_1.drop.type == DROP_TYPE_SHIP or slot1_1.drop.type == DROP_TYPE_RESOURCE or slot1_1.drop.type == DROP_TYPE_ITEM or slot1_1.drop.type == DROP_TYPE_FURNITURE or slot1_1.drop.type == DROP_TYPE_STRATEGY or slot1_1.drop.type == DROP_TYPE_SKIN or slot1_1.drop.type == DROP_TYPE_SKIN_TIMELIMIT)

	slot3 = slot0.settings.numUpdate

	setActive(slot0.singleItemIntro, slot3 == nil)
	setActive(slot0._countDescTxt, slot3 ~= nil)
	setText(slot0._exchangeShipPanel:Find("name_mode/name"), slot1_1.name or slot1_1.drop:getConfig("name") or "")
	setText(slot0._exchangeShipPanel:Find("name_mode/name/name"), getText(slot0._exchangeShipPanel:Find("name_mode/name")))

	slot5, slot6, slot7 = ShipWordHelper.GetWordAndCV(slot0_0.ship_data_statistics[slot1_1.drop.id].skin_id, ShipWordHelper.WORD_TYPE_DROP, nil, PLATFORM_CODE ~= PLATFORM_US)

	setText(slot2, slot7 or i18n("ship_drop_desc_default"))

	if slot1_1.intro then
		setText(slot2, slot1_1.intro)
	end

	if slot1_1.enabelYesBtn ~= nil then
		slot8 = slot0._btnContainer:GetChild(1)

		setButtonEnabled(slot8, slot1_1.enabelYesBtn)
		eachChild(slot8, function (slot0)
			GetOrAddComponent(slot0, typeof(CanvasGroup)).alpha = slot1_1.enabelYesBtn and 1 or 0.3
		end)
	end

	if slot1_1.show_medal then
		slot0:createBtn({
			sibling = 0,
			hideEvent = true,
			text = slot1_1.show_medal.desc,
			btnType = slot1_0.BUTTON_MEDAL,
			sound = SFX_UI_BUILDING_EXCHANGE
		})
	end

	slot0:Loaded(slot1_1)
end

slot6_0 = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot0_1:commonSetting(slot1)
	SetActive(slot0_1._itemPanel, true)
	setActive(slot0_1._itemText, slot1.content)

	slot0_1._itemText.text = slot1.content or ""
	slot2_1 = slot1.items
	slot3_1 = slot1.itemFunc

	UIItemList.StaticAlign(slot0_1._itemListItemContainer, slot0_1._itemListItemTpl, #slot2_1, function (slot0, slot1, slot2)
		local slot4, slot5
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1]
			slot5 = slot2:Find("IconTpl")

			updateDrop(slot5, slot3_2, {
				anonymous = slot3_2.anonymous,
				hideName = slot3_2.hideName
			})

			slot4 = slot2:Find("IconTpl/name")

			setText(slot4, shortenString(getText(slot4), 6))
			onButton(slot0_1, slot2, function ()
				if slot3_2.anonymous then
					return
				elseif slot3_1 then
					slot3_1(slot3_2)
				end
			end, SFX_UI_CLICK)
		end
	end)
	slot0_1:Loaded(slot1)
end

slot7_0 = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot0_1:commonSetting(slot1)
	SetActive(slot0_1._eskinPanel, true)
	setActive(slot0_1._eskinText, slot1.content)

	slot0_1._eskinText.text = slot1.content or ""
	slot2_1 = slot1.items
	slot3_1 = slot1.itemFunc

	UIItemList.StaticAlign(slot0_1._eskinListItemContainer, slot0_1._eskinListItemTpl, #slot2_1, function (slot0, slot1, slot2)
		local slot5
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1]
			slot5 = slot2:Find("IconTpl")

			updateDrop(slot5, slot3_2, {
				anonymous = slot3_2.anonymous,
				hideName = slot3_2.hideName
			})
			setText(slot2:Find("own/Text"), i18n("equip_skin_detail_count") .. slot3_2:getOwnedCount())
			onButton(slot0_1, slot2, function ()
				if slot3_2.anonymous then
					return
				elseif slot3_1 then
					slot3_1(slot3_2)
				end
			end, SFX_UI_CLICK)
		end
	end)
	slot0_1:Loaded(slot1)
end

slot8_0 = function(slot0, slot1)
	local slot4
	slot0:commonSetting(slot1)
	SetActive(slot0._sigleItemPanel, true)
	SetActive(slot0._sigleItemPanel:Find("ship_group"), false)
	SetActive(slot0._singleItemshipTypeTF, false)
	SetActive(slot0._sigleItemPanel:Find("left/detail"), false)
	setActive(slot0._sigleItemPanel:Find("combat_skin"), false)
	setActive(slot0._sigleItemPanel:Find("source_panel"), false)

	slot2 = slot0._sigleItemPanel:Find("display_panel"):GetComponent(typeof(RectTransform))
	slot2.sizeDelta = Vector2(slot2.sizeDelta.x, -114.5)
	slot3 = slot0.singleItemIntro

	SetActive(slot3, true)
	setText(slot3, slot1.content or "")

	slot4 = slot0._sigleItemPanel:Find("left/IconTpl")

	setText(slot4:Find("icon_bg/count"), "")
	SetActive(slot4:Find("icon_bg/startpl"), false)
	SetCompomentEnabled(slot4:Find("icon_bg"), typeof(Image), not slot1.hideIconBG)
	SetCompomentEnabled(slot4:Find("icon_bg/frame"), typeof(Image), not slot1.hideIconBG)
	setFrame(slot4:Find("icon_bg/frame"), slot1.frame or 1)
	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. (slot1.frame or 1), slot4:Find("icon_bg"))
	GetImageSpriteFromAtlasAsync(slot1.iconPath[1], slot1.iconPath[2] or "", slot4:Find("icon_bg/icon"))
	setText(slot0._sigleItemPanel:Find("display_panel/name_container/name/Text"), slot1.name or "")
	slot0:Loaded(slot1)
end

slot9_0 = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot0_1:commonSetting(slot1_1)
	SetActive(slot0_1._sigleItemPanel, true)

	slot2 = slot1_1.drop
	slot3 = slot0_1._sigleItemPanel:Find("left/IconTpl")

	setActive(slot3:Find("timelimit"), slot2.type == DROP_TYPE_SKIN_TIMELIMIT)
	updateDrop(slot3, slot2)
	setActive(slot0_1._singleItemshipTypeTF, slot2.type == DROP_TYPE_SHIP)
	setActive(slot0_1._sigleItemPanel:Find("combat_skin"), false)
	setActive(slot0_1._sigleItemPanel:Find("source_panel"), false)

	slot4 = slot0_1._sigleItemPanel:Find("display_panel"):GetComponent(typeof(RectTransform))
	slot4.sizeDelta = Vector2(slot4.sizeDelta.x, -114.5)

	if slot2.type == DROP_TYPE_SHIP then
		GetImageSpriteFromAtlasAsync("shiptype", shipType2print(slot2:getConfig("type")), slot0_1._singleItemshipTypeTF, false)
	elseif slot2.type == DROP_TYPE_ITEM then
		local slot6_1
		slot5 = ItemTipPanel.GetDropLackConfig(slot2)

		if slot5 then
			slot6_1 = slot5.description

			if not slot6_1 then
				slot6_1 = {}
			end
		end

		if #slot6_1 > 0 then
			slot4.sizeDelta = Vector2(slot4.sizeDelta.x, -170.5)

			UIItemList.StaticAlign(slot0_1._sigleItemPanel:Find("source_panel/Viewport/Content"), slot0_1._sigleItemPanel:Find("source_panel/Viewport/Content/sourceItem"), #slot6_1, function (slot0, slot1, slot2)
				local slot4, slot5, slot6, slot9
				if slot0 == UIItemList.EventUpdate then
					local slot7_2, slot8_2
					slot4, slot5, slot6 = unpack(slot6_1[slot1 + 1])

					setText(slot2:Find("desc"), slot4)
					setText(slot2:Find("btn/Text"), i18n("feast_res_window_go_label"))

					slot7_2, slot8_2 = unpack(slot5)
					slot9 = #slot7_2 > 0

					if slot6 and slot6 ~= 0 then
						slot9 = slot9 and getProxy(ActivityProxy):IsActivityNotEnd(slot6)
					end

					setActive(slot2:Find("btn"), slot9)
					onButton(slot0_1, slot2:Find("btn"), function ()
						ItemTipPanel.ConfigGoScene(slot7_2, slot8_2, function ()
							slot0_1:hide()
						end)
					end, SFX_PANEL)
				end
			end)
			setActive(slot0_1._sigleItemPanel:Find("source_panel"), true)
		else
			setActive(slot0_1._sigleItemPanel:Find("source_panel"), false)
		end
	elseif slot2.type == DROP_TYPE_COMBAT_UI_STYLE then
		local slot5_1
		slot4.sizeDelta = Vector2(slot4.sizeDelta.x, -170.5)
		slot5_1 = slot0_0.item_data_battleui[slot2.id].rare_display
		slot6 = UIItemList.New(slot0_1._sigleItemPanel:Find("combat_skin/elementList"), slot0_1._sigleItemPanel:Find("combat_skin/elementList/main"))

		slot6:make(function (slot0, slot1, slot2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot5_1[slot1 + 1]

				GetImageSpriteFromAtlasAsync("ui/combatskinrare", CombatSkinConst.TYPE_ICON_NAME[slot3], slot2:Find("icon"), true)
				setScrollText(slot2:Find("TextMask/Text"), i18n("battleui_display" .. slot3))
			end
		end)
		slot6:align(#slot5_1)
		setActive(slot0_1._sigleItemPanel:Find("combat_skin"), true)
	end

	slot5 = slot2.type == DROP_TYPE_SHIP
	slot6 = slot0_1._sigleItemPanel:Find("ship_group")

	SetActive(slot6, slot5)

	if slot5 then
		slot7 = tobool(getProxy(CollectionProxy):getShipGroup(slot0_0.ship_data_template[slot2.id].group_type))

		SetActive(slot6:Find("unlocked"), slot7)
		SetActive(slot6:Find("locked"), not slot7)
	end

	if slot1_1.windowSize then
		slot0_1._window.sizeDelta = Vector2(slot1_1.windowSize.x or slot0_1._defaultSize.x, slot1_1.windowSize.y or slot0_1._defaultSize.y)
	end

	slot7 = slot0_1.singleItemIntro
	slot8 = slot0_1._singleItemSubIntroTF
	slot9 = slot0_1.settings.numUpdate

	setActive(slot0_1._countDescTxt, slot9 ~= nil)
	SetActive(slot7, slot9 == nil)

	slot10 = slot1_1.name or slot2:getConfig("name") or ""
	slot11 = ""

	if slot2.type == DROP_TYPE_ICON_FRAME then
		slot11 = i18n("icon_frame_prefix") .. "-"
	elseif slot2.type == DROP_TYPE_CHAT_FRAME then
		slot11 = i18n("chat_frame_prefix") .. "-"
	end

	setText(slot0_1._sigleItemPanel:Find("display_panel/name_container/name/Text"), slot11 .. slot10)
	UpdateOwnDisplay(slot0_1._sigleItemPanel:Find("left/own"), slot2)
	RegisterDetailButton(slot0_1, slot0_1._sigleItemPanel:Find("left/detail"), slot2)

	if slot1_1.content and slot1_1.content ~= "" then
		setText(slot7, slot1_1.content)
	elseif slot2.type == DROP_TYPE_WORLD_COLLECTION then
		slot2:MsgboxIntroSet(slot1_1, slot7, slot0_1._sigleItemPanel:Find("name_mode/name_mask/name"))
	else
		slot2:MsgboxIntroSet(slot1_1, slot7)
	end

	if slot1_1.intro then
		setText(slot7, slot1_1.intro)
	end

	setText(slot8, slot1_1.subIntro or slot1_1.extendDesc or "")

	if slot1_1.enabelYesBtn ~= nil then
		slot12 = slot0_1._btnContainer:GetChild(1)

		setButtonEnabled(slot12, slot1_1.enabelYesBtn)
		eachChild(slot12, function (slot0)
			GetOrAddComponent(slot0, typeof(CanvasGroup)).alpha = slot1_1.enabelYesBtn and 1 or 0.3
		end)
	end

	if slot1_1.show_medal then
		slot0_1:createBtn({
			sibling = 0,
			hideEvent = true,
			text = slot1_1.show_medal.desc,
			btnType = slot1_0.BUTTON_MEDAL,
			sound = SFX_UI_BUILDING_EXCHANGE
		})
	end

	slot0_1:Loaded(slot1_1)
end

slot10_0 = function(slot0_1, slot1_1)
	local slot2, slot4, slot8, slot9, slot10, slot11, slot12
	slot0_1:commonSetting(slot1_1)
	setActive(findTF(slot0_1._helpPanel, "bg"), not slot1_1.helps.pageMode)
	setActive(slot0_1._helpBgTF, slot1_1.helps.pageMode)
	setActive(slot0_1._helpPanel:Find("btn_blueprint"), slot1_1.show_blueprint)

	if slot1_1.show_blueprint then
		slot4 = slot0_1._helpPanel

		onButton(slot0_1, slot4:Find("btn_blueprint"), function ()
			slot0_1:hide()
			slot0_0.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPBLUEPRINT, {
				shipGroupId = slot1_1.show_blueprint
			})
		end, SFX_PANEL)
	end

	if slot1_1.helps.helpSize then
		slot0_1._helpPanel.sizeDelta = Vector2(slot1_1.helps.helpSize.x or slot0_1._defaultHelpSize.x, slot1_1.helps.helpSize.y or slot0_1._defaultHelpSize.y)
	end

	if slot1_1.helps.helpPos then
		slot4 = {
			x = slot1_1.helps.helpPos.x or slot0_1._defaultHelpPos.x,
			y = slot1_1.helps.helpPos.y or slot0_1._defaultHelpPos.y
		}

		setAnchoredPosition(slot0_1._helpPanel, slot4)
	end

	if slot1_1.helps.windowSize then
		slot0_1._window.sizeDelta = Vector2(slot1_1.helps.windowSize.x or slot0_1._defaultSize.x, slot1_1.helps.windowSize.y or slot0_1._defaultSize.y)
	end

	if slot1_1.helps.windowPos then
		slot0_1._window.sizeDelta = Vector2(slot1_1.helps.windowSize.x or slot0_1._defaultSize.x, slot1_1.helps.windowSize.y or slot0_1._defaultSize.y)
		slot4 = {
			x = slot1_1.helps.windowPos.x or 0,
			y = slot1_1.helps.windowPos.y or 0
		}

		setAnchoredPosition(slot0_1._window, slot4)
	else
		setAnchoredPosition(slot0_1._window, {
			x = 0,
			y = 0
		})
	end

	if slot1_1.helps.buttonsHeight then
		setAnchoredPosition(slot0_1._btnContainer, {
			y = slot1_1.helps.buttonsHeight
		})
	end

	if slot1_1.helps.disableScroll then
		slot2 = slot0_1._helpPanel:Find("list")

		SetCompomentEnabled(slot0_1._helpPanel:Find("list"), typeof(ScrollRect), not slot1_1.helps.disableScroll)
		setAnchoredPosition(slot2, Vector2.zero)
		setActive(findTF(slot0_1._helpPanel, "Scrollbar"), false)
	end

	if slot1_1.helps.ImageMode then
		setActive(slot0_1._top, false)
		setActive(findTF(slot0_1._window, "bg"), false)
	else
		setActive(slot0_1._top, true)
		setActive(findTF(slot0_1._window, "bg"), true)
	end

	slot2 = slot0_1.settings.helps

	for slot6 = #slot2, slot0_1._helpList.childCount - 1 do
		Destroy(slot0_1._helpList:GetChild(slot6))
	end

	for slot6 = slot0_1._helpList.childCount, #slot2 - 1 do
		cloneTplTo(slot0_1._helpTpl, slot0_1._helpList)
	end

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot0_1._helpList:GetChild(slot6 - 1)

		setActive(slot8, true)

		slot9 = slot8:Find("icon")

		setActive(slot9, slot7.icon)
		setActive(findTF(slot8, "line"), slot7.line)

		if slot7.icon then
			slot10 = 1

			if slot1_1.helps.ImageMode then
				slot10 = 1.5
			end

			slot9.transform.localScale = Vector2(slot7.icon.scale or slot10, slot7.icon.scale or slot10)
			slot11 = slot7.icon.path

			setImageSprite(slot9:GetComponent(typeof(Image)), LoadSprite(slot7.icon.atlas, slot7.icon.path), true)
			setAnchoredPosition(slot9, {
				x = slot7.icon.posX and slot7.icon.posX or -20,
				y = slot7.icon.posY and slot7.icon.posY or 0
			})
			setActive(slot9:Find("corner"), slot1_1.helps.pageMode)
		end

		slot10 = slot8:Find("richText"):GetComponent("RichText")

		if slot7.rawIcon then
			slot11 = slot7.rawIcon.name

			slot10:AddSprite(slot11, LoadSprite(slot7.rawIcon.atlas, slot11))

			slot12 = HXSet.hxLan(slot7.info or "")

			setText(slot8, "")

			slot10.text = string.format("<icon name=%s w=0.7 h=0.7/>%s", slot11, slot12)
		else
			setText(slot8, HXSet.hxLan(slot7.info and SwitchSpecialChar(slot7.info, true) or ""))
		end

		setActive(slot10.gameObject, slot7.rawIcon)
	end

	slot0_1.helpPage = slot1_1.helps.defaultpage or 1

	if slot1_1.helps.pageMode then
		slot0_1:switchHelpPage(slot0_1.helpPage)
	end

	slot0_1:Loaded(slot1_1)
end

slot11_0 = function(slot0, slot1)
	local slot2, slot3, slot6, slot7, slot9, slot10, slot5_1
	slot0:commonSetting(slot1)
	setActive(slot0._otherPanel, true)

	slot2 = tf(slot1.secondaryUI)
	slot0._window.sizeDelta = Vector2(960, slot0._defaultSize.y)

	setActive(slot2, true)

	slot3 = slot1.mode
	slot5_1 = getProxy(SecondaryPWDProxy):getRawData()
	slot6 = slot2:Find("showresttime")
	slot7 = slot2:Find("settips")

	if slot3 == "showresttime" then
		local slot8_1
		setActive(slot6, true)
		setActive(slot7, false)

		slot8_1 = slot6:Find("desc"):GetComponent(typeof(Text))

		if slot0.timers.secondaryUItimer then
			slot0.timers.secondaryUItimer:Stop()
		end

		slot9 = function()
			local slot0, slot1, slot2, slot3, slot4, slot5
			slot0 = slot0_0.TimeMgr.GetInstance():GetServerTime()
			slot1 = slot5_1.fail_cd and slot5_1.fail_cd - slot0
			slot1 = slot1 or 0

			if slot1 < 0 then
				slot1 = 0
			end

			slot2 = math.floor(slot1 / 86400)

			if slot2 > 0 then
				slot8_1.text = string.format(i18n("tips_fail_secondarypwd_much_times"), slot2 .. i18n("word_date"))
			else
				slot3 = math.floor(slot1 / 3600)

				if slot3 > 0 then
					slot8_1.text = string.format(i18n("tips_fail_secondarypwd_much_times"), slot3 .. i18n("word_hour"))
				else
					slot4 = ""
					slot5 = math.floor(slot1 / 60)

					if slot5 > 0 then
						slot4 = slot4 .. slot5 .. i18n("word_minute")
					end

					slot8_1.text = string.format(i18n("tips_fail_secondarypwd_much_times"), slot4 .. math.max(slot1 - slot5 * 60, 0) .. i18n("word_second"))
				end
			end
		end

		slot9()

		slot10 = Timer.New(slot9, 1, -1)

		slot10:Start()

		slot0.timers.secondaryUItimer = slot10
	elseif slot3 == "settips" then
		local slot8_1_1, slot9_1
		setActive(slot6, false)
		setActive(slot7, true)

		slot8_1_1 = slot7:Find("InputField"):GetComponent(typeof(InputField))
		slot1.references.inputfield = slot8_1_1
		slot8_1_1.text = slot1.references.lasttext or ""
		slot9_1 = 20

		slot8_1_1.onValueChanged:AddListener(function ()
			local slot0, slot1
			slot0, slot1 = utf8_to_unicode(slot8_1_1.text)

			if slot9_1 < slot1 then
				slot8_1_1.text = SecondaryPasswordMediator.ClipUnicodeStr(slot8_1_1.text, slot9_1)
			end
		end)
		slot0:createBtn({
			text = slot1_0.TEXT_CONFIRM,
			btnType = slot1_0.BUTTON_BLUE,
			onCallback = slot0.settings.onYes,
			sound = SFX_CONFIRM,
			noQuit = function ()
				local slot0, slot1, slot2
				if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
					return false
				end

				slot0 = slot8_1_1.text
				slot1, slot2 = wordVer(slot0, {
					isReplace = true
				})

				if slot1 > 0 or slot2 ~= slot0 then
					slot0_0.TipsMgr.GetInstance():ShowTips(i18n("secondarypassword_illegal_tip"))

					slot8_1_1.text = slot2

					return true
				else
					return false
				end
			end
		})
	end

	slot0:Loaded(slot1)
end

slot12_0 = function(slot0_1, slot1_1)
	local slot2, slot3, slot9, slot10
	slot0_1:commonSetting(slot1_1)
	setActive(slot0_1._worldResetPanel, true)
	setActive(slot0_1._worldShopBtn, false)
	setText(slot0_1._worldResetPanel:Find("content/Text"), slot1_1.tipWord)

	slot2 = slot0_1._worldResetPanel:Find("IconTpl")

	setActive(slot2, false)

	slot3 = slot0_1._worldResetPanel:Find("content/item_list")

	removeAllChildren(slot3)

	for slot7, slot8_1 in ipairs(slot1_1.drops) do
		slot9 = cloneTplTo(slot2, slot3)

		updateDrop(slot9, slot8_1)

		slot10 = findTF(slot9, "name")

		changeToScrollText(slot10, getText(slot10))

		if slot1_1.itemFunc then
			onButton(slot0_1, slot9, function ()
				slot1_1.itemFunc(slot8_1)
			end, SFX_PANEL)
		end
	end

	onButton(slot0_1, slot0_1._worldShopBtn, function ()
		slot0_1:hide()

		return existCall(slot1_1.goShop)
	end, SFX_MAIN)
	slot0_1:Loaded(slot1_1)
end

slot13_0 = function(slot0)
	local slot6
	if not slot0 then
		return false
	end

	for slot4, slot5 in ipairs(slot0) do
		slot6 = slot5[2]
		slot8 = slot6[2] and slot6[2].warp == "meta"

		if slot6 and slot6[1] == "SHOP" and slot8 then
			return true
		end
	end

	return false
end

slot14_0 = function(slot0)
	local slot6
	if not slot0 then
		return false
	end

	for slot4, slot5 in ipairs(slot0) do
		slot6 = slot5[2]

		if slot6 and slot6[1] == "GETBOAT" then
			return true
		end
	end

	return false
end

slot15_0 = function(slot0)
	local slot2, slot4, slot5, slot6
	if Ship.isMetaShipByConfigID(slot0.shipId) then
		slot2 = getProxy(MetaCharacterProxy):getMetaProgressVOByID(MetaCharacterConst.GetMetaShipGroupIDByConfigID(slot0.shipId))
		slot4 = slot13_0(slot0.list)
		slot6 = slot0.list
		slot5 = slot14_0(slot6)

		return slot2 and (slot2:isInAct() or slot2:isInArchive()) or slot4 or slot5
	end

	return true
end

slot16_0 = function(slot0_1, slot1_1)
	local slot3_1
	slot0_1:commonSetting(slot1_1)

	slot0_1._window.sizeDelta = Vector2(slot0_1._defaultSize.x, 520)

	setActive(slot0_1._obtainPanel, true)
	setActive(slot0_1._btnContainer, false)
	updateDrop(slot0_1._obtainPanel, {
		type = DROP_TYPE_SHIP,
		id = slot1_1.shipId
	}, slot1_1)

	slot3_1 = slot15_0(slot1_1)
	slot0_1.obtainSkipList = slot0_1.obtainSkipList or UIItemList.New(slot0_1._obtainPanel:Find("skipable_list"), slot0_1._obtainPanel:Find("skipable_list/tpl"))

	slot0_1.obtainSkipList:make(function (slot0, slot1, slot2)
		local slot3, slot9
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2
			slot3 = slot1_1.list[slot1 + 1]
			slot5_2 = slot3[2]
			slot6_2 = slot3[3]

			slot2:Find("mask/title"):GetComponent("ScrollText"):SetText(HXSet.hxLan(slot3[1]))

			slot9 = slot3_1

			setActive(slot2:Find("skip_btn"), slot9 and slot5_2[1] ~= "" and slot5_2[1] ~= "COLLECTSHIP")

			if slot5_2[1] ~= "" then
				onButton(slot0_1, slot2:Find("skip_btn"), function ()
					local slot0, slot1, slot2, slot3, slot4
					if slot6_2 and slot6_2 ~= 0 then
						slot0 = getProxy(ActivityProxy):getActivityById(slot6_2)

						if not slot0 or slot0:isEnd() then
							slot0_0.TipsMgr.GetInstance():ShowTips(i18n("collection_way_is_unopen"))

							return
						end
					elseif slot5_2[1] == "SHOP" and slot5_2[2].warp == NewShopsScene.TYPE_MILITARY_SHOP and not slot0_0.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "MilitaryExerciseMediator") then
						slot0_0.TipsMgr.GetInstance():ShowTips(i18n("military_shop_no_open_tip"))

						return
					elseif slot5_2[1] == "LEVEL" and slot5_2[2] then
						slot0 = slot5_2[2].chapterid
						slot1 = getProxy(ChapterProxy)
						slot2 = slot1:getChapterById(slot0)

						if slot2:isUnlock() then
							slot3 = slot1:getActiveChapter()

							if slot3 and slot3.id ~= slot0 then
								slot0_1:ShowMsgBox({
									content = i18n("collect_chapter_is_activation"),
									onYes = function ()
										slot0_0.m02:sendNotification(GAME.CHAPTER_OP, {
											type = ChapterConst.OpRetreat
										})
									end
								})

								return
							else
								slot4 = {
									mapIdx = slot2:getConfig("map")
								}

								if slot2.active then
									slot4.chapterId = slot2.id
								else
									slot4.openChapterId = slot0
								end

								slot0_0.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, slot4)
							end
						else
							slot0_0.TipsMgr.GetInstance():ShowTips(i18n("acquisitionmode_is_not_open"))

							return
						end
					elseif slot5_2[1] == "COLLECTSHIP" then
						if slot1_1.mediatorName == CollectionMediator.__cname then
							slot0_0.m02:sendNotification(CollectionMediator.EVENT_OBTAIN_SKIP, {
								toggle = 2,
								displayGroupId = slot5_2[2].shipGroupId
							})
						else
							slot0_0.m02:sendNotification(GAME.GO_SCENE, SCENE.COLLECTSHIP, {
								toggle = 2,
								displayGroupId = slot5_2[2].shipGroupId
							})
						end
					elseif slot5_2[1] == "SHOP" then
						slot0_0.m02:sendNotification(GAME.GO_SCENE, SCENE[slot5_2[1]], slot5_2[2])
					else
						slot0_0.m02:sendNotification(GAME.GO_SCENE, SCENE[slot5_2[1]], slot5_2[2])
					end

					slot0_1:hide()
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.obtainSkipList:align(#slot1_1.list)
	slot0_1:Loaded(slot1_1)
end

slot1_0.nextPage = function(slot0)
	slot0.helpPage = slot0.helpPage + 1

	if slot0.helpPage < 1 then
		slot0.helpPage = 1
	end

	if slot0._helpList.childCount < slot0.helpPage then
		slot0.helpPage = 1
	end

	slot0:switchHelpPage(slot0.helpPage)
end

slot1_0.prePage = function(slot0)
	slot0.helpPage = slot0.helpPage - 1

	if slot0.helpPage < 1 then
		slot0.helpPage = slot0._helpList.childCount
	end

	if slot0._helpList.childCount < slot0.helpPage then
		slot0.helpPage = slot0._helpList.childCount
	end

	slot0:switchHelpPage(slot0.helpPage)
end

slot1_0.switchHelpPage = function(slot0, slot1)
	local slot6
	for slot5 = 1, slot0._helpList.childCount do
		slot6 = slot0._helpList:GetChild(slot5 - 1)

		setActive(slot6, slot1 == slot5)
		setText(slot6:Find("icon/corner/Text"), slot5)
	end
end

slot1_0.commonSetting = function(slot0_1, slot1)
	local slot8, slot10, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot3_1, slot11_1
	rtf(slot0_1._window).sizeDelta = slot0_1._defaultSize
	rtf(slot0_1._helpPanel).sizeDelta = slot0_1._defaultHelpSize
	slot0_1.enable = true

	slot0_0.DelegateInfo.New(slot0_1)
	setActive(slot0_1._msgPanel, false)
	setActive(slot0_1._exchangeShipPanel, false)
	setActive(slot0_1._itemPanel, false)
	setActive(slot0_1._eskinPanel, false)
	setActive(slot0_1._sigleItemPanel, false)
	setActive(slot0_1._inputPanel, false)
	setActive(slot0_1._obtainPanel, false)
	setActive(slot0_1._otherPanel, false)
	setActive(slot0_1._worldResetPanel, false)
	setActive(slot0_1._worldShopBtn, false)
	setActive(slot0_1._helpBgTF, false)
	setActive(slot0_1._helpPanel, slot1.helps)

	for slot5, slot6 in pairs(slot0_1.panelDict) do
		slot6.buffer:Hide()
	end

	setActive(slot0_1._btnContainer, true)

	slot0_1.stopRemindToggle.isOn = slot1.toggleStatus or false

	setActive(go(slot0_1.stopRemindToggle), slot1.showStopRemind)

	slot0_1.stopRemindText.text = slot1.stopRamindContent or i18n("dont_remind_today")

	removeAllChildren(slot0_1._btnContainer)

	slot0_1.settings = slot1

	SetActive(slot0_1._go, true)
	setActive(slot0_1._countSelect, slot0_1.settings.needCounter or false)

	slot3_1 = slot0_1.settings.numUpdate

	slot0_1._pageUtil:setNumUpdate(function (slot0)
		if slot3_1 ~= nil then
			slot3_1(slot0_1._countDescTxt, slot0)
		end
	end)
	slot0_1._pageUtil:setAddNum(slot0_1.settings.addNum or 1)
	slot0_1._pageUtil:setMaxNum(slot0_1.settings.maxNum or -1)
	slot0_1._pageUtil:setDefaultNum(slot0_1.settings.defaultNum or 1)
	setActive(slot0_1._sliders, slot0_1.settings.discount)

	if slot0_1.settings.discount then
		slot0_1._discount:GetComponent(typeof(Text)).text = slot0_1.settings.discount.discount .. "%OFF"
		slot0_1._discountDate:GetComponent(typeof(Text)).text = slot0_1.settings.discount.date
	end

	setActive(slot0_1._remasterPanel, slot0_1.settings.remaster)

	if slot0_1.settings.remaster then
		local slot7_1
		slot7_1 = slot0_1.settings.remaster

		setText(slot0_1._remasterPanel:Find("content/Text"), slot7_1.word)
		setText(slot0_1._remasterPanel:Find("content/count"), slot7_1.number or "")
		setText(slot0_1._remasterPanel:Find("btn/pic"), slot7_1.btn_text)
		onButton(slot0_1, slot0_1._remasterPanel:Find("btn"), function ()
			if slot7_1.btn_call then
				slot7_1.btn_call()
			end

			slot0_1:hide()
		end)
	end

	slot8 = slot0_1.settings.hideYes or false
	slot10 = slot0_1.settings.onYes or function ()
	end
	slot11_1 = slot0_1.settings.onNo
	slot11_1 = slot11_1 or function ()
	end

	onButton(slot0_1, tf(slot0_1._go):Find("bg"), function ()
		if slot0_1.settings.onClose then
			slot0_1.settings.onClose()
		else
			slot11_1()
		end

		slot0_1:hide()
	end, SFX_CANCEL)
	SetCompomentEnabled(tf(slot0_1._go):Find("bg"), typeof(Button), not (slot0_1.settings.modal or false))

	slot12, slot13 = nil

	if not (slot0_1.settings.hideNo or false) then
		slot16 = {
			text = slot0_1.settings.noText or slot1_0.TEXT_CANCEL,
			btnType = slot0_1.settings.noBtnType or slot1_0.BUTTON_GRAY,
			onCallback = slot11_1,
			sound = slot1.noSound or SFX_CANCEL
		}
		slot12 = slot0_1:createBtn(slot16)
	end

	if not slot8 then
		slot16 = {
			text = slot0_1.settings.yesText or slot1_0.TEXT_CONFIRM,
			btnType = slot0_1.settings.yesBtnType or slot1_0.BUTTON_BLUE,
			onCallback = slot10,
			sound = slot1.yesSound or SFX_CONFIRM,
			alignment = slot0_1.settings.yesSize and TextAnchor.MiddleCenter,
			gray = slot0_1.settings.yesGray,
			delayButton = slot0_1.settings.delayConfirm
		}
		slot13 = slot0_1:createBtn(slot16)

		if slot0_1.settings.yesSize then
			slot13.sizeDelta = slot0_1.settings.yesSize
		end
	end

	if slot0_1.settings.yseBtnLetf then
		slot13:SetAsFirstSibling()
	end

	slot14 = nil

	if slot0_1.settings.type == MSGBOX_TYPE_HELP and slot0_1.settings.helps.pageMode and #slot0_1.settings.helps > 1 then
		slot0_1:createBtn({
			noQuit = true,
			btnType = slot1_0.BUTTON_PREPAGE,
			onCallback = function ()
				slot0_1:prePage()
			end,
			sound = SFX_CANCEL
		})

		slot14 = #slot0_1.settings.helps
	end

	if slot0_1.settings.custom ~= nil then
		for slot18, slot19 in ipairs(slot0_1.settings.custom) do
			slot0_1:createBtn(slot19)
		end
	end

	if not slot14 then
		-- Nothing
	elseif slot14 > 1 then
		slot0_1:createBtn({
			noQuit = true,
			btnType = slot1_0.BUTTON_NEXTPAGE,
			onCallback = function ()
				slot0_1:nextPage()
			end,
			sound = SFX_CONFIRM
		})
	end

	setActive(slot0_1._closeBtn, not slot1.hideClose)
	onButton(slot0_1, slot0_1._closeBtn, function ()
		local slot0
		slot0 = slot0_1.settings.onClose

		if slot0_1.settings and slot0_1.settings.hideClose and not slot0 and slot0_1.settings.onYes then
			slot0_1.settings.onYes()
		end

		slot0_1:hide()

		if slot0 then
			slot0()
		else
			slot11_1()
		end
	end, SFX_CANCEL)

	slot15 = slot0_1.settings.title or slot1_0.TITLE_INFORMATION
	slot16 = 0
	slot17 = slot0_1._titleList.transform.childCount

	while slot16 < slot17 do
		slot18 = slot0_1._titleList.transform:GetChild(slot16)

		SetActive(slot18, slot18.name == slot15)

		slot16 = slot16 + 1
	end

	slot18 = slot0_1._go.transform.localPosition
	slot0_1._go.transform.localPosition = Vector3(slot18.x, slot18.y, slot0_1.settings.zIndex or 0)
	slot0_1.locked = slot0_1.settings.locked or false
end

slot1_0.createBtn = function(slot0_1, slot1_1)
	local slot2, slot3_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1_1.btnType
	slot2 = slot2 or slot1_0.BUTTON_BLUE
	slot3_1 = slot1_1.noQuit
	slot5_1 = cloneTplTo(slot0_1._go.transform:Find("custom_btn_list/custom_button_" .. slot2), slot0_1._btnContainer)

	if slot1_1.label then
		go(slot5_1).name = slot1_1.label
	end

	SetActive(slot5_1, true)

	if slot1_1.scale then
		slot5_1.localScale = Vector2(slot1_1.scale.x or 1, slot1_1.scale.y or 1)
	end

	slot6_1 = nil

	if slot2 == slot1_0.BUTTON_MEDAL then
		setText(slot5_1:Find("text"), slot1_1.text)

		slot6_1 = slot5_1:Find("text")
	elseif slot2 ~= slot1_0.BUTTON_RETREAT and slot2 ~= slot1_0.BUTTON_PREPAGE and slot2 ~= slot1_0.BUTTON_NEXTPAGE then
		slot0_1:updateButton(slot5_1, slot1_1.text, slot1_1.alignment)

		slot6_1 = slot5_1:Find("pic")
	end

	if slot2 == slot1_0.BUTTON_BLUE_WITH_ICON and slot1_1.iconName then
		setImageSprite(slot5_1:Find("ticket/icon"), LoadSprite(slot1_1.iconName[1], slot1_1.iconName[2]))
	end

	slot7_1 = nil

	if slot1_1.delayButton then
		local slot8_1, slot9_1
		slot8_1 = slot1_1.delayButton
		slot9_1 = getText(slot6_1)
		slot7_1 = Timer.New(function ()
			slot8_1 = slot8_1 - 1

			if slot8_1 > 0 then
				setText(slot6_1, slot9_1 .. string.format("(%d)", slot8_1))
			else
				setText(slot6_1, slot9_1)
				setGray(slot5_1, slot1_1.gray, true)

				slot7_1 = nil
			end
		end, 1, slot8_1)
		slot0_1.timers[slot5_1] = slot7_1

		slot7_1:Start()
		setText(slot6_1, slot9_1 .. string.format("(%d)", slot8_1))
		setGray(slot5_1, true, true)
	else
		setGray(slot5_1, slot1_1.gray, true)
	end

	if not slot1_1.hideEvent then
		onButton(slot0_1, slot5_1, function ()
			if slot7_1 then
				return
			end

			if type(slot3_1) == "function" then
				if slot3_1() then
					return
				else
					slot0_1:hide()
				end
			elseif not slot3_1 then
				slot0_1:hide()
			end

			return existCall(slot1_1.onCallback)
		end, slot1_1.sound or SFX_CONFIRM)
	end

	if slot1_1.sibling then
		slot5_1:SetSiblingIndex(slot1_1.sibling)
	end

	return slot5_1
end

slot1_0.updateButton = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot2_0[slot2]
	slot5 = slot1:Find("pic")

	if IsNil(slot5) then
		return
	end

	if slot4 then
		setText(slot5, i18n(slot4))
	else
		if string.len(slot2) > 12 then
			GetComponent(slot5, typeof(Text)).resizeTextForBestFit = true
		end

		setText(slot5, slot2)
	end

	if slot3 then
		slot5:GetComponent(typeof(Text)).alignment = slot3
	end
end

slot1_0.Loaded = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.UIMgr.GetInstance()

	slot2:BlurPanel(slot0._tf, {
		groupName = slot1.groupName,
		parent = slot1.parent
	})
	slot0_0.m02:sendNotification(GAME.OPEN_MSGBOX_DONE)
end

slot1_0.Clear = function(slot0)
	local slot1, slot2, slot5
	for slot4, slot5 in pairs(slot0.panelDict) do
		slot5:Destroy()
	end

	table.clear(slot0.panelDict)

	rtf(slot0._window).sizeDelta = slot0._defaultSize
	rtf(slot0._helpPanel).sizeDelta = slot0._defaultHelpSize

	setAnchoredPosition(slot0._window, {
		x = 0,
		y = 0
	})
	setAnchoredPosition(slot0._btnContainer, {
		y = 15
	})
	setAnchoredPosition(slot0._helpPanel, {
		x = slot0._defaultHelpPos.x,
		y = slot0._defaultHelpPos.y
	})
	SetCompomentEnabled(slot0._helpPanel:Find("list"), typeof(ScrollRect), true)
	setActive(slot0._top, true)
	setActive(findTF(slot0._window, "bg"), true)
	setActive(slot0._sigleItemPanel:Find("left/own"), false)

	slot1 = slot0._sigleItemPanel:Find("left/IconTpl")

	SetCompomentEnabled(slot1:Find("icon_bg"), typeof(Image), true)
	SetCompomentEnabled(slot1:Find("icon_bg/frame"), typeof(Image), true)

	slot5 = "icon_bg/slv"

	setActive(slot1:Find(slot5), false)
	setActive(slot0.singleItemIntro, false)
	setText(slot0._singleItemSubIntroTF, "")

	for slot5 = 0, slot0._helpList.childCount - 1 do
		slot0._helpList:GetChild(slot5):Find("icon"):GetComponent(typeof(Image)).sprite = nil
	end

	slot2 = slot0:GetLoader()

	for slot6, slot7 in pairs(slot0.pools) do
		slot2:CancelRequest(slot7)
	end

	slot0.pools = {}

	for slot6, slot7 in pairs(slot0.timers) do
		slot7:Stop()
	end

	slot0.timers = {}

	slot0_0.DelegateInfo.Dispose(slot0)
	removeAllChildren(slot0._btnContainer)
	slot0_0.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0_0.UIMgr.GetInstance().OverlayMain)
	slot0.contentText:RemoveAllListeners()

	slot0.settings = nil
	slot0.enable = false
	slot0.locked = nil
end

slot1_0.ShowMsgBox = function(slot0_1, slot1_1)
	if slot0_1.locked then
		return
	end

	switch(slot1_1.type or MSGBOX_TYPE_NORMAL, {
		[MSGBOX_TYPE_NORMAL] = function ()
			slot3_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_INPUT] = function ()
			slot4_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_SINGLE_ITEM] = function ()
			slot9_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_EXCHANGE] = function ()
			slot5_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_DROP_ITEM] = function ()
			slot8_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_ITEM_BOX] = function ()
			slot6_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_DROP_ITEM_ESKIN] = function ()
			slot7_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_HELP] = function ()
			slot1_1.hideNo = defaultValue(slot1_1.hideNo, true)
			slot1_1.hideYes = defaultValue(slot1_1.hideYes, true)

			slot10_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_SECONDPWD] = function ()
			slot0_1.pools.SedondaryUI = slot0_1:GetLoader():GetPrefab("ui/Msgbox4SECPWD", "", true, function (slot0)
				if slot1_1.onPreShow then
					slot1_1.onPreShow()
				end

				slot1_1.secondaryUI = slot0

				SetParent(slot0, slot0_1._otherPanel, false)
				slot11_0(slot0_1, slot1_1)
			end)
		end,
		[MSGBOX_TYPE_WORLD_RESET] = function ()
			slot12_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_OBTAIN] = function ()
			slot1_1.title = slot1_1.title or slot1_0.TITLE_OBTAIN

			slot16_0(slot0_1, slot1_1)
		end,
		[MSGBOX_TYPE_ITEMTIP] = function ()
			slot0_1:GetPanel(ItemTipPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_JUST_FOR_SHOW] = function ()
			slot0_1:GetPanel(ItemShowPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_MONTH_CARD_TIP] = function ()
			slot0_1:GetPanel(MonthCardOutDateTipPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_STORY_CANCEL_TIP] = function ()
			slot0_1:GetPanel(StoryCancelTipPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_META_SKILL_UNLOCK] = function ()
			slot0_1:GetPanel(MetaSkillUnlockPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_ACCOUNTDELETE] = function ()
			slot0_1:GetPanel(AccountDeletePanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_STRENGTHEN_BACK] = function ()
			slot0_1:GetPanel(StrengthenBackPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_CONTENT_ITEMS] = function ()
			slot0_1:GetPanel(Msgbox4ContentItems).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_BLUEPRINT_UNLOCK_ITEM] = function ()
			slot0_1:GetPanel(Msgbox4BlueprintUnlockItem).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_CONFIRM_DELETE] = function ()
			slot0_1:GetPanel(ConfirmEquipmentDeletePanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_CONFIRM_REFORGE_SPWEAPON] = function ()
			slot0_1:GetPanel(Msgbox4SpweaponConfirm).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_SUBPATTERN] = function ()
			slot0_1:GetPanel(slot1_1.patternClass).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_FILE_DOWNLOAD] = function ()
			slot0_1:GetPanel(FileDownloadPanel).buffer:UpdateView(slot1_1)
		end,
		[MSGBOX_TYPE_LIKN_COLLECT_GUIDE] = function ()
			slot0_1:GetPanel(Msgbox4LinkCollectGuide).buffer:UpdateView(slot1_1)
		end
	})
end

slot1_0.GetPanel = function(slot0, slot1)
	if not slot0.panelDict[slot1] then
		slot0.panelDict[slot1] = slot1.New(slot0)

		slot0.panelDict[slot1]:Load()
		slot0.panelDict[slot1].buffer:SetParent(slot0._window)
	end

	return slot0.panelDict[slot1]
end

slot1_0.CloseAndHide = function(slot0)
	local slot1
	if not slot0.enable then
		return
	end

	slot1 = slot0.settings

	existCall(slot1.onClose or not slot1.hideNo and slot1.onNo or nil)
	slot0:hide()
end

slot1_0.hide = function(slot0)
	if not slot0.enable then
		return
	end

	slot0._go:SetActive(false)
	slot0:Clear()
	slot0_0.m02:sendNotification(GAME.CLOSE_MSGBOX_DONE)
end

slot1_0.emit = function(slot0, slot1, ...)
	if not slot0.analogyMediator then
		slot0.analogyMediator = {
			addSubLayers = function (slot0, slot1)
				slot0_0.m02:sendNotification(GAME.LOAD_LAYERS, {
					parentContext = getProxy(ContextProxy):getCurrentContext(),
					context = slot1
				})
			end,
			sendNotification = function (slot0, ...)
				slot0_0.m02:sendNotification(...)
			end,
			viewComponent = slot0
		}
	end

	return ContextMediator.CommonBindDic[slot1](slot0.analogyMediator, slot1, ...)
end

slot1_0.closeView = function(slot0)
	slot0:hide()
end

return slot1_0
