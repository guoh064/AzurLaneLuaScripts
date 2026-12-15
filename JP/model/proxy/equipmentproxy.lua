local slot6, slot0_0
slot0_0 = class("EquipmentProxy", import(".NetProxy"))
slot0_0.EQUIPMENT_UPDATED = "equipment updated"
slot0_0.EQUIPMENT_SKIN_UPDATED = "equipment skin updated"
slot0_0.SPWEAPONS_UPDATED = "spweapons updated"
slot0_0.MAX_SPWEAPON_BAG = 2000

slot0_0.register = function(slot0_1)
	slot0_1.data = {}
	slot0_1.equipmentSkinIds = {}
	slot0_1.shipIdListInTimeLimit = {}
	slot0_1.spWeapons = {}
	slot0_1.spWeaponCapacity = 0

	slot0_1:on(14001, function (slot0)
		local slot6
		slot0_1.data.equipments = {}

		for slot4, slot5 in ipairs(slot0.equip_list) do
			slot6 = Equipment.New(slot5)
			slot0_1.data.equipments[slot6.id] = slot6
		end

		for slot4, slot5 in ipairs(slot0.ship_id_list) do
			table.insert(slot0_1.shipIdListInTimeLimit, slot5)
		end

		for slot4, slot5 in ipairs(slot0.spweapon_list) do
			slot0_1:AddSpWeapon(SpWeapon.CreateByNet(slot5))
		end

		slot0_1:AddSpWeaponCapacity(slot0.spweapon_bag_size)
	end)
	slot0_1:on(14101, function (slot0)
		for slot4, slot5 in ipairs(slot0.equip_skin_list) do
			slot0_1.equipmentSkinIds[slot5.id] = {
				id = slot5.id,
				count = slot5.count
			}
		end
	end)
	slot0_1:on(14200, function (slot0)
		for slot4, slot5 in ipairs(slot0.spweapon_list) do
			slot0_1:AddSpWeapon(SpWeapon.CreateByNet(slot5))
		end
	end)

	slot0_1.weakTable = setmetatable({}, {
		__mode = "v"
	})
	slot0_1.equipmentDesignObtainWays = {}
	slot0_1.equipmentDesignObtainWayIndexed = false
end

slot0_0.getEquipmentSkins = function(slot0)
	return slot0.equipmentSkinIds or {}
end

slot0_0.getSkinsByType = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = pg.equip_skin_template

	for slot8, slot9 in pairs(slot0:getEquipmentSkins()) do
		assert(slot3[slot9.id], "miss config equip_skin_template >> " .. slot9.id)

		if table.contains(slot3[slot9.id].equip_type, slot1) then
			table.insert(slot2, slot9)
		end
	end

	return slot2
end

slot0_0.getSkinsByTypes = function(slot0, slot1)
	local slot2, slot3
	if not slot1 or #slot1 <= 0 then
		return {}
	end

	slot2 = {}
	slot3 = pg.equip_skin_template

	for slot8, slot9 in pairs(slot0:getEquipmentSkins()) do
		assert(slot3[slot9.id], "miss config equip_skin_template >> " .. slot9.id)

		slot10 = false

		for slot14 = 1, #slot1 do
			if table.contains(slot3[slot9.id].equip_type, slot1[slot14]) then
				slot10 = true
			end
		end

		if slot10 then
			table.insert(slot2, slot9)
		end
	end

	return slot2
end

slot0_0.getEquipmnentSkinById = function(slot0, slot1)
	return slot0.equipmentSkinIds[slot1]
end

slot0_0.addEquipmentSkin = function(slot0, slot1, slot2)
	if slot0.equipmentSkinIds[slot1] then
		slot0.equipmentSkinIds[slot1].count = slot0.equipmentSkinIds[slot1].count + slot2
	else
		slot0.equipmentSkinIds[slot1] = {
			id = slot1,
			count = slot2
		}
	end

	slot0:sendNotification(slot0_0.EQUIPMENT_SKIN_UPDATED, {
		id = slot1,
		count = slot0.equipmentSkinIds[slot1].count
	})
end

slot0_0.useageEquipmnentSkin = function(slot0, slot1)
	assert(slot0.equipmentSkinIds[slot1], "equipmentSkin is nil--" .. slot1)
	assert(slot0.equipmentSkinIds[slot1].count > 0, "equipmentSkin count should greater than zero")

	slot0.equipmentSkinIds[slot1].count = slot0.equipmentSkinIds[slot1].count - 1

	slot0:sendNotification(slot0_0.EQUIPMENT_SKIN_UPDATED, {
		id = slot1,
		count = slot0.equipmentSkinIds[slot1].count
	})
end

