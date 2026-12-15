local slot0_0
slot0_0 = class("MailConfirmationWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MailConfirmationMsgboxUI"
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.closeBtn = slot0_1._tf:Find("adapt/window/top/btnBack")

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.cancelButton = slot0_1._tf:Find("adapt/window/button_container/btn_not")
	slot0_1.confirmButton = slot0_1._tf:Find("adapt/window/button_container/btn_ok")
	slot0_1._window = slot0_1._tf:Find("adapt/window")
	slot0_1._window_details = slot0_1._tf:Find("adapt/window_details")
	slot0_1.titleTips = slot0_1._window:Find("top/bg/infomation/title")
	slot0_1._msgPanel = slot0_1._window:Find("msg_panel")
	slot0_1.contentText = slot0_1._window:Find("msg_panel/content")
	slot0_1._itemPanel = slot0_1._window:Find("item_panel")
	slot0_1._itemText = slot0_1._itemPanel:Find("tip/confire_text"):GetComponent(typeof(Text))
	slot0_1._itemListItemContainer = slot0_1._itemPanel:Find("scrollview/list")
	slot0_1._itemListItemTpl = slot0_1._itemListItemContainer:Find("item")
	slot0_1._deltailBtn = slot0_1._itemPanel:Find("tip/more_btn")
	slot0_1.rewardList = slot0_1._itemPanel:Find("scrollview/list"):GetComponent("LScrollRect")

	slot0_1.rewardList.onUpdateItem = function(slot0, slot1)
		local slot3
		updateDrop(tf(slot1):Find("IconTpl"), slot0_1.items[slot0 + 1])

		slot3 = tf(slot1):Find("IconTpl/name")

		setText(slot3, shortenString(getText(slot3), 4))
	end

	slot0_1._deltailBtnSelectBg = slot0_1._deltailBtn:Find("selectBg")
	slot0_1._deltailBtnUnSelectBg = slot0_1._deltailBtn:Find("unselectBg")
	slot0_1._totolmailCountText = slot0_1._window_details:Find("top/mail/Text")
	slot0_1._mailGettitle = slot0_1._window_details:Find("top/bg/infomation/title")
	slot0_1.lsrMailList = slot0_1._window_details:Find("item_panel/scrollview/list"):GetComponent("LScrollRect")

	slot0_1.lsrMailList.onUpdateItem = function(slot0, slot1)
		setText(tf(slot1):Find("Text"), shortenString(HXSet.hxLan(slot0_1.filterMails[slot0 + 1].title), 10))
	end

	slot0_1.mailids = {}

	onButton(slot0_1, slot0_1._deltailBtn, function ()
		if slot0_1.require then
			return
		end

		slot0_1.require = true

		slot0_1:emit(MailMediator.ON_GET_MAIL_TITLE, slot0_1.mailids, function (slot0)
			SetActive(slot0_1._deltailBtnUnSelectBg, false)
			SetActive(slot0_1._deltailBtnSelectBg, true)
			setActive(slot0_1._window_details, true)
			setText(slot0_1._mailGettitle, i18n("mail_getbox_title"))

			slot0_1.filterMails = slot0

			table.sort(slot0_1.filterMails, CompareFuncs({
				function (slot0)
					return -slot0.id
				end
			}))
			setText(slot0_1._totolmailCountText, #slot0_1.filterMails)
			slot0_1.lsrMailList:SetTotalCount(#slot0_1.filterMails, 0)
		end)
	end, SFX_PANEL)
	slot0_1:commonSettings()
	setText(slot0_1.cancelButton:Find("Text"), i18n("mail_box_cancel"))
	setText(slot0_1.confirmButton:Find("Text"), i18n("mail_box_confirm"))
	setText(slot0_1.titleTips, i18n("mail_boxtitle_information"))
end

slot0_0.showTipsBox = function(slot0, slot1)
	SetActive(slot0._msgPanel, true)
	setText(slot0.contentText, slot1.content)
end

slot0_0.showItemBox = function(slot0, slot1)
	SetActive(slot0._itemPanel, true)
	SetActive(slot0._deltailBtnUnSelectBg, true)
	SetActive(slot0._deltailBtnSelectBg, false)

	slot0.mailids = slot1.mailids
	slot0._itemText.text = slot1.content or ""

	setText(slot0._deltailBtn:Find("Text"), i18n("mail_take_maildetail_msgbox"))

	slot0.items = slot1.items

	slot0.rewardList:SetTotalCount(#slot0.items, 0)
end

slot0_0.commonSettings = function(slot0)
	setActive(slot0._msgPanel, false)
	setActive(slot0._itemPanel, false)
	setActive(slot0._window_details, false)

	slot0.require = false
end

slot0_0.Show = function(slot0_1, slot1_1)
	local slot2
	slot0_0.super.Show(slot0_1)

	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1._tf)
	slot0_1:commonSettings()
	switch(slot1_1.type, {
		[MailProxy.MailMessageBoxType.ReceiveAward] = function ()
			slot0_1:showItemBox(slot1_1)
		end,
		[MailProxy.MailMessageBoxType.ShowTips] = function ()
			slot0_1:showTipsBox(slot1_1)
		end
	})
	onButton(slot0_1, slot0_1.cancelButton, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmButton, function ()
		slot0_1:Hide()

		if slot1_1.onYes then
			slot1_1.onYes()
		end
	end, SFX_PANEL)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
