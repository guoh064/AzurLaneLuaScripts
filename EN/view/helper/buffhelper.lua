local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("BuffHelper")
slot1_0 = {}
slot2_0 = {}
slot3_0 = {}
slot4_0 = {}

slot0_0.GenBuffsForActivity = function(slot0_1)
	local slot3, slot1_1
	if slot0_1 and not slot0_1:isEnd() and slot2_0[slot0_1.id] == slot0_1 then
		return underscore.map(slot3_0[slot0_1.id], function (slot0)
			return slot1_0[slot0]
		end)
	end

	if slot3_0[slot0_1.id] then
		underscore.each(slot3_0[slot0_1.id], function (slot0)
			if slot1_0[slot0] then
				slot4_0[slot1_0[slot0]:getConfig("benefit_type")][slot0] = nil
			end

			slot1_0[slot0] = nil
		end)
	end

	slot2_0[slot0_1.id] = nil
	slot3_0[slot0_1.id] = nil

	if not slot0_1 or slot0_1:isEnd() then
		return {}
	end

	slot1_1 = slot0_1:GetBuffList()
	slot1_1 = slot1_1 or {}
	slot3 = slot0_1:getConfig("type")

	switch(slot3, {
		[ActivityConst.ACTIVITY_TYPE_BUFF] = function ()
			local slot0, slot1
			slot0 = slot0_1:getConfig("config_id")
			slot1 = {}

			if slot0 == 0 then
				slot1 = slot0_1:getConfig("config_data")
			else
				table.insert(slot1, slot0)
			end

			for slot5, slot6 in ipairs(slot1) do
				table.insert(slot1_1, ActivityBuff.New(slot0_1.id, slot6))
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = function ()
			local slot6
			for slot4, slot5 in pairs(slot0_1:GetBuildingIds()) do
				slot6 = pg.activity_event_building[slot5]

				if slot6 then
					_.each(slot6.buff, function (slot0)
						table.insert(slot1_1, ActivityBuff.New(slot0_1.id, slot0))
					end)
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = function ()
			local slot1, slot2, slot6
			for slot4, slot5 in pairs(slot0_1:GetBuildingIds()) do
				slot6 = pg.activity_event_building[slot5]

				if slot6 then
					_.each(slot6.buff, function (slot0)
						table.insert(slot1_1, ActivityBuff.New(slot0_1.id, slot0))
					end)
				end
			end

			slot1 = slot0_1:GetSceneBuildingId()

			if slot1 > 0 then
				slot2 = pg.activity_event_building[slot1]

				if slot2 then
					_.each(slot2.buff, function (slot0)
						table.insert(slot1_1, ActivityBuff.New(slot0_1.id, slot0))
					end)
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = function ()
			for slot4, slot5 in pairs(slot0_1.data3_list) do
				table.insert(slot1_1, ActivityBuff.New(slot0_1.id, slot5))
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = ActivityConst.ACTIVITY_TYPE_PT_BUFF,
		[ActivityConst.ACTIVITY_TYPE_ATELIER_LINK] = function ()
			local slot6, slot7
			for slot4, slot5 in ipairs(slot0_1:GetSlots()) do
				slot6 = slot5[1]
				slot7 = slot5[2]

				if slot6 > 0 and slot7 > 0 then
					table.insert(slot1_1, ActivityBuff.New(slot0_1.id, AtelierMaterial.New({
						configId = slot6
					}):GetBuffs()[slot7]))
				end
			end
		end
	})

	slot2_0[slot0_1.id] = slot0_1
	slot3_0[slot0_1.id] = underscore.map(slot1_1, function (slot0)
		local slot1
		slot1_0[slot0.id] = slot0
		slot1 = slot0:getConfig("benefit_type")
		slot4_0[slot1] = slot4_0[slot1] or {}
		slot4_0[slot1][slot0.id] = true

		return slot0.id
	end)

	return slot1_1
end

slot0_0.ClearAllCache = function()
	slot1_0 = {}
	slot2_0 = {}
	slot3_0 = {}
	slot4_0 = {}
end