slot0_0.addEquipment = function(slot0, slot1)
	assert(isa(slot1, Equipment), "should be an instance of Equipment")

	slot1 = slot0.data.equipments[slot1.id] or slot1
	slot1.count = (slot0.data.equipments[slot1.id] and slot0.data.equipments[slot1.id].count or 0) + slot1.count

	slot0:updateEquipment(slot1)
end

slot0_0.addEquipmentById = function(slot0, slot1, slot2, slot3)
	assert(slot1 ~= 0, "equipmentProxy装备的id==0")
	assert(slot1 ~= 1, "equipmentProxy装备的id==1")
	assert(slot2 > 0, "count should greater than zero")
	slot0:addEquipment(Equipment.New({
		id = slot1,
		count = slot2,
		new = slot3 and 0 or 1
	}))
end

slot0_0.updateEquipment = function(slot0, slot1)
	assert(isa(slot1, Equipment), "should be an instance of Equipment")

	slot0.data.equipments[slot1.id] = slot1.count ~= 0 and slot1:clone() or nil

	slot1:display("updated")
	slot0:OnEquipsUpdate(slot1)
	slot0.facade:sendNotification(slot0_0.EQUIPMENT_UPDATED, slot1:clone())
end

slot0_0.removeEquipmentById = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.data.equipments[slot1]

	assert(slot3 ~= nil, "equipment should exist")
	assert(slot2 > 0, "count should greater than zero")
	assert(slot2 <= slot3.count, "number of equipment should enough")

	slot3.count = math.max(slot3.count - slot2, 0)

	slot0:updateEquipment(slot3)
end

slot0_0.getEquipments = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.data.equipments) do
		if slot7.count > 0 then
			table.insert(slot2, slot7:clone())

			if slot1 then
				slot7.new = 0
			end
		end
	end

	return slot2
end

slot0_0.getEquipmentsByFillter = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in pairs(slot0.data.equipments) do
		if slot8.count > 0 and table.contains(slot2, slot8:getConfig("type")) and not table.contains(slot8:getConfig("ship_type_forbidden"), slot1) then
			table.insert(slot3, slot8:clone())
		end
	end

	return slot3
end

slot0_0.GetEquipmentsRaw = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data.equipments) do
		if slot6.count > 0 then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.getEquipmentById = function(slot0, slot1)
	if slot0.data.equipments[slot1] ~= nil then
		return slot0.data.equipments[slot1]:clone()
	end

	return nil
end

slot0_0.getSameTypeEquipmentId = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = Equipment.New({
		id = slot1:getConfig("id")
	})
	slot3 = nil

	while slot2.config.next ~= 0 do
		slot4 = slot0:getEquipmentById(slot2.config.next)

		if slot4 and slot4.count > 0 then
			slot3 = slot4
		end

		slot2 = Equipment.New({
			id = slot2.config.next
		})
	end

	if not slot3 then
		slot2 = Equipment.New({
			id = slot1:getConfig("id")
		})

		while slot2.config.prev ~= 0 do
			slot4 = slot0:getEquipmentById(slot2.config.prev)

			if slot4 and slot4.count > 0 then
				slot3 = slot4

				break
			end

			slot2 = Equipment.New({
				id = slot2.config.prev
			})
		end
	end

	if slot3 then
		return slot3.id
	end
end

slot0_0.getEquipCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.data.equipments) do
		slot1 = slot1 + slot6.count
	end

	return slot1
end

slot0_0.getEquipmentSkinCount = function(slot0)
	local slot2
	slot2 = 0

	for slot6, slot7 in pairs(slot0:getEquipmentSkins()) do
		slot2 = slot2 + slot7.count
	end

	return slot2
end

slot0_0.getCapacity = function(slot0)
	return slot0:getEquipCount()
end

slot0_0.getTimeLimitShipList = function(slot0)
	local slot2, slot3
	slot1 = getProxy(BayProxy)
	slot2 = {}
	slot3 = nil

	for slot7, slot8 in ipairs(slot0.shipIdListInTimeLimit) do
		slot3 = slot1:getShipById(slot8)

		if slot3 then
			table.insert(slot2, {
				count = 1,
				type = 4,
				id = slot3.configId
			})
		end
	end

	return slot2
end

slot0_0.clearTimeLimitShipList = function(slot0)
	slot0.shipIdListInTimeLimit = {}
end

slot0_0.GetSpWeapons = function(slot0)
	return slot0.spWeapons
end

slot0_0.GetSpWeaponByUid = function(slot0, slot1)
	return slot0.spWeapons[slot1]
end

slot0_0.StaticGetSpWeapon = function(slot0, slot1)
	local slot2
	slot2, slot3 = nil

	if slot0 and slot0 > 0 then
		slot2 = getProxy(BayProxy):getShipById(slot0)
		slot3 = slot2 and slot2:GetSpWeapon()
	else
		slot3 = getProxy(EquipmentProxy):GetSpWeaponByUid(slot1)
	end

	return slot3, slot2
