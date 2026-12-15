local slot0_0
slot0_0 = class("ShipDestoryConfirmWindow", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "DestoryConfirmWindow"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"weaponframes",
		"shiptype",
		"ui/iconcolorful"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getShipResList = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	_.each(slot1 or {}, function (slot0)
		if slot0 then
			table.insertto(slot2_1, ResPathSupport.GetPaintingSquareIconListByPaintingName(slot0:getPainting()))
		end
	end)

	return slot2_1
end

slot0_0.downloadShipResList = function(slot0_1, slot1, slot2_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getShipResList(slot1), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot2_1()
	end)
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

slot0_0.ShowOneShipProtect = function(slot0_1, slot1_1, slot2_1)
	slot0_1:downloadShipResList(slot1_1, function ()
		slot0_1:ShowOneShipProtectAfterResDownload(slot1_1, slot2_1)
	end)
end

slot0_0.ShowOneShipProtectAfterResDownload = function(slot0_1, slot1, slot2)
	local slot3, slot4
	slot0_0.super.Show(slot0_1)

	slot3 = pg.UIMgr.GetInstance()

	slot3:BlurPanel(slot0_1._tf)

	slot0_1.key = nil
	slot0_1.ships = slot1

	slot0_1:SetCallBack(slot2)
	setText(slot0_1.title, i18n("unique_ship_tip1"))

	slot0_1.key = math.random(100000, 999999)

	setText(slot0_1.urLabel, i18n("unique_ship_tip2", slot0_1.key))
	setActive(slot0_1.urLabel, true)
	setActive(slot0_1.urInput, true)
	setActive(slot0_1.urOverflowLabel, false)
	mergeSort(slot0_1.ships, CompareFuncs({
		function (slot0)
			return -slot0.level
		end,
		function (slot0)
			return -slot0:getRarity()
		end
	}, true))

	if #slot0_1.ships > 5 then
		local slot4_1
		slot4_1 = slot0_1._tf

		setActive(slot4_1:Find("window/content/ships"), true)

		slot4_1 = slot0_1._tf

		setActive(slot4_1:Find("window/content/ships_single"), false)

		slot3 = slot0_1._tf
		slot3 = slot3:Find("window/content/ships/content")
		slot4_1 = slot3:GetComponent("LScrollRect")

		slot4_1.onUpdateItem = function(slot0, slot1)
			updateShip(tf(slot1), slot0_1.ships[slot0 + 1])
		end

		onNextTick(function ()
			slot4_1:SetTotalCount(#slot0_1.ships)
		end)

		return
	end

	setActive(slot0_1._tf:Find("window/content/ships"), false)
	setActive(slot0_1._tf:Find("window/content/ships_single"), true)

	slot3 = slot0_1._tf:Find("window/content/ships_single")
	slot4 = UIItemList.New(slot3, slot3:Find("IconTpl"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateShip(slot2, slot0_1.ships[slot1 + 1])
		end
	end)
	slot4:align(#slot0_1.ships)
end

slot0_0.Show = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	slot0_1:downloadShipResList(table.mergeArray(slot2_1 or {}, slot1_1 or {}), function ()
		slot0_1:ShowAfterResDownload(slot1_1, slot2_1, slot3_1, slot4_1)
	end)
end

slot0_0.ShowAfterResDownload = function(slot0, slot1, slot2, slot3, slot4)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.key = nil
	slot0.eliteShips = slot1
	slot0.highLevelShips = slot2
	slot0.overflow = slot3

	slot0:SetCallBack(slot4)
	slot0:Updatelayout()
	slot0:UpdateShips()
end

slot0_0.ShowEliteTag = function(slot0_1, slot1_1, slot2_1)
	slot0_1:downloadShipResList(slot1_1, function ()
		slot0_1:ShowEliteTagAfterResDownload(slot1_1, slot2_1)
	end)
end

slot0_0.ShowEliteTagAfterResDownload = function(slot0_1, slot1, slot2)
	local slot3, slot4
	slot0_0.super.Show(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	slot0_1:SetCallBack(slot2)
	setText(slot0_1.title, i18n("destroy_eliteship_tip", i18n("destroy_inHardFormation_tip")))
	setActive(slot0_1.urOverflowLabel, false)
	setActive(slot0_1.urLabel, false)
	setActive(slot0_1.urInput, false)

	slot0_1.ships = slot1

	if #slot0_1.ships > 5 then
		local slot4_1
		slot4_1 = slot0_1._tf

		setActive(slot4_1:Find("window/content/ships"), true)

		slot4_1 = slot0_1._tf

		setActive(slot4_1:Find("window/content/ships_single"), false)

		slot3 = slot0_1._tf
		slot3 = slot3:Find("window/content/ships/content")
		slot4_1 = slot3:GetComponent("LScrollRect")

		slot4_1.onUpdateItem = function(slot0, slot1)
			updateShip(tf(slot1), slot0_1.ships[slot0 + 1])
		end

		onNextTick(function ()
			slot4_1:SetTotalCount(#slot0_1.ships)
		end)

		return
	end

	setActive(slot0_1._tf:Find("window/content/ships"), false)
	setActive(slot0_1._tf:Find("window/content/ships_single"), true)

	slot3 = slot0_1._tf:Find("window/content/ships_single")
	slot4 = UIItemList.New(slot3, slot3:Find("IconTpl"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateShip(slot2, slot0_1.ships[slot1 + 1])
		end
	end)
	slot4:align(#slot0_1.ships)
end

slot0_0.Updatelayout = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0.eliteShips
	slot2 = slot0.highLevelShips
	slot3 = {}

	if #slot1 > 0 then
		table.insert(slot3, i18n("destroy_high_rarity_tip"))
	end

	if #slot2 > 0 then
		table.insert(slot3, i18n("destroy_high_level_tip", ""))
	end

	setText(slot0.title, i18n("destroy_eliteship_tip", table.concat(slot3, "、")))

	slot4 = _.any(slot1, function (slot0)
		return ShipRarity.SSR <= slot0:getConfig("rarity")
	end)

	if slot4 and not slot0.key then
		slot0.key = math.random(100000, 999999)

		setText(slot0.urLabel, i18n("destroy_ur_rarity_tip", slot0.key))
	else
		setText(slot0.urLabel, "")
	end

	setActive(slot0.urOverflowLabel, slot4 and slot0.overflow)
	setActive(slot0.urLabel, slot4)
	setActive(slot0.urInput, slot4)
end

slot0_0.UpdateShips = function(slot0_1)
	local slot3, slot4, slot5
	slot3 = table.mergeArray(slot0_1.highLevelShips, slot0_1.eliteShips)

	mergeSort(slot3, CompareFuncs({
		function (slot0)
			return -slot0.level
		end,
		function (slot0)
			return -slot0:getRarity()
		end
	}, true))

	slot0_1.ships = slot3

	if #slot0_1.ships > 5 then
		local slot5_1
		slot5_1 = slot0_1._tf

		setActive(slot5_1:Find("window/content/ships"), true)

		slot5_1 = slot0_1._tf

		setActive(slot5_1:Find("window/content/ships_single"), false)

		slot4 = slot0_1._tf
		slot4 = slot4:Find("window/content/ships/content")
		slot5_1 = slot4:GetComponent("LScrollRect")

		slot5_1.onUpdateItem = function(slot0, slot1)
			updateShip(tf(slot1), slot0_1.ships[slot0 + 1])
		end

		onNextTick(function ()
			slot5_1:SetTotalCount(#slot0_1.ships)
		end)

		return
	end

	setActive(slot0_1._tf:Find("window/content/ships"), false)
	setActive(slot0_1._tf:Find("window/content/ships_single"), true)

	slot4 = slot0_1._tf:Find("window/content/ships_single")
	slot5 = UIItemList.New(slot4, slot4:Find("IconTpl"))

	slot5:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateShip(slot2, slot0_1.ships[slot1 + 1])
		end
	end)
	slot5:align(#slot0_1.ships)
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
