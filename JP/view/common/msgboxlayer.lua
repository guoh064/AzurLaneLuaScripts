local slot0_0, slot1_0
slot0_0 = class("MsgboxLayer", import("view.base.BaseUI"))
slot1_0 = require("Mgr.const.MsgboxBtnNameMap")
slot0_0.BUTTON_BLUE = 1
slot0_0.BUTTON_GRAY = 2
slot0_0.BUTTON_RED = 3
slot0_0.BUTTON_MEDAL = 4
slot0_0.BUTTON_RETREAT = 5
slot0_0.BUTTON_PREPAGE = 6
slot0_0.BUTTON_NEXTPAGE = 7
slot0_0.BUTTON_BLUE_WITH_ICON = 8
slot0_0.TITLE_INFORMATION = "infomation"
slot0_0.TITLE_SETTING = "setting"
slot0_0.TITLE_WARNING = "warning"
slot0_0.TITLE_OBTAIN = "obtain"
slot0_0.TITLE_CADPA = "cadpa"
slot0_0.TEXT_CANCEL = "text_cancel"
slot0_0.TEXT_CONFIRM = "text_confirm"

slot0_0.getUIName = function(slot0)
	return "MsgBoxUI"
end

slot0_0.init = function(slot0)
	slot0._window = slot0._tf:Find("window")

	setActive(slot0._window, true)

	slot0._top = slot0._window:Find("top")
	slot0._titleList = slot0._top:Find("bg")
	slot0._closeBtn = slot0._top:Find("btnBack")

	setText(slot0._titleList:Find("infomation/title"), i18n("words_information"))
	setText(slot0._titleList:Find("cadpa/title"), i18n("cadpa_tip1"))

	slot0._res = slot0._tf:Find("res")
	slot0._msgPanel = slot0._window:Find("msg_panel")
	slot0.contentText = slot0._msgPanel:Find("content"):GetComponent("RichText")

	slot0.contentText:AddSprite("diamond", slot0._res:Find("diamond"):GetComponent(typeof(Image)).sprite)
	slot0.contentText:AddSprite("gold", slot0._res:Find("gold"):GetComponent(typeof(Image)).sprite)
	slot0.contentText:AddSprite("oil", slot0._res:Find("oil"):GetComponent(typeof(Image)).sprite)
	slot0.contentText:AddSprite("world_money", slot0._res:Find("world_money"):GetComponent(typeof(Image)).sprite)
	slot0.contentText:AddSprite("port_money", slot0._res:Find("port_money"):GetComponent(typeof(Image)).sprite)
	slot0.contentText:AddSprite("guildicon", slot0._res:Find("guildicon"):GetComponent(typeof(Image)).sprite)

	slot0._exchangeShipPanel = slot0._window:Find("exchange_ship_panel")
	slot0._itemPanel = slot0._window:Find("item_panel")
	slot0._itemText = slot0._itemPanel:Find("Text"):GetComponent(typeof(Text))
	slot0._itemListItemContainer = slot0._itemPanel:Find("scrollview/list")
	slot0._itemListItemTpl = slot0._itemListItemContainer:Find("item")
	slot0._eskinPanel = slot0._window:Find("eskin_panel")
	slot0._eskinText = slot0._eskinPanel:Find("Text"):GetComponent(typeof(Text))
	slot0._eskinListItemContainer = slot0._eskinPanel:Find("scrollview/list")
	slot0._eskinListItemTpl = slot0._eskinListItemContainer:Find("item")
	slot0._sigleItemPanel = slot0._window:Find("single_item_panel")
	slot0._singleItemshipTypeTF = slot0._sigleItemPanel:Find("display_panel/name_container/shiptype")
	slot0.singleItemIntro = slot0._sigleItemPanel:Find("display_panel/desc/Text")
	slot1 = slot0.singleItemIntro:GetComponent("RichText")

	slot1:AddSprite("diamond", slot0._res:Find("diamond"):GetComponent(typeof(Image)).sprite)
	slot1:AddSprite("gold", slot0._res:Find("gold"):GetComponent(typeof(Image)).sprite)
	slot1:AddSprite("oil", slot0._res:Find("oil"):GetComponent(typeof(Image)).sprite)
	slot1:AddSprite("world_money", slot0._res:Find("world_money"):GetComponent(typeof(Image)).sprite)
	slot1:AddSprite("port_money", slot0._res:Find("port_money"):GetComponent(typeof(Image)).sprite)
	slot1:AddSprite("world_boss", slot0._res:Find("world_boss"):GetComponent(typeof(Image)).sprite)

	slot0._singleItemSubIntroTF = slot0._sigleItemPanel:Find("sub_intro")

	setText(slot0._sigleItemPanel:Find("ship_group/locked/Text"), i18n("tag_ship_locked"))
	setText(slot0._sigleItemPanel:Find("ship_group/unlocked/Text"), i18n("tag_ship_unlocked"))

	slot0._inputPanel = slot0._window:Find("input_panel")
	slot0._inputTitle = slot0._inputPanel:Find("label"):GetComponent(typeof(Text))
	slot0._inputTF = slot0._inputPanel:Find("InputField")
	slot0._inputField = slot0._inputTF:GetComponent(typeof(InputField))
	slot0._placeholderTF = slot0._inputTF:Find("Placeholder"):GetComponent(typeof(Text))
	slot0._inputConfirmBtn = slot0._inputPanel:Find("btns/confirm_btn")
	slot0._inputCancelBtn = slot0._inputPanel:Find("btns/cancel_btn")
	slot0._helpPanel = slot0._window:Find("help_panel")
	slot0._helpBgTF = slot0._tf:Find("bg_help")
	slot0._helpList = slot0._helpPanel:Find("list")
	slot0._helpTpl = slot0._helpPanel:Find("list/help_tpl")
	slot0._worldResetPanel = slot0._window:Find("world_reset_panel")
	slot0._worldShopBtn = slot0._window:Find("world_shop_btn")
	slot0._remasterPanel = slot0._window:Find("remaster_info")
	slot0._obtainPanel = slot0._window:Find("obtain_panel")
	slot0._otherPanel = slot0._window:Find("other_panel")
	slot0._countSelect = slot0._window:Find("count_select")
	slot0._pageUtil = PageUtil.New(slot0._countSelect:Find("value_bg/left"), slot0._countSelect:Find("value_bg/right"), slot0._countSelect:Find("max"), slot0._countSelect:Find("value_bg/value"))
	slot0._countDescTxt = slot0._countSelect:Find("desc_txt")
	slot0._sliders = slot0._window:Find("sliders")
	slot0._discountInfo = slot0._sliders:Find("discountInfo")
	slot0._discountDate = slot0._sliders:Find("discountDate")
	slot0._discount = slot0._sliders:Find("discountInfo/discount")
	slot0._strike = slot0._sliders:Find("strike")
	slot0.stopRemindToggle = slot0._window:Find("stopRemind"):GetComponent(typeof(Toggle))
	slot0.stopRemindText = tf(slot0.stopRemindToggle.gameObject):Find("Label"):GetComponent(typeof(Text))
	slot0._btnContainer = slot0._window:Find("button_container")
	slot0._defaultSize = Vector2(930, 620)
	slot0._defaultHelpSize = Vector2(870, 480)
	slot0._defaultHelpPos = Vector2(0, -40)
	slot0.pools = {}
	slot0.panelDict = {}
	slot0.timers = {}
