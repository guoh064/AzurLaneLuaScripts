slot0 = class("BackyardMsgBoxMgr")

slot0.Init = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1.view = slot1
	slot0_1.loaded = false
	slot3 = slot0_1:GetLoader()
	slot0_1.requestUI = slot3:GetPrefab("ui/BackYardMsgBox", "", true, function (slot0)
		if slot0_1.exited then
			return
		end

		setParent(slot0, pg.UIMgr.GetInstance().UIMain)

		slot0_1._go = slot0
		slot0_1._tf = slot0.transform
		slot0_1.frame = findTF(slot0_1._tf, "msg")
		slot0_1.closeBtn = findTF(slot0_1._tf, "frame/close")
		slot0_1.context = findTF(slot0_1._tf, "msg/Text"):GetComponent(typeof(Text))
		slot0_1.cancelBtn = findTF(slot0_1._tf, "msg/btns/btn2")
		slot0_1.confirmBtn = findTF(slot0_1._tf, "msg/btns/btn1")
		slot0_1.helpPanel = findTF(slot0_1._tf, "help_panel")
		slot0_1._helpList = slot0_1.helpPanel:Find("list")

		setText(slot0_1._tf:Find("frame/title"), i18n("words_information"))
		setText(slot0_1.cancelBtn:Find("Text"), i18n("word_cancel"))
		setText(slot0_1.confirmBtn:Find("Text"), i18n("battle_result_confirm"))

		slot0_1.loaded = true

		setActive(slot0_1._tf, false)
		slot2_1()
	end)

	pg.DelegateInfo.New(slot0_1.view)
end

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Show = function(slot0, slot1)
	setActive(slot0.frame, true)
	setActive(slot0.helpPanel, false)

	if not slot0.loaded then
		return
	end

	slot0.isShowMsg = true
	slot0.context.text = slot1.content
	slot0.onYes = slot1.onYes
	slot0.onNo = slot1.onNo

	slot0:Common(slot1)
end

slot0.Common = function(slot0_1, slot1)
	onButton(slot0_1.view, slot0_1.confirmBtn, function ()
		if slot0_1.onYes then
			slot0_1.onYes()
		end

		slot0_1:Hide()
	end, slot1.yesSound or SFX_PANEL)
	onButton(slot0_1.view, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1.view, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1.view, slot0_1.cancelBtn, function ()
		if slot0_1.onNo then
			slot0_1.onNo()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	setActive(slot0_1.cancelBtn, not slot1.hideNo)
	setActive(slot0_1._tf, true)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
end

slot0.ShowHelp = function(slot0, slot1)
	local slot2
	setActive(slot0.frame, false)
	setActive(slot0.helpPanel, true)

	slot2 = slot1.helps

	for slot6 = #slot2, slot0._helpList.childCount - 1 do
		Destroy(slot0._helpList:GetChild(slot6))
	end

	for slot6 = slot0._helpList.childCount, #slot2 - 1 do
		cloneTplTo(slot0._helpTpl, slot0._helpList)
	end

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot0._helpList:GetChild(slot6 - 1)

		setActive(slot8, true)
		setActive(slot8:Find("icon"), slot7.icon)
		setActive(findTF(slot8, "line"), slot7.line)

		slot10 = slot8:Find("richText"):GetComponent("RichText")

		setText(slot8, HXSet.hxLan(slot7.info and SwitchSpecialChar(slot7.info, true) or ""))
	end

	slot0:Common(slot1)
end

slot0.Hide = function(slot0)
	slot0.onYes = nil
	slot0.onNo = nil
	slot0.isShowMsg = false

	setActive(slot0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)
end

slot0.Destroy = function(slot0)
	slot0.exited = true

	if slot0.isShowMsg then
		slot0:Hide()
	end

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end
end

return slot0
