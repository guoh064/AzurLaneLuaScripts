local slot0_0
slot0_0 = class("ForcePlayerNameModificationPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "PlayerVitaeRenamePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.content = slot0._tf:Find("frame/border/tip"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("frame/queren")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel")
	slot0.inputField = slot0._tf:Find("frame/name_field")
	slot0.prompt = slot0._tf:Find("frame/border/prompt")

	setText(slot0._tf:Find("frame/top/title_list/infomation/title"), i18n("change_player_name_title"))
	setText(slot0._tf:Find("frame/name_field/Placeholder"), i18n("change_player_name_input_tip"))
	setText(slot0.confirmBtn:Find("Image"), i18n("word_ok"))
	setActive(slot0.cancelBtn, false)
	setAnchoredPosition(slot0.confirmBtn, {
		x = -365
	})
	setAnchoredPosition(slot0.inputField, {
		y = -30
	})
	setAnchoredPosition(slot0.prompt, {
		y = 43
	})

	slot1 = slot0.prompt:GetComponent(typeof(Text))
	slot1.alignment = TextAnchor.MiddleCenter
	slot1.fontSize = 27
	slot1.lineSpacing = 0.8
	slot1.verticalOverflow = ReflectionHelp.RefGetField(typeof("UnityEngine.VerticalWrapMode"), "Overflow")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		pg.m02:sendNotification(GAME.CHANGE_PLAYER_NAME, {
			type = 2,
			name = getInputText(slot0_1.inputField),
			onSuccess = function ()
				setInputText(slot0_1.inputField, "")

				if slot0_1.callback then
					slot0_1.callback()
				end

				slot0_1:Hide()
			end
		})
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0.showing = true

	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setText(slot0.prompt, i18n("change_player_name_illegal", getProxy(PlayerProxy):getRawData().name))

	slot0.callback = slot1
end

slot0_0.Hide = function(slot0)
	if slot0.showing then
		slot0.showing = false

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
		slot0_0.super.Hide(slot0)

		slot0.callback = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