end

slot0_0.GetSameTypeSpWeapon = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = nil
	slot3 = slot1:GetConfigID()
	slot4 = nil

	while slot3 ~= 0 do
		slot4 = SpWeapon.New({
			id = slot3
		})

		if slot4:GetRarity() ~= slot1:GetRarity() then
			break
		end

		for slot8, slot9 in pairs(slot0:GetSpWeapons()) do
			if slot9:GetConfigID() == slot3 then
				slot2 = slot9

				break
			end
		end

		if slot2 then
			break
		else
			slot3 = slot4:GetNextUpgradeID()
		end
	end

	if not slot2 then
		slot5 = slot1:GetPrevUpgradeID()
		slot6 = nil

		while slot5 ~= 0 do
			slot6 = SpWeapon.New({
				id = slot5
			})

			if slot6:GetRarity() ~= slot1:GetRarity() then
				break
			end

			for slot10, slot11 in pairs(slot0:GetSpWeapons()) do
				if slot11:GetConfigID() == slot5 then
					slot2 = slot11

					break
				end
			end

			if slot2 then
				break
			else
				slot5 = slot6:GetPrevUpgradeID()
			end
		end
	end

	return slot2
end

slot0_0.GetSpWeaponCapacity = function(slot0)
	return slot0.spWeaponCapacity
end

slot0_0.AddSpWeaponCapacity = function(slot0, slot1)
	slot0.spWeaponCapacity = slot0.spWeaponCapacity + slot1
end

slot0_0.GetSpWeaponCount = function(slot0)
	return table.getCount(slot0:GetSpWeapons())
end

slot0_0.AddSpWeapon = function(slot0, slot1)
	slot1:SetShipId(nil)

	slot0.spWeapons[slot1:GetUID()] = slot1

	slot0.facade:sendNotification(slot0_0.SPWEAPONS_UPDATED)
end

slot0_0.RemoveSpWeapon = function(slot0, slot1)
	slot0.spWeapons[slot1:GetUID()] = nil

	slot0.facade:sendNotification(slot0_0.SPWEAPONS_UPDATED)
end

slot0_0.EquipTransformTargetDict = {}

for slot4, slot5 in ipairs(pg.equip_upgrade_data.all) do
	slot6 = pg.equip_upgrade_data[slot5]
	slot0_0.EquipTransformTargetDict[slot6.upgrade_from] = slot0_0.EquipTransformTargetDict[slot6.upgrade_from] or {}
	slot0_0.EquipTransformTargetDict[slot6.upgrade_from].targets = slot0_0.EquipTransformTargetDict[slot6.upgrade_from].targets or {}

	table.insert(slot0_0.EquipTransformTargetDict[slot6.upgrade_from].targets, slot5)

	slot0_0.EquipTransformTargetDict[slot6.target_id] = slot0_0.EquipTransformTargetDict[slot6.target_id] or {}
	slot0_0.EquipTransformTargetDict[slot6.target_id].sources = slot0_0.EquipTransformTargetDict[slot6.target_id].sources or {}

	table.insert(slot0_0.EquipTransformTargetDict[slot6.target_id].sources, slot5)
end

slot0_0.GetTransformTargets = function(slot0)
	return slot0_0.EquipTransformTargetDict[slot0] and slot0_0.EquipTransformTargetDict[slot0].targets or {}
end

slot0_0.GetTransformSources = function(slot0)
	return slot0_0.EquipTransformTargetDict[slot0] and slot0_0.EquipTransformTargetDict[slot0].sources or {}
end

slot0_0.EquipmentTransformTreeTemplate = {}

for slot4 = 1, 4 do
	slot0_0.EquipmentTransformTreeTemplate[slot4] = {}
end

for slot4, slot5 in ipairs(pg.equip_upgrade_template.all) do
	slot6 = pg.equip_upgrade_template[slot5]
	slot0_0.EquipmentTransformTreeTemplate[slot6.category1] = slot0_0.EquipmentTransformTreeTemplate[slot6.category1] or {}
	slot0_0.EquipmentTransformTreeTemplate[slot6.category1][slot6.category2] = slot6
end

slot0_0.SameEquip = function(slot0, slot1)
	assert(slot0 and slot1, "Compare NIL Equip")

	if not slot0 or not slot1 then
		return false
	end

	return slot0.id == slot1.id and slot0.shipId == slot1.shipId and slot0.shipPos == slot1.shipPos
end

slot0_0.GetWeakEquipsDict = function(slot0)
	if slot0.weakTable.equipsDict then
		return slot0.weakTable.equipsDict
	end

	slot1 = EquipmentsDict.New()
	slot0.weakTable.equipsDict = slot1

	collectgarbage("collect")

	return slot1
end

