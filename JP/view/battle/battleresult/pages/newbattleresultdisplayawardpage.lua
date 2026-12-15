local slot0_0
slot0_0 = class("NewBattleResultDisplayAwardPage", import("view.base.BaseEventLogic"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._tf = slot1

	slot0_0.super.Ctor(slot0, slot2)

	slot0.contextData = slot3
end

slot0_0.ExecuteAction = function(slot0, slot1, slot2)
	slot0[slot1](slot0, slot2)
end

slot0_0.SetUp = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1, slot3_1 = slot0_1:CollectDrops()

	seriesAsync({
		function (slot0)
			slot0_1:ShowAwards(slot2_1, slot3_1, slot0)
		end,
		function (slot0)
			slot0_1:ShowShips(slot2_1, slot0)
		end
	}, slot1)
end

slot0_0.ShowShips = function(slot0_1, slot1, slot2)
	local slot6, slot4_1, slot5_1
	slot4_1 = getProxy(BayProxy)
	slot4_1 = slot4_1:getNewShip(true)
	slot5_1 = {}

	_.each(slot4_1, function (slot0)
		if slot0:isMetaShip() then
			table.insert(slot5_1, slot0.configId)
		end
	end)
	_.each(slot1, function (slot0)
		local slot1, slot2, slot3, slot4
		slot1 = slot0.configId
		slot1 = slot1 or slot0.id

		if Ship.isMetaShipByConfigID(slot1) then
			slot2 = table.indexof(slot5_1, slot1)

			if slot2 then
				table.remove(slot5_1, slot2)
			else
				slot3 = Ship.New({
					configId = slot1
				})
				slot4 = getProxy(BayProxy):getMetaTransItemMap(slot3.configId)

				if slot4 then
					slot3:setReMetaSpecialItemVO(slot4)
				end

				table.insert(slot4_1, slot3)
			end
		end
	end)

	slot6 = {}

	for slot10 = math.max(1, #slot4_1 - #_.filter(slot1, function (slot0)
		return slot0.type == DROP_TYPE_SHIP
	end) + 1), #slot4_1 do
		local slot11_1
		slot11_1 = slot4_1[slot10]

		if PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == 1 or slot11_1.virgin or (pg.gameset.skip_duplicate_characters_rarity.key_value or ShipRarity.Gold) <= slot11_1:getRarity() then
			local slot14_1
			slot14_1 = slot0_1.contextData.system == SYSTEM_SCENARIO and slot0_1.contextData.autoSkipFlag

			table.insert(slot6, function (slot0)
				slot0_1:emit(NewBattleResultMediator.GET_NEW_SHIP, slot11_1, slot0, slot14_1 and not slot11_1.virgin and 3 or nil)
			end)
		end
	end

	seriesAsync(slot6, slot2)
end

slot0_0.ShowAwards = function(slot0, slot1, slot2, slot3)
	slot4 = slot0.contextData.autoSkipFlag

	if #slot1 > 0 then
		slot0:emit(BaseUI.ON_AWARD, {
			items = slot1,
			extraBonus = slot2,
			removeFunc = slot3,
			closeOnCompleted = slot4
		})
	else
		slot3()
	end
end

slot0_0.CollectDrops = function(slot0)
	local slot2, slot3
	slot1 = false
	slot2 = {}
	slot3 = NewBattleResultYumiaMaterialPage.YUMIA_MATERIAL_DROP_TYPE_LIST
	slot4 = ipairs
	slot5 = slot0.contextData.drops or {}

	for slot7, slot8 in slot4(slot5) do
		if not table.contains(slot3, slot8.type) then
			table.insert(slot2, slot8)
		end
	end

	slot4 = ipairs
	slot5 = slot0.contextData.extraDrops or {}

	for slot7, slot8 in slot4(slot5) do
		slot8.riraty = true

		if not table.contains(slot3, slot8.type) then
			table.insert(slot2, slot8)
		end
	end

	slot5 = ipairs
	slot6 = slot0.contextData.extraBuffList or {}

	for slot8, slot9 in slot5(slot6) do
		if pg.benefit_buff_template[slot9].benefit_type == Chapter.OPERATION_BUFF_TYPE_REWARD then
			slot1 = true

			break
		end
	end

	return slot2, slot1
end

slot0_0.Destroy = function(slot0)
	slot0.exited = true
end

return slot0_0
