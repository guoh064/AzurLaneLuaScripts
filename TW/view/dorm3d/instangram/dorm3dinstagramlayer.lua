local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("Dorm3dInstagramLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dInstagramUI"
end

slot0_0.getResource = function(slot0)
	local slot6, slot1_1, slot3_1, slot4_1, slot5_1
	slot1_1 = {
		"ui/instagramui_atlas"
	}

	slot3_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot4_1 = function(slot0, slot1)
		if noEmptyStr(slot1) then
			slot3_1(slot0 .. slot1)
		end
	end

	slot5_1 = function(slot0)
		local slot1, slot2
		slot1 = ipairs
		slot2 = slot0 or {}

		for slot4, slot5 in slot1(slot2) do
			slot4_1("qicon/", slot5:GetIcon())

			if slot5.GetReplyedList then
				slot5_1(slot5:GetReplyedList())
			end
		end
	end

	slot6 = getProxy(Dorm3dInsProxy):GetInstagramList((slot0.contextData or {}).apartmentGroupId) or {}

	for slot10, slot11 in ipairs(slot6) do
		slot4_1("dorm3dins/", slot11:GetPicture())
		slot4_1("dorm3dins/", slot11:GetBackground())
		slot4_1("qicon/", slot11:GetIcon())
		slot5_1(slot11:GetReplyedList())
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.GetInstagramList = function(slot0)
	slot1 = slot0.contextData.apartmentGroupId

	assert(slot1, "groupId can not be nil")

	return getProxy(Dorm3dInsProxy):GetInstagramList(slot1)
end

slot0_0.init = function(slot0)
	slot0.listTF = slot0._tf:Find("list")
	slot0.mainTF = slot0._tf:Find("main")
	slot0.closeBtn = slot0._tf:Find("closeBtn")
	slot0.noMsgTF = slot0._tf:Find("list/bg/no_msg")
	slot0.scrollBarTF = slot0._tf:Find("list/bg/scroll_bar")
	slot0.list = slot0._tf:Find("list/bg/scrollrect"):GetComponent("LScrollRect")
	slot0.mainBg = slot0._tf:Find("main/left_panel/bg")
	slot0.imageTF = slot0._tf:Find("main/left_panel/mask/Image"):GetComponent(typeof(Image))
	slot0.likeBtn = slot0._tf:Find("main/left_panel/heart")
	slot0.bubbleTF = slot0._tf:Find("main/left_panel/bubble")
	slot0.planeTF = slot0._tf:Find("main/left_panel/plane")
	slot0.likeCntTxt = slot0._tf:Find("main/left_panel/zan"):GetComponent(typeof(Text))
	slot0.pushTimeTxt = slot0._tf:Find("main/left_panel/time"):GetComponent(typeof(Text))
	slot0.iconTF = slot0._tf:Find("main/right_panel/top/head/icon")
	slot0.nameTxt = slot0._tf:Find("main/right_panel/top/name"):GetComponent(typeof(Text))
	slot0.centerTF = slot0._tf:Find("main/right_panel/center")
	slot0.contentTxt = slot0._tf:Find("main/right_panel/center/Text/Text"):GetComponent(typeof(Text))
	slot0.commentList = UIItemList.New(slot0._tf:Find("main/right_panel/center/bottom/scroll/content"), slot0._tf:Find("main/right_panel/center/bottom/scroll/content/tpl"))
	slot0.commentPanel = slot0._tf:Find("main/right_panel/last/bg2")
	slot0.optionalPanel = slot0._tf:Find("main/right_panel/last/bg2/option")
	slot0.scroll = slot0._tf:Find("main/right_panel/center/bottom/scroll")

	setText(slot0._tf:Find("main_bg/Text"), i18n("dorm3d_privatechat_topics"))
	setText(slot0.noMsgTF:Find("Text"), i18n("dorm3d_ins_no_msg"))
	slot0:OverlayPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	setActive(slot0_1.listTF, true)
	setActive(slot0_1.mainTF, false)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		if slot0_1.inDetail then
			slot0_1:ExitDetail()

			return
		end

		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)

	slot0_1.cards = {}

	slot0_1.list.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.list.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1:InitCards()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = Dorm3dInstagramCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		if slot2_1.instagram:IsLock() then
			return
		end

		slot0_1:EnterDetail(slot2_1.instagram)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot3 = Dorm3dInstagramCard.New(slot2)
		slot0.cards[slot2] = slot3
	end

	slot3:Update(slot0.display[slot1 + 1])
