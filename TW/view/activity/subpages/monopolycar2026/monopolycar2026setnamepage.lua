local slot0_0
slot0_0 = class("MonopolyCar2026SetNamePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MonopolyCar2026SetNameUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.confirmBtn = slot0._tf:Find("btn")
	slot0.input = slot0._tf:Find("main/input")
	slot0.bgTr = slot0._tf:Find("bg")

	setText(slot0.confirmBtn:Find("Text"), i18n("word_ok"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot1, slot2, slot3, slot8
		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

		if not slot1 or slot1:isEnd() then
			if slot0_1.callback then
				slot0_1.callback()
			end

			return
		end

		slot2 = slot1:getConfig("config_client").link_act
		slot3 = getInputText(slot0_1.input)

		if slot3 == "" then
			return
		end

		slot8 = {
			"spece_illegal_tip",
			"login_newPlayerScene_name_tooShort",
			"login_newPlayerScene_name_tooLong",
			"playerinfo_mask_word"
		}

		if not nameValidityCheck(slot3, 0, 20, slot8) then
			return
		end

		pg.m02:sendNotification(GAME.ACTIVITY_STORE_DATE, {
			intValue = 0,
			activity_id = slot2,
			strValue = slot3 or "",
			callback = function ()
				if slot0_1.callback then
					slot0_1.callback()
				end
			end
		})
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0.callback = slot1

	slot0_0.super.Show(slot0)
	slot0:BlurPanel()
end

slot0_0.BlurPanel = function(slot0)
	setParent(slot0.bgTr, pg.NewStoryMgr.GetInstance()._go)
	setParent(pg.NewStoryMgr.GetInstance()._go, pg.UIMgr.GetInstance().UIMain)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.UnBlurPanel = function(slot0)
	setParent(slot0.bgTr, slot0._tf)
	slot0.bgTr:SetAsFirstSibling()
	setParent(pg.NewStoryMgr.GetInstance()._go, pg.UIMgr.GetInstance().OverlayToast)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.Hide = function(slot0)
	slot0:UnBlurPanel()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0.callback = nil

	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
