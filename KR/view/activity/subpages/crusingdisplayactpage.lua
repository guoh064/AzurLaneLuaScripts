slot0 = class("CrusingDisplayActPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot0_1.bgBase = slot0_1._tf:Find("bg_base")
	slot0_1.bgPay = slot0_1._tf:Find("bg_pay")
	slot0_1.btnGoBase = slot0_1._tf:Find("AD/btn_go_base")

	onButton(slot0_1, slot0_1.btnGoBase, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CRUSING)
	end, SFX_CONFIRM)

	slot0_1.btnGoPay = slot0_1._tf:Find("AD/btn_go_pay")

	onButton(slot0_1, slot0_1.btnGoPay, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CRUSING)
	end, SFX_CONFIRM)

	slot1 = slot0_1._tf:Find("AD/info_panel")
	slot0_1.toggleBase = slot1:Find("toggle_base")

	onToggle(slot0_1, slot0_1.toggleBase, function (slot0)
		if slot0_1.LTBase then
			LeanTween.cancel(slot0_1.LTBase)
		end

		slot0_1.LTBase = LeanTween.alpha(slot0_1.bgBase, slot0 and 1 or 0, 0.5).uniqueId
	end, SFX_PANEL)

	slot0_1.togglePay = slot1:Find("toggle_pay")

	onToggle(slot0_1, slot0_1.togglePay, function (slot0)
		if slot0_1.LTPay then
			LeanTween.cancel(slot0_1.LTPay)
		end

		slot0_1.LTPay = LeanTween.alpha(slot0_1.bgPay, slot0 and 1 or 0, 0.5).uniqueId
	end, SFX_PANEL)

	slot0_1.btnPay = slot1:Find("unlock_panel/btn_unlock")

	onButton(slot0_1, slot0_1.btnPay, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CHARGE, {
			wrap = ChargeScene.TYPE_PICK
		})
	end, SFX_CONFIRM)

	slot0_1.markPay = slot1:Find("unlock_panel/mark_unlocked")
	slot0_1.textPay = slot1:Find("text_pay")
end

slot0.OnDataSetting = function(slot0)
	slot0.isPay = slot0.activity.data2 == 1
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.textPay:Find("before"), not slot0_1.isPay)
	setActive(slot0_1.textPay:Find("after"), slot0_1.isPay)
	setActive(slot0_1.btnPay, not slot0_1.isPay)
	setActive(slot0_1.markPay, slot0_1.isPay)

	slot1 = #slot0_1.activity:GetCrusingUnreceiveAward() > 0

	setActive(slot0_1.btnGoBase:Find("tip"), slot1)
	setActive(slot0_1.btnGoPay:Find("tip"), slot1)
	onNextTick(function ()
		if slot0_1.isPay then
			triggerToggle(slot0_1.togglePay, true)
		else
			triggerToggle(slot0_1.toggleBase, true)

			if PlayerPrefs.GetInt("first_crusing_page_display:" .. slot0_1.activity.id, 0) == 0 then
				PlayerPrefs.SetInt("first_crusing_page_display:" .. slot0_1.activity.id, 1)

				slot0_1.LTFirst = LeanTween.delayedCall(3, System.Action(function ()
					triggerToggle(slot0_1.togglePay, true)

					slot0_1.LTFirst = LeanTween.delayedCall(3, System.Action(function ()
						triggerToggle(slot0_1.toggleBase, true)
					end)).uniqueId
				end)).uniqueId
			end
		end
	end)
end

slot0.OnHideFlush = function(slot0)
	if slot0.LTFirst then
		LeanTween.cancel(slot0.LTFirst)

		slot0.LTFirst = nil
	end
end

slot0.OnDestroy = function(slot0)
	if slot0.LTFirst then
		LeanTween.cancel(slot0.LTFirst)

		slot0.LTFirst = nil
	end

	if slot0.LTBase then
		LeanTween.cancel(slot0.LTBase)

		slot0.LTBase = nil
	end

	if slot0.LTPay then
		LeanTween.cancel(slot0.LTPay)

		slot0.LTPay = nil
	end
end

return slot0