slot0_0.OnEquipsUpdate = function(slot0, slot1)
	if not slot0.weakTable.equipsDict then
		return
	end

	slot0.weakTable.equipsDict:UpdateEquipment(slot1)
end

slot0_0.OnShipEquipsAdd = function(slot0, slot1, slot2, slot3)
	if not slot0.weakTable.equipsDict then
		return
	end

	slot1 = CreateShell(slot1)
	slot1.shipId = slot2
	slot1.shipPos = slot3

	slot0.weakTable.equipsDict:AddEquipment(slot1)
end

slot0_0.OnShipEquipsRemove = function(slot0, slot1, slot2, slot3)
	if not slot0.weakTable.equipsDict then
		return
	end

	slot1 = CreateShell(slot1)
	slot1.shipId = slot2
	slot1.shipPos = slot3

	slot0.weakTable.equipsDict:RemoveEquipment(slot1)
end

slot0_0.BuildEquipmentDesignObtainWayIndex = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot11, slot12, slot13, slot18, slot19, slot20, slot1_1, slot2_1
	if slot0_1.equipmentDesignObtainWayIndexed then
		return
	end

	slot1_1 = function(slot0)
		return slot0 == DROP_TYPE_ITEM or slot0 == DROP_TYPE_VITEM
	end

	slot2_1 = {}

	slot3 = function(slot0)
		local slot1, slot2, slot3, slot4, slot9, slot10
		if slot2_1[slot0] then
			return slot2_1[slot0]
		end

		slot1 = {}
		slot2 = Item.getConfigData(slot0)

		if slot2 then
			if slot2.type == Item.DESIGN_TYPE then
				table.insert(slot1, slot0)
			end

			slot3 = ipairs
			slot4 = slot2.display_icon or {}

			for slot6, slot7 in slot3(slot4) do
				slot9 = slot7[2]

				if slot1_1(slot7[1]) then
					slot10 = Item.getConfigData(slot9)

					if slot10 and slot10.type == Item.DESIGN_TYPE then
						table.insert(slot1, slot9)
					end
				end
			end
		end

		slot2_1[slot0] = slot1

		return slot1
	end

	slot4 = function(slot0)
		slot0_1.equipmentDesignObtainWays[slot0] = slot0_1.equipmentDesignObtainWays[slot0] or {
			{},
			false,
			false
		}

		return slot0_1.equipmentDesignObtainWays[slot0]
	end

	slot5 = function(slot0)
		return slot0.act_id == 0 or slot0.act_id == 100001
	end

	for slot9, slot10 in ipairs(pg.chapter_template.all) do
		slot11 = pg.chapter_template[slot10]

		if slot5(slot11) then
			slot12 = slot11.awards or {}
			slot13 = {}

			for slot17, slot18 in ipairs(slot12) do
				slot20 = slot18[2]

				if slot1_1(slot18[1]) then
					for slot24, slot25 in ipairs(slot3(slot20)) do
						if not slot13[slot25] then
							table.insert(slot4(slot25)[1], slot10)

							slot13[slot25] = true
						end
					end
				end
			end
		end
	end

	for slot9, slot10 in ipairs(pg.technology_data_template.all) do
		slot11 = pg.technology_data_template[slot10].drop_client or {}

		for slot15, slot16 in ipairs(slot11) do
			slot18 = slot16[2]

			if slot1_1(slot16[1]) then
				for slot22, slot23 in ipairs(slot3(slot18)) do
					slot4(slot23)[2] = true
				end
			end
		end
	end

	slot6 = getProxy(ShopsProxy):getFragmentShop()

	if slot6 then
		for slot11, slot12 in ipairs(slot6:GetCommodities(designId)) do
			for slot16, slot17 in ipairs(slot12:GetDropList()) do
				slot19 = slot17.id

				if slot17.type == DROP_TYPE_ITEM then
					slot20 = Item.getConfigData(slot19)

					if slot20 and slot20.type == Item.DESIGN_TYPE then
						slot4(slot20.id)[3] = true
					end
				end
			end
		end
	end

	slot0_1.equipmentDesignObtainWayIndexed = true
end

slot0_0.ShouldShowEquipmentDesignObtainWay = function(slot0, slot1)
	local slot2
	slot0:BuildEquipmentDesignObtainWayIndex()

	slot2 = slot0.equipmentDesignObtainWays[slot1]

	if not slot2 then
		return false
	end

	return #slot2[1] > 0 or slot2[2] or slot2[3]
end

slot0_0.GetObtainWay4EquipmentDesign = function(slot0, slot1)
	slot0:BuildEquipmentDesignObtainWayIndex()

	slot0.equipmentDesignObtainWays[slot1] = slot0.equipmentDesignObtainWays[slot1] or {
		{},
		false,
		false
	}

	return slot0.equipmentDesignObtainWays[slot1]
end

return slot0_0
