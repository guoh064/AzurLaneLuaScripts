local slot0, slot1_0, slot2_0
slot0 = class("IslandShipAttrUpgradePage", import("...base.IslandBasePage"))
slot1_0 = 1
slot2_0 = 2

slot0.getUIName = function(slot0)
	return "IslandShipAttrUpgradeUI"
end

slot0.OnLoaded = function(slot0)
	local slot1
	slot0.upgradeBtn = slot0._tf:Find("frame/btn_confirm")
	slot0.closeBtn = slot0._tf:Find("frame/frame_1/close")
	slot0.contentTxt = slot0._tf:Find("frame/frame_1/Text"):GetComponent(typeof(Text))
	slot0.delBtn = slot0._tf:Find("frame/frame_2/del")
	slot1 = slot0._tf
	slot0.maxBtn = slot1:Find("frame/frame_2/max")
	slot0.toggles = {
		[slot1_0] = slot0._tf:Find("frame/toggles/upgrade"),
		[slot2_0] = slot0._tf:Find("frame/toggles/limit")
	}
	slot0.uiAttrList = UIItemList.New(slot0._tf:Find("frame/attr"), slot0._tf:Find("frame/attr/tpl"))
	slot0.uiUpgradeList = UIItemList.New(slot0._tf:Find("frame/frame_2/items"), slot0._tf:Find("frame/frame_2/items/tpl"))
	slot0.emptyTr = slot0._tf:Find("frame/frame_2/empty")
	slot0.uiLimitConsumrList = UIItemList.New(slot0._tf:Find("frame/frame_3/items"), slot0._tf:Find("frame/frame_3/items/tpl"))

	setText(slot0._tf:Find("frame/frame_1/title"), i18n("island_ship_title1"))
	setText(slot0._tf:Find("frame/toggles/upgrade/Text"), i18n("island_ship_title2"))
	setText(slot0._tf:Find("frame/toggles/limit/Text"), i18n("island_ship_title3"))
	setText(slot0._tf:Find("frame/toggles/upgrade/Text_1"), i18n("island_ship_title2"))
	setText(slot0._tf:Find("frame/toggles/limit/Text_1"), i18n("island_ship_title3"))
	setText(slot0._tf:Find("frame/frame_2/sub_title/Text"), i18n("island_ship_title4"))
	setText(slot0._tf:Find("frame/frame_3/sub_title/Text"), i18n("island_ship_title4"))
	setText(slot0.upgradeBtn:Find("Text"), i18n("island_confirm"))
end

slot0.OnInit = function(slot0_1)
	local slot3, slot5, slot4_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/frame_1/title/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = i18n("island_chara_attr_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.delBtn, function ()
		slot0_1.selected = {}

		slot0_1:FlushAttrs(slot0_1.slectedAttrName)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot0_1:FillSelected()
	end, SFX_PANEL)

	slot4_1 = function()
		slot0_1:Confirm()
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.upgradeBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)
	end
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLNAD_SHIP_ATTR_UPGRADE_DONE, slot0.OnAttrUpgrade)
	slot0:AddListener(GAME.ISLNAD_SHIP_ATTR_LIMIT_UNLOCK_DONE, slot0.OnLimitUnlock)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLNAD_SHIP_ATTR_UPGRADE_DONE, slot0.OnAttrUpgrade)
	slot0:RemoveListener(GAME.ISLNAD_SHIP_ATTR_LIMIT_UNLOCK_DONE, slot0.OnLimitUnlock)
end

slot0.OnAttrUpgrade = function(slot0)
	slot0.selected = {}

	slot0:SwitchAttr(slot0.slectedAttrName)
end

slot0.OnLimitUnlock = function(slot0)
	slot0:SwitchPage(slot0.page)
end

slot0.OnShow = function(slot0, slot1)
	slot0.ship = slot1
	slot0.selected = {}

	slot0:BlurPanel()
	triggerToggle(slot0.toggles[slot1_0], true)
end

slot0.SwitchPage = function(slot0, slot1)
	slot0.page = slot1

	slot0:UpdateAttrPanel()
	slot0:UpdateContent()

	if slot0.page == slot2_0 then
		slot0:UpdateLimitUpgradeConsume()
	end
end

