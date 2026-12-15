local slot0_0
slot0_0 = class("InstagramLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "InstagramUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in pairs(getProxy(InstagramProxy):GetData()) do
		table.insert(slot1, "qicon/" .. slot7:GetIcon())
		table.insert(slot1, slot7:GetImage())
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.preload = function(slot0, slot1)
	slot0:SetProxy(getProxy(InstagramProxy))
	slot1()
end

slot0_0.SetProxy = function(slot0, slot1)
	slot0.proxy = slot1
	slot0.instagramVOById = slot1:GetData()
	slot0.messages = slot1:GetMessages()
end

slot0_0.UpdateSelectedInstagram = function(slot0, slot1)
	if slot0.contextData.instagram and slot0.contextData.instagram.id == slot1 then
		slot0.contextData.instagram = slot0.instagramVOById[slot1]

		slot0:UpdateCommentList()
	end
end

slot0_0.init = function(slot0)
	slot1 = GameObject.Find("MainObject")
	slot0.downloadmgr = BulletinBoardMgr.Inst
	slot0.listTF = slot0._tf:Find("list")
	slot0.mainTF = slot0._tf:Find("main")
	slot0.closeBtn = slot0._tf:Find("closeBtn")
	slot0.noMsgTF = slot0._tf:Find("list/bg/no_msg")
	slot0.scrollBarTF = slot0._tf:Find("list/bg/scroll_bar")
	slot0.list = slot0._tf:Find("list/bg/scrollrect"):GetComponent("LScrollRect")
	slot0.imageTF = slot0._tf:Find("main/left_panel/mask/Image"):GetComponent(typeof(RawImage))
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

	setText(slot0._tf:Find("closeBtn/Text"), i18n("word_back"))

	slot0.sprites = {}
	slot0.timers = {}
	slot0.toDownloadList = {}

	slot0:OverlayPanel(slot0._tf)
end

slot0_0.SetImageByUrl = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5
	if not slot1_1 or slot1_1 == "" then
		setActive(slot2_1.gameObject, false)

		if slot3_1 then
			slot3_1()
		end
	else
		setActive(slot2_1.gameObject, true)

		slot4 = slot0_1.sprites[slot1_1]

		if slot4 then
			slot2_1.texture = slot4

			if slot3_1 then
				slot3_1()
			end
		else
			slot2_1.enabled = false
			slot5 = slot0_1.downloadmgr

			slot5:GetTexture("ins", "1", slot1_1, UnityEngine.Events.UnityAction_UnityEngine_Texture(function (slot0)
				if slot0_1.exited then
					return
				end

				if not slot0_1.sprites then
					return
				end

				slot0_1.sprites[slot1_1] = slot0
				slot2_1.texture = slot0
				slot2_1.enabled = true

				if slot3_1 then
					slot3_1()
				end
			end))
			table.insert(slot0_1.toDownloadList, slot1_1)
		end
	end
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:SetUp()

	slot0_1.cards = {}

	slot0_1.list.onInitItem = function(slot0)
		local slot1_2
		slot1_2 = InstagramCard.New(slot0, slot0_1)

		onButton(slot0_1, slot1_2._go, function ()
			slot0_1:EnterDetail(slot1_2.instagram)
		end, SFX_PANEL)

		slot0_1.cards[slot0] = slot1_2
	end

	slot0_1.list.onUpdateItem = function(slot0, slot1)
		local slot2
		slot2 = slot0_1.cards[slot1]

		if not slot2 then
			slot2 = InstagramCard.New(slot1)
			slot0_1.cards[slot1] = slot2
		end

		slot2:Update(slot0_1.instagramVOById[slot0_1.display[slot0 + 1].id])
	end

	slot0_1:InitList()
end

slot0_0.SetUp = function(slot0_1)
	setActive(slot0_1.listTF, true)
	setActive(slot0_1.mainTF, false)
	setActive(slot0_1.closeBtn, false)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		if slot0_1.inDetail then
			slot0_1:ExitDetail()
		end
	end, SFX_PANEL)
end

