local slot0_0
slot0_0 = class("IslandInventoryUpgradePage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandInventoryUpgradeUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.consumeList = UIItemList.New(slot0._tf:Find("frame/bottom/consume/list"), slot0._tf:Find("frame/bottom/consume/list/tpl"))
	slot0.maxLevelTip = slot0._tf:Find("frame/bottom/bg/max_level")
	slot0.capacityTxt = slot0._tf:Find("frame/bottom/capacity/Text"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")
	slot0.levelTxt = slot0._tf:Find("frame/top/level"):GetComponent(typeof(Text))
	slot0.nextLevelTxt = slot0._tf:Find("frame/top/level/next"):GetComponent(typeof(Text))
	slot0.maxLevelTxt = slot0._tf:Find("frame/top/max_level"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("frame/top/close")

	setText(slot0._tf:Find("frame/top/title"), i18n("island_bag_upgrade_tip"))
	setText(slot0._tf:Find("frame/bottom/Text"), i18n("island_bag_upgrade_req"))
	setText(slot0._tf:Find("frame/bottom/bg/max_level"), i18n("island_bag_upgrade_max_level"))
	setText(slot0._tf:Find("frame/bottom/capacity/label"), i18n("island_bag_upgrade_capacity"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not getProxy(IslandProxy):GetIsland():GetInventoryAgency():CanUpgrade() then
			return
		end

		slot0_1:emit(IslandMediator.ON_UPGRADE_INVENTORY)
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	local slot1
	slot0_0.super.Show(slot0)

	slot1 = getProxy(IslandProxy):GetIsland()

	slot0:UpdateConsume(slot1)
	slot0:UpdateAddition(slot1)
	slot0:UpdateStyle(slot1)
end

slot0_0.UpdateStyle = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:GetInventoryAgency()
	slot3 = slot2:IsMaxLevel()

	setActive(slot0.confirmBtn, not slot3)
	setActive(slot0.maxLevelTxt.gameObject, slot3)
	setActive(slot0.levelTxt.gameObject, not slot3)

	if slot3 then
		slot0.maxLevelTxt.text = "Lv." .. slot2:GetLevel()
	end

	setActive(slot0.maxLevelTip, slot3)
	setGray(slot0.confirmBtn, not slot2:CanUpgrade(), true)
end

slot0_0.UpdateAddition = function(slot0, slot1)
	slot2 = slot1:GetInventoryAgency()
	slot3 = slot2:GetCapacity()
	slot4 = slot2:GetLevel()
	slot0.capacityTxt.text = "<color=#393a3c>" .. slot3 .. "</color><color=#39bfff> + " .. slot2:GetNextCapacity(slot4 + 1) - slot3 .. "</color>"
	slot0.levelTxt.text = "Lv." .. slot4
	slot0.nextLevelTxt.text = "Lv." .. slot4 + 1
end

slot0_0.UpdateConsume = function(slot0, slot1)
	local slot3_1
	slot3_1 = slot1:GetInventoryAgency():GetUpgradeConsume()

	slot0.consumeList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			slot4 = Drop.Create(slot3_1[slot1 + 1])

			updateCustomDrop(slot2, slot4)

			slot5 = slot4:getOwnedCount()

			setText(slot2:Find("icon_bg/count_bg/count"), setColorStr(slot5, slot4.count <= slot5 and COLOR_GREEN or COLOR_RED) .. "/" .. slot4.count)
		end
	end)
	slot0.consumeList:align(#slot3_1)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