slot0.UpdateAttrPanel = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.ship
	slot0_1.attrTrs = {}

	slot0_1.uiAttrList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = IslandShipAttr.ATTRS[slot1 + 1]
			slot0_1.attrTrs[slot3] = slot2
			slot2:Find("grade_bg"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/IslandShipUI_atlas", IslandShipAttr.Grade2Img(slot1_1:GetAttrGrade(slot3))[2])

			setText(slot2:Find("name"), IslandShipAttr.ToChinese(slot3))
			slot0_1:UpdateAtrrValue(slot1_1, slot3)
		end
	end)
	slot0_1.uiAttrList:align(#IslandShipAttr.ATTRS)
end

slot0.UpdateAtrrValue = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot9, slot10
	slot3 = slot0_1.ship
	slot4 = slot0_1.attrTrs[slot2_1]

	if slot0_1.page == slot1_0 then
		setText(slot4:Find("value/value_1"), slot3:GetAttr(slot2_1))
		setText(slot4:Find("value/value_2"), "")
		setActive(slot4:Find("value/arr"), false)
		onToggle(slot0_1, slot4, function (slot0)
			if slot0 then
				slot0_1:SwitchAttr(slot2_1)
			end
		end, SFX_PANEL)
		setToggleEnabled(slot4, true)

		if slot0_1.slectedAttrName and slot2_1 == slot0_1.slectedAttrName then
			triggerToggle(slot4, true)
		elseif not slot0_1.slectedAttrName and slot2_1 == IslandShipAttr.ATTRS[1] then
			triggerToggle(slot4, true)
		end
	elseif slot0_1.page == slot2_0 then
		slot5 = Clone(slot3)

		slot5:SetUnlockExtraAttLimit()
		setActive(slot4:Find("value/arr"), true)
		setText(slot4:Find("value/value_1"), slot3:GetExtraAttrLimit(slot2_1))

		slot9 = slot5
		slot10 = slot2_1

		setText(slot4:Find("value/value_2"), slot5.GetExtraAttrLimit(slot9, slot10))
		setToggleEnabled(slot4, false)
		removeOnToggle(slot4)

		for slot9, slot10 in pairs(slot0_1.attrTrs) do
			setActive(slot10:Find("Image"), false)
		end
	end
end

slot0.UpdateLimitUpgradeConsume = function(slot0)
	local slot1, slot2, slot4, slot6, slot7, slot3_1
	slot1 = slot0.ship
	slot2 = slot1:IsUnlockExtraAttLimit()
	slot3_1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot4 = false

	if slot1:IsUnlockExtraAttLimit() then
		slot0.uiLimitConsumrList:align(0)
	else
		local slot5_1
		slot5_1 = slot1:GetExtraAttrLimitUnlockConsume()
		slot6 = slot0.uiLimitConsumrList

		slot6:make(function (slot0, slot1, slot2)
			local slot3, slot4
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot5_1[slot1 + 1]

				updateCustomDrop(slot2, slot3)

				slot4 = slot3_1:GetOwnCount(slot3.id)

				setText(slot2:Find("icon_bg/count_bg/count"), setColorStr(slot4, slot3.count <= slot4 and COLOR_GREEN or COLOR_RED) .. "/" .. slot3.count)
			end
		end)

		slot4 = _.all(slot5_1, function (slot0)
			return slot0.count <= slot3_1:GetOwnCount(slot0.id)
		end)
		slot6 = slot0.uiLimitConsumrList
		slot7 = slot6

		slot6.align(slot7, #slot5_1)
	end

	setGray(slot0.upgradeBtn, slot2 or not slot4)
end

slot0.SwitchAttr = function(slot0, slot1)
	local slot3
	slot0.selected = {}
	slot2 = slot0.ship

	slot0:ClearUpdateAttrValue(slot0.slectedAttrName)

	slot0.slectedAttrName = slot1
	slot3 = slot0:CanAddItemForAttrValue(slot1)

	if slot3 then
		slot0:FlushAttrs(slot1)
	else
		slot0.uiUpgradeList:align(0)
	end

	slot0:UpdateAttrValue()
	setActive(slot0.emptyTr, not slot3)
	setActive(slot0.delBtn, slot3)
	setActive(slot0.maxBtn, slot3)
end

slot0.FlushAttrs = function(slot0_1, slot1_1)
	local slot3_1
	slot3_1 = slot0_1.ship:GetUpgradeExtraAttrConsume(slot1_1)

	slot0_1.uiUpgradeList:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			updateCustomDrop(slot2_2, slot3_2)
			setText(slot2_2:Find("icon_bg/count_bg/count"), "X" .. getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetOwnCount(slot3_2.id))
			onButton(slot0_1, slot2_2, function ()
				if not slot0_1:CanAddItemForAttrValue(slot1_1, slot0_1.selected) then
					return
				end

				slot0_1:OpenAtrrCalcPanel(slot2_2, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot2_2:Find("calc/bg"), function ()
				slot0_1.selected[slot3_2.id] = (slot0_1.selected[slot3_2.id] or 0) - 1

				slot0_1:UpdateAttrCalcPanel(slot2_2, slot3_2)
			end, SFX_PANEL)
			slot0_1:UpdateAttrCalcPanel(slot2_2, slot3_2)
		end
	end)
	slot0_1.uiUpgradeList:align(#slot3_1)
end

slot0.ClearUpdateAttrValue = function(slot0, slot1)
	if not slot1 or slot1 == "" then
		return
	end

	setText(slot0.attrTrs[slot1]:Find("value/value_1"), slot0.ship:GetAttr(slot1))
end

slot0.OpenAtrrCalcPanel = function(slot0, slot1, slot2)
	if getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetOwnCount(slot2.id) <= (slot0.selected[slot2.id] or 0) then
		return
	end

	slot0.selected[slot2.id] = (slot0.selected[slot2.id] or 0) + 1

	slot0:UpdateAttrCalcPanel(slot1, slot2)
end

slot0.UpdateAttrCalcPanel = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.selected[slot2.id]
	slot3 = slot3 or 0

	setText(slot1:Find("calc/Text"), slot3)
	setActive(slot1:Find("calc"), slot3 > 0)
	slot0:UpdateAttrValue()
end

slot0.UpdateAttrValue = function(slot0)
	local slot1, slot11
	slot1 = slot0.slectedAttrName
	slot4, slot5, slot6 = slot0:CanAddItemForAttrValue(slot1, slot0.selected)
	slot11 = slot6 <= slot5 and "(MAX)" or string.format("(<color=#36a5fb>+%s</color>/%s)", slot5, slot6)

	setText(slot0.attrTrs[slot1]:Find("value/value_1"), slot0.ship:GetAttr(slot1) .. slot11)
	setGray(slot0.upgradeBtn, slot0:NothingSelected() and not slot4 or slot0:NothingSelected())
end

slot0.CanAddItemForAttrValue = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot0.ship
	slot6 = slot1
	slot4 = slot3:GetExtraAttrValue(slot6)
	slot5 = pairs
	slot6 = slot2 or {}

	for slot8, slot9 in slot5(slot6) do
		slot4 = slot4 + tonumber(IslandItem.New({
			id = slot8
		}):GetUseArg()) * slot9
	end

	slot5 = slot3:GetExtraAttrLimit(slot1)

	return slot4 < slot5, slot4, slot5
end

slot0.FillSelected = function(slot0)
	local slot1, slot4, slot5, slot3_1
	slot0.selected = {}
	slot1 = slot0.ship
	slot3_1 = getProxy(IslandProxy)
	slot3_1 = slot3_1:GetIsland()
	slot3_1 = slot3_1:GetInventoryAgency()
	slot4 = _.map(slot1:GetUpgradeExtraAttrConsume(slot0.slectedAttrName), function (slot0)
		return slot3_1:GetItemById(slot0.id) or IslandItem.New({
			number = 0,
			id = slot0.id
		})
	end)

	table.sort(slot4, function (slot0, slot1)
		return slot1:GetRarity() < slot0:GetRarity()
	end)

	slot5 = {}

	for slot9, slot10 in ipairs(slot4) do
		for slot14 = 1, slot10.count do
			if slot0:CanAddItemForAttrValue(slot0.slectedAttrName, slot5) then
				slot5[slot10.id] = (slot5[slot10.id] or 0) + 1
			else
				break
			end
		end
	end

	slot0.selected = slot5

	slot0:FlushAttrs(slot0.slectedAttrName)
end

slot0.UpdateContent = function(slot0)
	if slot0.page == slot1_0 then
		slot0.contentTxt.text = i18n("island_ship_lock_attr_tip")
	elseif slot0.page == slot2_0 then
		slot0.contentTxt.text = i18n("island_ship_unlock_limit_tip")
	end
end

slot0.Confirm = function(slot0)
	local slot1
	if slot0.page == slot1_0 then
		if not slot0.slectedAttrName or not slot0.ship then
			return
		end

		if slot0:NothingSelected() then
			return
		end

		if not slot0:CanAddItemForAttrValue(slot0.slectedAttrName) then
			return
		end

		slot1 = table.indexof(IslandShipAttr.ATTRS, slot0.slectedAttrName)

		if slot1 <= 0 then
			return
		end

		slot0:emit(IslandMediator.SHIP_ATTR_UPGRADE, slot0.ship.id, slot1, slot0.selected)
	elseif slot0.page == slot2_0 then
		if slot0.ship:IsUnlockExtraAttLimit() then
			return
		end

		slot0:emit(IslandMediator.SHIP_ATTR_LIMIT_UNLOCK, slot0.ship.id)
	end
end

slot0.NothingSelected = function(slot0)
	for slot4, slot5 in pairs(slot0.selected) do
		if slot5 > 0 then
			return false
		end
	end

	return true
end

slot0.OnHide = function(slot0)
	slot0:UnBlurPanel()
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()
end

return slot0