slot0_0.InitList = function(slot0)
	slot0.display = _.map(slot0.messages, function (slot0)
		return {
			time = slot0:GetLasterUpdateTime(),
			id = slot0.id,
			order = slot0:GetSortIndex()
		}
	end)

	table.sort(slot0.display, function (slot0, slot1)
		if slot0.order == slot1.order then
			return slot1.id < slot0.id
		else
			return slot1.order < slot0.order
		end
	end)

	if isActive(slot0.listTF) then
		slot0.list:SetTotalCount(#slot0.display)
	end

	setActive(slot0.noMsgTF, #slot0.display == 0)
	setActive(slot0.scrollBarTF, not #slot0.display == 0)
end

slot0_0.UpdateInstagram = function(slot0, slot1, slot2)
	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.instagram and slot7.instagram.id == slot1 then
			slot7:Update(slot0.instagramVOById[slot1], slot2)
		end
	end
end

slot0_0.EnterDetail = function(slot0, slot1)
	slot0.contextData.instagram = slot1

	slot0:InitDetailPage()

	slot0.inDetail = true

	setActive(slot0.listTF, false)
	setActive(slot0.mainTF, true)
	setActive(slot0.closeBtn, true)
	pg.SystemGuideMgr.GetInstance():Play(slot0)
	slot0:RefreshInstagram()
	scrollTo(slot0.scroll, 0, 1)
end

slot0_0.ExitDetail = function(slot0)
	local slot1
	slot1 = slot0.contextData.instagram

	if slot1 and not slot1:IsReaded() then
		slot0:emit(InstagramMediator.ON_READED, slot1.id)
	end

	slot0.contextData.instagram = nil
	slot0.inDetail = false

	setActive(slot0.listTF, true)
	setActive(slot0.mainTF, false)
	setActive(slot0.closeBtn, false)
	slot0:CloseCommentPanel()
end

slot0_0.RefreshInstagram = function(slot0)
	local slot1, slot2
	slot1 = slot0.contextData.instagram
	slot2 = slot1:GetFastestRefreshTime()

	if slot2 and slot2 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
		slot0:emit(InstagramMediator.ON_REPLY_UPDATE, slot1.id)
	end
end

slot0_0.InitDetailPage = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.instagram

	slot0_1:SetImageByUrl(slot1_1:GetImage(), slot0_1.imageTF)
	onButton(slot0_1, slot0_1.planeTF, function ()
		slot0_1:emit(InstagramMediator.ON_SHARE, slot1_1.id)
	end, SFX_PANEL)

	slot0_1.pushTimeTxt.text = slot1_1:GetPushTime()

	setImageSprite(slot0_1.iconTF, LoadSprite("qicon/" .. slot1_1:GetIcon()), false)

	slot0_1.nameTxt.text = slot1_1:GetName()
	slot0_1.contentTxt.text = slot1_1:GetContent()

	onToggle(slot0_1, slot0_1.commentPanel, function (slot0)
		if slot0 then
			slot0_1:OpenCommentPanel()
		else
			slot0_1:CloseCommentPanel()
		end
	end, SFX_PANEL)
	slot0_1:UpdateLikeBtn()
	slot0_1:UpdateCommentList()
end

slot0_0.UpdateLikeBtn = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.contextData.instagram
	slot2 = slot1_1:IsLiking()

	if not slot2 then
		onButton(slot0_1, slot0_1.likeBtn, function ()
			slot0_1:emit(InstagramMediator.ON_LIKE, slot1_1.id)
		end, SFX_PANEL)
	else
		removeOnButton(slot0_1.likeBtn)
	end

	setActive(slot0_1.likeBtn:Find("heart"), slot2)

	slot0_1.likeBtn:GetComponent(typeof(Image)).enabled = not slot2
	slot0_1.likeCntTxt.text = i18n("ins_word_like", slot1_1:GetLikeCnt())
end

slot0_0.UpdateCommentList = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1 = slot0_1.contextData.instagram

	if not slot1 then
		return
	end

	slot2_1, slot3 = slot1:GetCanDisplayComments()

	table.sort(slot2_1, function (slot0, slot1)
		return slot0.time < slot1.time
	end)
	slot0_1.commentList:make(function (slot0, slot1, slot2_2)
		local slot3, slot4, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]
			slot4 = slot3:HasReply()

			setText(slot2_2:Find("main/reply"), slot3:GetReplyBtnTxt())
			setText(slot2_2:Find("main/content"), HXSet.hxLan(SwitchSpecialChar(slot3:GetContent())))
			setText(slot2_2:Find("main/bubble/Text"), slot3:GetReplyCnt())
			setText(slot2_2:Find("main/time"), slot3:GetTime())

			if slot3:GetType() == Instagram.TYPE_PLAYER_COMMENT then
				slot6, slot7 = slot3:GetIcon()

				setImageSprite(slot2_2:Find("main/head/icon"), GetSpriteFromAtlas(slot6, slot7))
			else
				setImageSprite(slot2_2:Find("main/head/icon"), LoadSprite("qicon/" .. slot3:GetIcon()), false)
			end

			if slot4 then
				onToggle(slot0_1, slot2_2:Find("main/bubble"), function (slot0)
					setActive(slot2_2:Find("replys"), slot0)
				end, SFX_PANEL)
				slot0_1:UpdateReplys(slot2_2, slot3)
				triggerToggle(slot2_2:Find("main/bubble"), true)
			else
				setActive(slot2_2:Find("replys"), false)
				triggerToggle(slot2_2:Find("main/bubble"), false)
			end

			slot2_2:Find("main/bubble"):GetComponent(typeof(Toggle)).enabled = slot4
		end
	end)
	setActive(slot0_1.centerTF, false)
	setActive(slot0_1.centerTF, true)
	Canvas.ForceUpdateCanvases()
	slot0_1.commentList:align(#slot2_1)
end

slot0_0.UpdateReplys = function(slot0, slot1, slot2)
	local slot4, slot5, slot3_1
	slot3_1, slot4 = slot2:GetCanDisplayReply()
	slot5 = UIItemList.New(slot1:Find("replys"), slot1:Find("replys/sub"))

	table.sort(slot3_1, function (slot0, slot1)
		if slot0.level == slot1.level then
			if slot0.time == slot1.time then
				return slot0.id < slot1.id
			else
				return slot0.time < slot1.time
			end
		else
			return slot0.level < slot1.level
		end
	end)
	slot5:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			setImageSprite(slot2:Find("head/icon"), LoadSprite("qicon/" .. slot3:GetIcon()), false)
			setText(slot2:Find("content"), HXSet.hxLan(SwitchSpecialChar(slot3:GetContent())))
		end
	end)
	slot5:align(#slot3_1)
end

slot0_0.OpenCommentPanel = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.instagram

	if not slot1_1:CanOpenComment() then
		return
	end

	setActive(slot0_1.optionalPanel, true)

	slot2_1 = slot1_1:GetOptionComment()
	slot0_1.commentPanel:GetComponent(typeof(Image)).enabled = true
	slot0_1.commentPanel.sizeDelta = Vector2(0, #slot2_1 * 142 + 60)
	slot3 = UIItemList.New(slot0_1.optionalPanel, slot0_1.optionalPanel:Find("option1"))

	slot3:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2
			slot3 = slot1 + 1
			slot5_2 = slot2_1[slot3].id
			slot6_2 = slot2_1[slot3].index

			setText(slot2:Find("Text"), HXSet.hxLan(slot2_1[slot3].text))
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(InstagramMediator.ON_COMMENT, slot1_1.id, slot6_2, slot5_2)
				slot0_1:CloseCommentPanel()
			end, SFX_PANEL)
		end
	end)
	slot3:align(#slot2_1)
end

slot0_0.CloseCommentPanel = function(slot0)
	slot0.commentPanel:GetComponent(typeof(Image)).enabled = false
	slot0.commentPanel.sizeDelta = Vector2(0, 0)

	setActive(slot0.optionalPanel, false)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.inDetail then
		slot0:ExitDetail()

		return
	end

	slot0:emit(InstagramMediator.CLOSE_ALL)
end

slot0_0.CloseDetail = function(slot0)
	if slot0.inDetail then
		slot0:ExitDetail()

		return
	end
end

slot0_0.willExit = function(slot0)
	slot1 = ipairs
	slot2 = slot0.toDownloadList or {}

	for slot4, slot5 in slot1(slot2) do
		slot0.downloadmgr:StopLoader(slot5)
	end

	slot0.toDownloadList = {}

	slot0:UnOverlayPanel(slot0._tf)
	slot0:ExitDetail()

	for slot4, slot5 in pairs(slot0.sprites) do
		if not IsNil(slot5) then
			Object.Destroy(slot5)
		end
	end

	slot0.sprites = nil

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0_0
