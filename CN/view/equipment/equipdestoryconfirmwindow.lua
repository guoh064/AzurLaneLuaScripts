local slot0_0
slot0_0 = class("EquipDestoryConfirmWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "DestoryConfirmWindow"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")

	setActive(slot0._tf:Find("window/top/bg/infomation/title_en"), PLATFORM_CODE ~= PLATFORM_US)
	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("title_info"))

	slot0.cancelBtn = slot0._tf:Find("window/cancel_btn")
	slot0.confirmBtn = slot0._tf:Find("window/confirm_btn")

	setText(findTF(slot0.confirmBtn, "pic"), i18n("destroy_confirm_access"))
	setText(findTF(slot0.cancelBtn, "pic"), i18n("destroy_confirm_cancel"))

	slot0.title = slot0._tf:Find("window/content/Text")
	slot0.label = slot0._tf:Find("window/content/desc/label")

	setText(slot0.label, i18n("destory_ship_before_tip"))

	slot0.urLabel = slot0._tf:Find("window/content/desc/label1")
	slot0.urInput = slot0._tf:Find("window/content/desc/InputField")
	slot0.urOverflowLabel = slot0._tf:Find("window/content/desc/label2")

	setText(slot0.urOverflowLabel, i18n("destory_ur_pt_overflowa"))
	setText(slot0.urInput:Find("Placeholder"), i18n("box_ship_del_click"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Confirm()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.SetCallBack = function(slot0, slot1)
	slot0.callback = slot1
end

slot0_0.Confirm = function(slot0)
	if slot0.key then
		if slot0.key ~= tonumber(getInputText(slot0.urInput)) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("destory_ship_input_erro"))

			return
		end

		slot0:Hide()
		existCall(slot0.callback)
	else
		slot0:Hide()
		existCall(slot0.callback)
	end
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.key = nil
	slot0.equips = slot1

	slot0:SetCallBack(slot2)
	slot0:Updatelayout()
	slot0:UpdateEquips()
end

slot0_0.Updatelayout = function(slot0)
	local slot1, slot2
	slot1 = {}

	if underscore.any(slot0.equips, function (slot0)
		return slot0:getConfig("rarity") >= 4
	end) then
		table.insert(slot1, i18n("destroy_high_rarity_tip"))
	end

	if underscore.any(slot0.equips, function (slot0)
		return slot0:getConfig("level") > 1
	end) then
		table.insert(slot1, i18n("destroy_high_intensify_tip", ""))
	end

	if #slot1 == 0 then
		table.insert(slot1, i18n("destroy_importantequipment_tip"))
	end

	setText(slot0.title, i18n("destroy_eliteequipment_tip", table.concat(slot1, ",")))

	slot2 = underscore.any(slot0.equips, function (slot0)
		return slot0:isImportance()
	end)

	if slot2 and not slot0.key then
		slot0.key = math.random(100000, 999999)

		setText(slot0.urLabel, i18n("destroy_equip_rarity_tip", slot0.key))
	else
		setText(slot0.urLabel, "")
	end

	setActive(slot0.urOverflowLabel, false)
	setActive(slot0.urLabel, slot2)
	setActive(slot0.urInput, slot2)
end

slot0_0.UpdateEquips = function(slot0_1)
	local slot1, slot2
	mergeSort(slot0_1.equips, CompareFuncs({
		function (slot0)
			return -slot0:getConfig("rarity")
		end,
		function (slot0)
			return -slot0:getConfig("level")
		end
	}, true))

	if #slot0_1.equips > 5 then
		local slot2_1
		slot2_1 = slot0_1._tf

		setActive(slot2_1:Find("window/content/ships"), true)

		slot2_1 = slot0_1._tf

		setActive(slot2_1:Find("window/content/ships_single"), false)

		slot1 = slot0_1._tf
		slot1 = slot1:Find("window/content/ships/content")
		slot2_1 = slot1:GetComponent("LScrollRect")

		slot2_1.onUpdateItem = function(slot0, slot1)
			updateEquipment(tf(slot1), slot0_1.equips[slot0 + 1])
		end

		onNextTick(function ()
			slot2_1:SetTotalCount(#slot0_1.equips)
		end)

		return
	end

	slot1 = slot0_1._tf:Find("window/content/ships_single")
	slot2 = UIItemList.New(slot1, slot1:Find("IconTpl"))

	setActive(slot0_1._tf:Find("window/content/ships"), false)
	setActive(slot0_1._tf:Find("window/content/ships_single"), true)
	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateEquipment(slot2, slot0_1.equips[slot1 + 1])
		end
	end)
	slot2:align(#slot0_1.equips)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	slot0.key = nil
	slot0.callback = nil

	setInputText(slot0.urInput, "")
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
