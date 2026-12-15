slot0 = class("IslandPostPlaceCard")

slot0.Ctor = function(slot0_1, slot1)
	local slot2, slot3, slot4
	pg.DelegateInfo.New(slot0_1)

	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot2 = slot0_1._tf
	slot0_1.nameTF = slot2:Find("name")
	slot2 = slot0_1._tf
	slot0_1.lockTF = slot2:Find("lock")
	slot3 = slot0_1._tf
	slot4 = slot0_1._tf
	slot0_1.itemUIList = UIItemList.New(slot3:Find("items"), slot4:Find("items/tpl"))
	slot2 = slot0_1.itemUIList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateSlotItem(slot0_1.slotIds[slot1 + 1], slot2)
		end
	end)

	slot3 = slot0_1._tf
	slot4 = slot0_1._tf
	slot0_1.shipUIList = UIItemList.New(slot3:Find("ships"), slot4:Find("ships/tpl"))
	slot2 = slot0_1.shipUIList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateSlotShip(slot0_1.slotIds[slot1 + 1], slot2)
		end
	end)

	slot0_1.timers = {}
end

slot0.Update = function(slot0, slot1, slot2)
	slot0:RemoveAllTimer()

	slot0.id = slot1
	slot0.onClickCommission = slot2
	slot3 = pg.island_production_place[slot0.id]

	setText(slot0.nameTF, slot3.name)

	slot0.buildingData = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0.id)

	setActive(slot0.lockTF, not slot0.buildingData)

	slot0.slotIds = {}
	slot0.slotId2CommissionId = {}

	for slot8, slot9 in ipairs(slot3.commission_slot) do
		table.insert(slot0.slotIds, pg.island_production_commission[slot9].slot)

		slot0.slotId2CommissionId[pg.island_production_commission[slot9].slot] = slot9
	end

	slot0.itemUIList:align(#slot0.slotIds)
	slot0.shipUIList:align(#slot0.slotIds)
end

slot0.UpdateSlot = function(slot0, slot1)
	slot2 = tostring(slot1)

	slot0:UpdateSlotItem(slot1, slot0.itemUIList.container:Find(slot2))
	slot0:UpdateSlotShip(slot1, slot0.shipUIList.container:Find(slot2))
end

slot0.UpdateSlotItem = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5
	slot2.name = slot1_1
	slot3 = slot0_1.buildingData
	slot3 = slot3 and slot0_1.buildingData:GetDelegationSlotData(slot1_1)

	setActive(slot2:Find("lock"), not slot3)
	setActive(slot2:Find("unlock"), slot3)
	slot0_1:RemoveTimer(slot1_1)

	if slot3 then
		slot4 = slot3:GetFormulaId()

		setActive(slot2:Find("unlock/add"), not slot4)
		setActive(slot2:Find("unlock/formula"), slot4)

		if slot4 then
			LoadImageSpriteAsync("island/" .. Drop.New({
				count = 0,
				type = DROP_TYPE_ISLAND_ITEM,
				id = pg.island_formula[slot4].commission_product[1][1]
			}):getConfigTable().icon, "", slot2:Find("unlock/formula/icon"))
		end

		slot5 = slot3:GetSlotRoleData()

		setActive(slot2:Find("unlock/formula/get"), not slot5)

		if slot5 then
			slot0_1:AddTimer(slot2, slot3)
		else
			slot2:Find("unlock/formula/fill"):GetComponent(typeof(Image)).fillAmount = 1
		end

		onButton(slot0_1, slot2, function ()
			existCall(slot0_1.onClickCommission, slot0_1.slotId2CommissionId[slot1_1])
		end, SFX_PANEL)
	else
		removeAllOnButton(slot2)
	end
end

slot0.UpdateSlotShip = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	slot2.name = slot1_1
	slot3 = slot0_1.buildingData
	slot3 = slot3 and slot0_1.buildingData:GetDelegationSlotData(slot1_1)

	setActive(slot2:Find("lock"), not slot3)
	setActive(slot2:Find("unlock"), slot3)

	if slot3 then
		slot4 = slot3:GetSlotRoleData()

		setActive(slot2:Find("unlock/add"), not slot4)
		setActive(slot2:Find("unlock/ship"), slot4)

		if slot4 then
			LoadImageSpriteAsync("squareicon/" .. IslandShip.StaticGetPrefab(slot4.ship_id), "", slot2:Find("unlock/ship/mask/icon"))
		end

		onButton(slot0_1, slot2, function ()
			existCall(slot0_1.onClickCommission, slot0_1.slotId2CommissionId[slot1_1])
		end, SFX_PANEL)
	else
		removeAllOnButton(slot2)
	end
end

slot0.AddTimer = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1, slot4_1
	slot0_1:RemoveTimer(slot2_1.id)

	slot3_1 = slot1_1:Find("unlock/formula/fill"):GetComponent(typeof(Image))

	slot4_1 = function()
		slot0_1:RemoveTimer(slot2_1.id)
		setActive(slot1_1:Find("unlock/formula/get"), true)

		slot3_1.fillAmount = 1
	end

	slot5 = Timer.New(function ()
		local slot0, slot1
		slot0 = slot2_1:GetSlotRoleData()

		if not slot0 then
			slot4_1()
		else
			slot1 = slot0:InCurrentTime()
			slot3_1.fillAmount = (pg.TimeMgr.GetInstance():GetServerTime() - slot0:InCurrentTimeStart(slot1)) / slot0:CurrentTimeNeed(slot1)
		end
	end, 1, -1)

	slot5:Start()
	slot5.func()

	slot0_1.timers[slot2_1.id] = slot5
end

slot0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0.RemoveAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()

		slot5 = nil
	end

	slot0.timers = {}
end

slot0.Dispose = function(slot0)
	slot0:RemoveAllTimer()
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