end

slot0_0.InitCards = function(slot0)
	local slot1
	slot1 = slot0:GetInstagramList()
	slot0.display = {}

	for slot5, slot6 in ipairs(slot1) do
		if not slot6:IsLock() and slot6:CanShow() then
			table.insert(slot0.display, slot6)
		end
	end

	table.sort(slot0.display, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:LockState()
		slot3 = slot1:LockState()

		if slot2 == slot3 then
			return slot3 < slot2
		else
			return slot1.id < slot0.id
		end
	end)

	if isActive(slot0.listTF) then
		slot0.list:SetTotalCount(#slot0.display)
	end

	setActive(slot0.noMsgTF, #slot0.display == 0)
	setActive(slot0.scrollBarTF, not #slot0.display == 0)
end

slot0_0.EnterDetail = function(slot0, slot1)
	slot0.contextData.instagram = slot1

	slot0:InitDetailPage()

	slot0.inDetail = true

	setActive(slot0.listTF, false)
	setActive(slot0.mainTF, true)
	scrollTo(slot0.scroll, 0, 1)
end

slot0_0.ExitDetail = function(slot0)
	slot0:emit(Dorm3dInstagramMediator.ON_EXIT, slot0.contextData.instagram.id)

	slot0.contextData.instagram = nil
	slot0.inDetail = false

	setActive(slot0.listTF, true)
	setActive(slot0.mainTF, false)
	slot0:ClosePlayerCommentPanel()
end

slot0_0.MarkRead = function(slot0, slot1)
	if slot1 and not slot1:IsRead() then
		slot0:emit(Dorm3dInstagramMediator.ON_READ, slot1.id)
	end
end

slot0_0.InitDetailPage = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.contextData.instagram

	slot0_1:MarkRead(slot1)

	slot0_1.pushTimeTxt.text = slot1:GetPushTime()

	LoadSpriteAsync("Dorm3dIns/" .. slot1:GetPicture(), "", function (slot0)
		setImageSprite(slot0_1.imageTF, slot0, false)
	end)

	slot2 = slot1:GetBackground()

	if slot2 and slot2 ~= "" then
		LoadSpriteAsync("Dorm3dIns/" .. slot2, "", function (slot0)
			setImageSprite(slot0_1.mainBg, slot0, false)
		end)
	end

	setImageSprite(slot0_1.iconTF, LoadSprite("qicon/" .. slot1:GetIcon()), false)

	slot0_1.nameTxt.text = slot1:GetName()
	slot0_1.contentTxt.text = slot1:GetText()

	onToggle(slot0_1, slot0_1.commentPanel, function (slot0)
		if slot0 then
			slot0_1:OpenPlayerCommentPanel()
		else
			slot0_1:ClosePlayerCommentPanel()
		end
	end, SFX_PANEL)
	slot0_1:UpdateLikeBtn()
	slot0_1:UpdateShareBtn()
	slot0_1:UpdateCommentList()
end

slot0_0.UpdateShareBtn = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.instagram

	onButton(slot0_1, slot0_1.planeTF, function ()
		slot0_1:emit(Dorm3dInstagramMediator.ON_SHARE, slot1_1.id)
	end, SFX_PANEL)
end

slot0_0.UpdateLikeBtn = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.contextData.instagram

	if not slot1_1 then
		return
	end

	slot2 = slot1_1:IsGood()

	if not slot2 then
		onButton(slot0_1, slot0_1.likeBtn, function ()
			slot0_1:emit(Dorm3dInstagramMediator.ON_LIKE, slot1_1.id)
		end, SFX_PANEL)
	else
		removeOnButton(slot0_1.likeBtn)
	end

	setActive(slot0_1.likeBtn:Find("heart"), slot2)

	slot0_1.likeBtn:GetComponent(typeof(Image)).enabled = not slot2
end

slot0_0.OnLikeInstagram = function(slot0)
	local slot1
	slot1 = slot0.contextData.instagram

	if not slot1 then
		return
	end

	slot0:UpdateLikeBtn()

	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.instagram.id == slot1.id then
			slot6:Update(slot1)

			break
		end
	end
end

slot1_0 = function(slot0, slot1, slot2)
	setText(slot1:Find("main/reply"), "reply")
	setText(slot1:Find("main/content"), HXSet.hxLan(SwitchSpecialChar(slot2:GetText())))
	setText(slot1:Find("main/time"), slot2:GetPushTime())

	if isa(slot2, InstagramPlayerComment3Dorm) then
		setImageSprite(slot1:Find("main/head/icon"), LoadSprite("ui/InstagramUI_atlas", "txdi_3"))
	else
		setImageSprite(slot1:Find("main/head/icon"), LoadSprite("qicon/" .. slot2:GetIcon()), false)
	end
end

slot2_0 = function(slot0, slot1, slot2)
	local slot5, slot4_1
	slot4_1 = _.select(slot2:GetReplyedList(), function (slot0)
		return slot0:CanShow()
	end)
	slot5 = UIItemList.New(slot1:Find("replys"), slot1:Find("replys/sub"))

	table.sort(slot4_1, function (slot0, slot1)
		if slot0.time == slot1.time then
			return slot0.id < slot1.id
		else
			return slot0.time < slot1.time
		end
	end)
	slot5:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot4_1[slot1 + 1]

			setImageSprite(slot2:Find("head/icon"), LoadSprite("qicon/" .. slot3:GetIcon()), false)
			setText(slot2:Find("content"), HXSet.hxLan(SwitchSpecialChar(slot3:GetText())))
		end
	end)
	slot5:align(#slot4_1)
end

slot3_0 = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = slot2:ExistAnyReplay()

	if slot3 then
		onToggle(slot0, slot1_1:Find("main/bubble"), function (slot0)
			setActive(slot1_1:Find("replys"), slot0)
		end, SFX_PANEL)
		slot2_0(slot0, slot1_1, slot2)
	else
		setActive(slot1_1:Find("replys"), false)
	end

	triggerToggle(slot1_1:Find("main/bubble"), slot3)

	slot1_1:Find("main/bubble"):GetComponent(typeof(Toggle)).enabled = slot3
end

slot0_0.UpdateCommentList = function(slot0_1)
	local slot1, slot3_1
	slot1 = slot0_1.contextData.instagram

	if not slot1 then
		return
	end

	slot3_1 = _.select(slot1:GetReplyedList(), function (slot0)
		return slot0:CanShow()
	end)

	table.sort(slot3_1, function (slot0, slot1)
		return slot0.time < slot1.time
	end)
	slot0_1.commentList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			slot1_0(slot0_1, slot2, slot3)
			slot3_0(slot0_1, slot2, slot3)
		end
	end)
	setActive(slot0_1.centerTF, false)
	setActive(slot0_1.centerTF, true)
	Canvas.ForceUpdateCanvases()
	slot0_1.commentList:align(#slot3_1)
end

slot0_0.OpenPlayerCommentPanel = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.instagram

	if not slot1_1:ExistAnyReplyable() then
		return
	end

	setActive(slot0_1.optionalPanel, true)

	slot2_1 = slot1_1:GetReplyableList()
	slot0_1.commentPanel:GetComponent(typeof(Image)).enabled = true
	slot0_1.commentPanel.sizeDelta = Vector2(0, #slot2_1 * 142 + 60)
	slot3 = UIItemList.New(slot0_1.optionalPanel, slot0_1.optionalPanel:Find("option1"))

	slot3:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2
			slot3 = slot2_1[slot1 + 1]
			slot5_2 = slot3.id
			slot6_2 = slot3.index

			setText(slot2:Find("Text"), HXSet.hxLan(slot3:GetText()))
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(Dorm3dInstagramMediator.ON_DISCUSS, slot1_1.id, slot5_2, slot6_2)
				slot0_1:ClosePlayerCommentPanel()
			end, SFX_PANEL)
		end
	end)
	slot3:align(#slot2_1)
end

slot0_0.ClosePlayerCommentPanel = function(slot0)
	slot0.commentPanel:GetComponent(typeof(Image)).enabled = false
	slot0.commentPanel.sizeDelta = Vector2(0, 0)

	setActive(slot0.optionalPanel, false)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.inDetail then
		slot0:ExitDetail()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.inDetail then
		slot0:ExitDetail()
	end

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0_0
