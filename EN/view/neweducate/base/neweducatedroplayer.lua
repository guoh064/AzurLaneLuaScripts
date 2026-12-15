local slot0_0
slot0_0 = class("NewEducateDropLayer", import("view.newEducate.base.NewEducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateDropUI"
end

slot0_0.init = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.drops = slot0_1.contextData.items or {}
	slot0_1.awardWindow = slot0_1._tf:Find("award_window")
	slot0_1.anim = slot0_1.awardWindow:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1.awardWindow:GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.tipTF = slot0_1.awardWindow:Find("tip")

	setText(slot0_1.tipTF, i18n("child_close_tip"))

	slot0_1.itemContainer = slot0_1.awardWindow:Find("scroll/content")
	slot0_1.itemTpl = slot0_1.awardWindow:Find("tpl")

	setActive(slot0_1.itemTpl, false)

	slot0_1.favorWindow = slot0_1._tf:Find("favor_window")
	slot0_1.favorLvTF = slot0_1.favorWindow:Find("gift/heart/level")

	setActive(slot0_1.awardWindow, false)
	setActive(slot0_1.favorWindow, false)
	slot0_1._tf:SetAsLastSibling()
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot3 = slot0_1.awardWindow

	onButton(slot0_1, slot3:Find("close"), function ()
		slot0_1:_close()
	end, SFX_CANCEL)
	seriesAsync({
		function (slot0)
			if slot0_1.contextData.isFavor then
				setActive(slot0_1.favorWindow, true)
				setText(slot0_1.favorLvTF, slot0_1.contextData.char:GetFavorInfo().lv)
				slot0_1:managedTween(LeanTween.delayedCall, slot0, 1, nil)
			else
				slot0()
			end
		end
	}, function ()
		slot0_1:ShowAwardWindow()
	end)
end

slot0_0.ShowAwardWindow = function(slot0_1)
	local slot1
	setActive(slot0_1.favorWindow, false)

	slot0_1.inAnimPlaying = true

	setActive(slot0_1.awardWindow, true)

	slot1 = slot0_1.anim

	slot1:Play("anim_educate_dropaward_in")

	slot1 = {}

	table.insert(slot1, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:managedTween(LeanTween.delayedCall, function ()
			slot0_2()
		end, 0.33, nil)
	end)

	for slot5_1 = 1, #slot0_1.drops do
		table.insert(slot1, function (slot0_2)
			local slot2, slot3, slot1_2
			slot1_2 = slot0_1.drops[slot5_1]
			slot2 = cloneTplTo(slot0_1.itemTpl, slot0_1.itemContainer)

			NewEducateHelper.UpdateItem(slot2, slot1_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(NewEducateBaseUI.ON_ITEM, {
					drop = slot1_2
				})
			end)

			slot3 = slot0_1

			slot3:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.066, nil)
		end)
	end

	seriesAsync(slot1, function ()
		local slot0
		slot0 = slot0_1

		slot0:managedTween(LeanTween.delayedCall, function ()
			slot0_1.inAnimPlaying = false
		end, 0.066, nil)
	end)
end

slot0_0._close = function(slot0)
	if pg.NewGuideMgr.GetInstance():IsBusy() then
		slot0:emit(slot0_0.ON_CLOSE)

		return
	end

	if slot0.inAnimPlaying or slot0.isCloseAnim then
		return
	end

	slot0.anim:Play("anim_educate_awardinfo_award_out")

	slot0.isCloseAnim = true
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.contextData.removeFunc then
		slot0.contextData.removeFunc()

		slot0.contextData.removeFunc = nil
	end
end

return slot0_0