slot0_0.GetBenefitTypeBuffs = function(slot0)
	local slot1, slot2, slot3, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(getProxy(PlayerProxy):getRawData():GetBuffs()) do
		slot7 = CommonBuff.New(slot6)

		if slot7:getConfig("benefit_type") == slot0 then
			table.insert(slot1, slot7)
		end
	end

	slot2 = pairs
	slot3 = slot4_0[slot0] or {}

	for slot5, slot6 in slot2(slot3) do
		if slot6 and tobool(slot1_0[slot5]) then
			table.insert(slot1, slot1_0[slot5])
		end
	end

	return underscore.filter(slot1, function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetAllBuff = function()
	local slot0
	slot0 = underscore.map(getProxy(PlayerProxy):getRawData():GetBuffs(), function (slot0)
		return CommonBuff.New(slot0)
	end)

	for slot5, slot6 in pairs(getProxy(ActivityProxy):getRawData()) do
		table.insertto(slot0, slot0_0.GenBuffsForActivity(slot6))
	end

	return underscore.filter(slot0, function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetBackYardExpBuffs = function()
	return underscore.filter(slot0_0.GetBenefitTypeBuffs(BuffUsageConst.DORM_EXP), function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetBackYardEnergyBuffs = function()
	return underscore.filter(slot0_0.GetBenefitTypeBuffs(BuffUsageConst.DORM_ENERGY), function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetShipModExpBuff = function()
	return underscore.filter(slot0_0.GetBenefitTypeBuffs(BuffUsageConst.SHIP_MOD_EXP), function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetBackYardPlayerBuffs = function()
	local slot0, slot6
	slot0 = {}

	for slot4, slot5 in ipairs(getProxy(PlayerProxy):getRawData():GetBuffs()) do
		slot6 = CommonBuff.New(slot5)

		if slot6:getConfig("benefit_type") == BuffUsageConst.DORM_EXP then
			table.insert(slot0, slot6)
		end
	end

	return underscore.filter(slot0, function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetBattleBuffs = function(slot0)
	return underscore.filter(slot0_0.GetBenefitTypeBuffs(BuffUsageConst.BATTLE), function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetBuffsByActivityType = function(slot0)
	local slot2, slot1_1
	slot1_1 = {}
	slot2 = getProxy(ActivityProxy)

	_.each(slot2:getActivitiesByType(slot0), function (slot0)
		table.insertto(slot1_1, slot0_0.GenBuffsForActivity(slot0))
	end)

	return underscore.filter(slot1_1, function (slot0)
		return slot0:isActivate()
	end)
end

slot0_0.GetBuffsForMainUI = function()
	local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot12, slot15, slot16
	slot0 = getProxy(ActivityProxy)
	slot1 = slot0_0.GetBuffsByActivityType(ActivityConst.ACTIVITY_TYPE_BUFF)

	for slot5 = #slot1, 1, -1 do
		if not slot1[slot5]:checkShow() then
			table.remove(slot1, slot5)
		end
	end

	slot2 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	if slot2 and not slot2:isEnd() then
		slot3 = slot2:getConfig("config_client").bufflist

		for slot8, slot9 in pairs(getProxy(PlayerProxy):getRawData().buff_list) do
			if pg.TimeMgr.GetInstance():GetServerTime() < slot9.timestamp and table.contains(slot3, slot9.id) then
				slot12 = ActivityBuff.New(slot2.id, slot9.id, slot9.timestamp)

				if slot12:checkShow() then
					table.insert(slot1, slot12)
				end
			end
		end
	end

	slot3 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_3)

	if slot3 then
		slot5 = slot3:getConfig("config_data")[2]
		slot6 = nil

		for slot10, slot11 in ipairs(getProxy(PlayerProxy):getRawData().buff_list) do
			if table.indexof(slot5, slot11.id, 1) then
				if pg.TimeMgr.GetInstance():GetServerTime() < slot11.timestamp then
					slot15 = ActivityBuff.New(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME).id, slot11.id, slot11.timestamp)

					if slot15:checkShow() then
						table.insert(slot1, slot15)
					end
				end

				break
			end
		end
	end

	slot4 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_5)

	if slot4 then
		slot6 = slot4:getConfig("config_data")[2]
		slot7 = nil

		for slot11, slot12 in ipairs(getProxy(PlayerProxy):getRawData().buff_list) do
			if table.indexof(slot6, slot12.id, 1) then
				if pg.TimeMgr.GetInstance():GetServerTime() < slot12.timestamp then
					slot16 = ActivityBuff.New(slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME).id, slot12.id, slot12.timestamp)

					if slot16:checkShow() then
						table.insert(slot1, slot16)
					end
				end

				break
			end
		end
	end

	return slot1
end

return slot0_0
