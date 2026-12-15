local slot0_0
slot0_0 = class("IslandRequestFriendBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandRequestFriendBox"
end

slot0_0.OnLoaded = function(slot0)
	setText(slot0._tf:Find("frame/title"), i18n("word_apply"))
	setText(slot0._tf:Find("Text"), i18n("friend_request_msg_title"))

	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.requestBtn = slot0._tf:Find("request")

	setText(slot0.requestBtn:Find("Text"), i18n("word_apply"))

	slot0.input = slot0._tf:Find("InputField")

	setText(slot0.input:Find("Placeholder"), i18n("friend_request_msg_placeholder"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.requestBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.input)

		pg.m02:sendNotification(GAME.FRIEND_SEND_REQUEST, {
			id = slot0_1.userId,
			msg = slot0
		})
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.userId = slot1

	setInputText(slot0.input, "")
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
