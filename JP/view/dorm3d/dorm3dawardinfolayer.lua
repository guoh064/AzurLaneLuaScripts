slot0 = class("Dorm3dAwardInfoLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "Dorm3dAwardInfoUI"
end

slot0.init = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		if slot0_1.inAnimPlaying or slot0_1.isCloseAnim then
			return
		end

		slot0_1.isCloseAnim = true

		slot0_1._tf:GetComponent(typeof(Animation)):Play("anim_educate_awardinfo_award_out")
	end, SFX_CANCEL)
	slot0_1._tf:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		slot0_1:closeView()
	end)

	slot0_1.tipTF = slot0_1._tf:Find("panel/tip")

	setText(slot0_1.tipTF, i18n("child_close_tip"))

	slot0_1.itemContainer = slot0_1._tf:Find("panel/content")

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.didEnter = function(slot0_1)
	local slot1_1
	UIItemList.StaticAlign(slot0_1.itemContainer, slot0_1.itemContainer:Find("tpl"), #slot0_1.contextData.items, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.contextData.items[slot1]

			updateCustomDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_NEW_DROP, {
					style = "dorm",
					drop = slot3_2
				})
			end, SFX_PANEL)
		end
	end)

	slot0_1.inAnimPlaying = true
	slot1_1 = {}

	table.insert(slot1_1, function (slot0)
		slot0_1:managedTween(LeanTween.delayedCall, slot0, 0.33, nil)
	end)
	eachChild(slot0_1.itemContainer, function (slot0_2)
		if isActive(slot0_2) then
			setActive(slot0_2, false)
			table.insert(slot1_1, function (slot0)
				setActive(slot0_2, true)
				slot0_1:managedTween(LeanTween.delayedCall, slot0, 0.066, nil)
			end)
		end
	end)
	seriesAsync(slot1_1, function ()
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_1.inAnimPlaying = false
		end, 0.066, nil)
	end)
	pg.CriMgr.GetInstance():PlaySE_V3("ui-dorm_reward")
end

slot0.onBackPressed = function(slot0)
	triggerButton(slot0._tf:Find("bg"))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
