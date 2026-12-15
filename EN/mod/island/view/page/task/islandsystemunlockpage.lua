local slot0_0
slot0_0 = class("IslandSystemUnlockPage", import(".Island3dTaskAcceptPage"))

slot0_0.getUIName = function(slot0)
	return "IslandSystemUnlockMsgBox"
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	local slot4, slot5_1, slot6_1
	slot0_0.super.super.Show(slot0_1)
	slot0_1:BlurPanel()
	setText(slot0_1.tipText, i18n("word_unlock"))

	slot4 = string.split((pg.island_ability_template[slot1] or {}).show_pop_text or "", "|")

	setText(slot0_1.chapterText, slot4[2] or "")
	setText(slot0_1.nameText, slot4[1] or "")

	slot0_1.onExit = slot2
	slot5_1 = slot0_1._tf:GetComponent(typeof(Animation))
	slot6_1 = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot6_1:SetEndEvent(function ()
		slot6_1:SetEndEvent(nil)
		slot5_1:Play("Anim_Island3dTaskAcceptUI_loop")

		slot0_1.onAnimationLoop = true
	end)
end

slot0_0.BlurPanel = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._go.transform)

	slot0.isBlurPanel = true
end

slot0_0.UnBlurPanel = function(slot0)
	if slot0.isBlurPanel then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._go.transform, pg.UIMgr.GetInstance().UIMain)
	end

	slot0.isBlurPanel = false
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0:UnBlurPanel()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:UnBlurPanel()
end

slot0_0.TouchEvent = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1._tf:GetComponent(typeof(Animation))

	if not slot0_1.onAnimationLoop then
		slot1:Play("Anim_Island3dTaskAcceptUI_loop")

		slot0_1.onAnimationLoop = true

		return
	end

	slot2_1 = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot2_1:SetEndEvent(function ()
		slot2_1:SetEndEvent(nil)

		if slot0_1.onExit then
			slot0_1.onExit()

			slot0_1.onExit = nil
		end

		slot0_1:Hide()
	end)
	slot1:Play("Anim_Island3dTaskAcceptUI_out")
end

return slot0_0