end

slot0_0.didEnter = function(slot0)
	slot0:showMsgBox(slot0.contextData)
end

slot0_0.showMsgBox = function(slot0_1, slot1_1)
	switch(slot1_1.type or MSGBOX_TYPE_NORMAL, {
		[MSGBOX_TYPE_NORMAL] = function ()
			slot0_1:showNormalMsgBox(slot1_1)
		end,
		[MSGBOX_TYPE_HELP] = function ()
			slot1_1.hideNo = defaultValue(slot1_1.hideNo, true)
			slot1_1.hideYes = defaultValue(slot1_1.hideYes, true)

			slot0_1:showHelpWindow(slot1_1)
		end
	})
end

slot0_0.showNormalMsgBox = function(slot0, slot1)
	slot0:commonSetting(slot1)
	SetActive(slot0._msgPanel, true)

	slot0.contentText.alignment = slot0.settings.alignment or TextAnchor.MiddleCenter
	slot0.contentText.fontSize = slot0.settings.fontSize or 36
	slot0.contentText.text = slot0.settings.content or ""

	slot0:Loaded(slot1)
end

slot0_0.showHelpWindow = function(slot0_1, slot1_1)
	local slot2, slot4, slot8, slot9, slot10, slot11, slot12
	slot0_1:commonSetting(slot1_1)
	setActive(findTF(slot0_1._helpPanel, "bg"), not slot1_1.helps.pageMode)
	setActive(slot0_1._helpBgTF, slot1_1.helps.pageMode)
	setActive(slot0_1._helpPanel:Find("btn_blueprint"), slot1_1.show_blueprint)

	if slot1_1.show_blueprint then
		slot4 = slot0_1._helpPanel

		onButton(slot0_1, slot4:Find("btn_blueprint"), function ()
			slot0_1:hide()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPBLUEPRINT, {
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

			slot10:AddSprite(slot11, GetSpriteFromAtlas(slot7.rawIcon.atlas, slot11))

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

slot0_0.switchHelpPage = function(slot0, slot1)
	local slot6
	for slot5 = 1, slot0._helpList.childCount do
		slot6 = slot0._helpList:GetChild(slot5 - 1)

		setActive(slot6, slot1 == slot5)
		setText(slot6:Find("icon/corner/Text"), slot5)
	end
end

slot0_0.commonSetting = function(slot0_1, slot1)
	local slot8, slot10, slot12, slot13, slot14, slot15, slot16, slot17, slot3_1, slot11_1
	rtf(slot0_1._window).sizeDelta = slot0_1._defaultSize
	rtf(slot0_1._helpPanel).sizeDelta = slot0_1._defaultHelpSize
	slot0_1.enable = true

	setActive(slot0_1._msgPanel, false)
	setActive(slot0_1._exchangeShipPanel, false)
	setActive(slot0_1._itemPanel, false)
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
			text = slot0_1.settings.noText or slot0_0.TEXT_CANCEL,
			btnType = slot0_1.settings.noBtnType or slot0_0.BUTTON_GRAY,
			onCallback = slot11_1,
			sound = slot1.noSound or SFX_CANCEL
		}
		slot12 = slot0_1:createBtn(slot16)
	end

	if not slot8 then
		slot16 = {
			text = slot0_1.settings.yesText or slot0_0.TEXT_CONFIRM,
			btnType = slot0_1.settings.yesBtnType or slot0_0.BUTTON_BLUE,
			onCallback = slot10,
			sound = slot1.yesSound or SFX_CONFIRM,
			alignment = slot0_1.settings.yesSize and TextAnchor.MiddleCenter
		}
		slot13 = slot0_1:createBtn(slot16)

		if slot0_1.settings.yesSize then
			slot13.sizeDelta = slot0_1.settings.yesSize
		end

		setGray(slot13, slot0_1.settings.yesGray, true)
	end

	if slot0_1.settings.yseBtnLetf then
		slot13:SetAsFirstSibling()
	end

	if slot0_1.settings.custom ~= nil then
		for slot17, slot18 in ipairs(slot0_1.settings.custom) do
			slot0_1:createBtn(slot18)
		end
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

	slot14 = slot0_1.settings.title or slot0_0.TITLE_INFORMATION
	slot15 = 0
	slot16 = slot0_1._titleList.transform.childCount

	while slot15 < slot16 do
		slot17 = slot0_1._titleList.transform:GetChild(slot15)

		SetActive(slot17, slot17.name == slot14)

		slot15 = slot15 + 1
	end

	slot17 = slot0_1._go.transform.localPosition
	slot0_1._go.transform.localPosition = Vector3(slot17.x, slot17.y, slot0_1.settings.zIndex or 0)
	slot0_1.locked = slot0_1.settings.locked or false

	slot0_1:AddSprites()
end

slot0_0.AddSprites = function(slot0_1)
	table.Foreach(slot0_1.contextData.contextSprites or {}, function (slot0, slot1)
		slot0_1.contentText:AddSprite(slot1.name, LoadSprite(slot1.path, slot1.name))
	end)
end

slot0_0.createBtn = function(slot0_1, slot1_1)
	local slot2, slot5, slot3_1
	slot2 = slot1_1.btnType
	slot2 = slot2 or slot0_0.BUTTON_BLUE
	slot3_1 = slot1_1.noQuit
	slot5 = cloneTplTo(slot0_1._go.transform:Find("custom_btn_list/custom_button_" .. slot2), slot0_1._btnContainer)

	if slot1_1.label then
		go(slot5).name = slot1_1.label
	end

	SetActive(slot5, true)

	if slot1_1.scale then
		slot5.localScale = Vector2(slot1_1.scale.x or 1, slot1_1.scale.y or 1)
	end

	if slot2 == slot0_0.BUTTON_MEDAL then
		setText(slot5:Find("text"), slot1_1.text)
	elseif slot2 ~= slot0_0.BUTTON_RETREAT and slot2 ~= slot0_0.BUTTON_PREPAGE and slot2 ~= slot0_0.BUTTON_NEXTPAGE then
		slot0_1:updateButton(slot5, slot1_1.text, slot1_1.alignment)
	end

	if slot2 == slot0_0.BUTTON_BLUE_WITH_ICON and slot1_1.iconName then
		setImageSprite(slot5:Find("ticket/icon"), LoadSprite(slot1_1.iconName[1], slot1_1.iconName[2]))
	end

	if not slot1_1.hideEvent then
		onButton(slot0_1, slot5, function ()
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
		slot5:SetSiblingIndex(slot1_1.sibling)
	end

	return slot5
end

slot0_0.updateButton = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot1_0[slot2]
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

slot0_0.Loaded = function(slot0, slot1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0._tf, {
		groupName = slot1.groupName,
		parent = slot1.parent
	})
	pg.m02:sendNotification(GAME.OPEN_MSGBOX_DONE)
end

slot0_0.Clear = function(slot0)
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
	setActive(slot1:Find("icon_bg/slv"), false)

	slot2 = findTF(slot1, "icon_bg/icon")
	slot2.pivot = Vector2(0.5, 0.5)
	slot2.sizeDelta = Vector2(-4, -4)
	slot2.anchoredPosition = Vector2(0, 0)

	setActive(slot0.singleItemIntro, false)
	setText(slot0._singleItemSubIntroTF, "")

	for slot6 = 0, slot0._helpList.childCount - 1 do
		slot0._helpList:GetChild(slot6):Find("icon"):GetComponent(typeof(Image)).sprite = nil
	end

	for slot6, slot7 in pairs(slot0.pools) do
		if slot7 then
			PoolMgr.GetInstance():ReturnUI(slot7.name, slot7)
		end
	end

	slot0.pools = {}

	for slot6, slot7 in pairs(slot0.timers) do
		slot7:Stop()
	end

	slot0.timers = {}

	removeAllChildren(slot0._btnContainer)
	slot0.contentText:RemoveAllListeners()

	slot0.settings = nil
	slot0.enable = false
	slot0.locked = nil
end

slot0_0.willExit = function(slot0)
	slot0._pageUtil:Dispose()
end

slot0_0.hide = function(slot0)
	if not slot0.enable then
		return
	end

	slot0:Clear()
	slot0:closeView()
	pg.m02:sendNotification(GAME.CLOSE_MSGBOX_DONE)
end

return slot0_0
