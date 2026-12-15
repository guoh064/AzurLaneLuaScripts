slot0 = class("BuildShipMsgBox", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "BuildShipMsgBoxUI"
end

slot0.OnLoaded = function(slot0)
	slot0.cancenlBtn = findTF(slot0._go, "window/btns/cancel_btn")
	slot0.confirmBtn = findTF(slot0._go, "window/btns/confirm_btn")
	slot0.closeBtn = findTF(slot0._go, "window/close_btn")
	slot0.count = 1
	slot0.minusBtn = findTF(slot0._go, "window/content/calc_panel/minus")
	slot0.addBtn = findTF(slot0._go, "window/content/calc_panel/add")
	slot0.maxBtn = findTF(slot0._go, "window/content/max")
	slot0.valueTxt = findTF(slot0._go, "window/content/calc_panel/Text"):GetComponent(typeof(Text))
	slot0.text = findTF(slot0._go, "window/content/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("window/btns/cancel_btn/Image/Image (1)"), i18n("text_cancel"))
	setText(slot0._tf:Find("window/btns/confirm_btn/Image/Image (1)"), i18n("text_confirm"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancenlBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.onConfirm then
			slot0_1.onConfirm(slot0_1.count)
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.minusBtn, function ()
		slot0_1.count = math.max(slot0_1.count - 1, 1)

		slot0_1:updateTxt(slot0_1.count)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addBtn, function ()
		if slot0_1.buildType == "ticket" and slot0_1.itemVO.count <= slot0_1.count then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tip_build_ticket_not_enough", slot0_1.itemVO:getConfig("name")))

			return
		end

		slot0_1.count = math.clamp(slot0_1.count + 1, 1, MAX_BUILD_WORK_COUNT)

		slot0_1:updateTxt(slot0_1.count)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot0_1.count = MAX_BUILD_WORK_COUNT

		if slot0_1.buildType == "ticket" then
			slot0_1.count = math.clamp(slot0_1.itemVO.count, 1, MAX_BUILD_WORK_COUNT)
		end

		slot0_1:updateTxt(slot0_1.count)
	end, SFX_PANEL)
end

slot0.updateTxt = function(slot0, slot1)
	slot0.valueTxt.text = slot1
	slot0.text.text = slot0:GetDesc(slot1)
end

slot0.GetDesc = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = ""

	switch(slot0_1.buildType, {
		base = function ()
			local slot0
			slot0 = slot0_1.buildPool

			if slot1_1 <= slot0_1.max and slot0_1.player.gold >= slot1_1 * slot0.use_gold and slot0_1.itemVO.count >= slot1_1 * slot0.number_1 then
				slot2_1 = i18n("build_ship_tip", slot1_1, slot0.name, slot1_1 * slot0.use_gold, slot1_1 * slot0.number_1, COLOR_GREEN)
			else
				slot2_1 = i18n("build_ship_tip", slot1_1, slot0.name, slot1_1 * slot0.use_gold, slot1_1 * slot0.number_1, COLOR_RED)
			end
		end,
		ticket = function ()
			if slot1_1 <= slot0_1.max and slot1_1 <= slot0_1.itemVO.count then
				slot2_1 = i18n("build_ship_tip_use_ticket", slot1_1, slot0_1.buildPool.name, slot1_1, slot0_1.itemVO:getConfig("name"), COLOR_GREEN)
			else
				slot2_1 = i18n("build_ship_tip_use_ticket", slot1_1, slot0_1.buildPool.name, slot1_1, slot0_1.itemVO:getConfig("name"), COLOR_RED)
			end
		end,
		medal = function ()
			if slot1_1 <= slot0_1.max and slot0_1.itemVO.count >= slot1_1 * slot0_1.cost then
				slot2_1 = i18n("honor_medal_support_tips_confirm", slot1_1, slot1_1 * slot0_1.cost, COLOR_GREEN)
			else
				slot2_1 = i18n("honor_medal_support_tips_confirm", slot1_1, slot1_1 * slot0_1.cost, COLOR_RED)
			end
		end
	})

	return slot2_1
end

slot0.Show = function(slot0, slot1)
	slot0.showing = true

	for slot5, slot6 in pairs(slot1) do
		slot0[slot5] = slot6
	end

	slot0.count = 1

	slot0:updateTxt(slot0.count)
	setText(slot0._tf:Find("window/content/title"), i18n(slot0.buildType == "medal" and "support_times_tip" or "build_times_tip"))
	setActiveViaLayer(slot0._go, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.Hide = function(slot0)
	slot0.showing = false

	if slot0._go then
		slot0.onConfirm = nil
		slot0.count = 1
		slot0.max = 1

		setActiveViaLayer(slot0._go, false)
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.isShowing = function(slot0)
	return slot0.showing
end

slot0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0
