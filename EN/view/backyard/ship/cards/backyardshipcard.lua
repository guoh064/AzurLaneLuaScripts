slot0 = class("BackYardShipCard", import(".BackYardBaseCard"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot0_1.info = BackYardFormationCard.New(slot0_1._go)

	onButton(slot0_1, slot0_1._content, function ()
		slot0_1:emit(NewBackYardShipInfoMediator.OPEN_CHUANWU, slot0_1.type, slot0_1.ship)
	end, SFX_PANEL)

	slot0_1.press = GetOrAddComponent(slot0_1._content, typeof(UILongPressTrigger))
	slot1 = slot0_1.press.onLongPressed

	slot1:RemoveAllListeners()

	slot1 = slot0_1.press.onLongPressed

	slot1:AddListener(function ()
		if not slot0_1.ship then
			return
		end

		slot0_1:emit(NewBackYardShipInfoMediator.LOOG_PRESS_SHIP, slot0_1.type, slot0_1.ship)
	end)
end

slot0.OnFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot5_1
	slot1 = slot0.ship
	slot2 = slot0.info

	if not slot0.targteShipId or slot0.targteShipId ~= slot1.id then
		slot2:update(slot1)

		slot0.targteShipId = slot1.id
	end

	slot3 = slot1:getLevelExpConfig()
	slot4 = slot0:CalcShipAddExpSpeed()
	slot5_1 = {}
	slot6 = getProxy(ActivityProxy)

	table.Foreach(slot6:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING), function (slot0, slot1)
		if slot1 and not slot1:isEnd() then
			local slot2_2
			slot2_2 = slot1:getConfig("config_data")[1][4]

			_.each(slot1:getData1List(), function (slot0)
				slot5_1[slot0] = (slot5_1[slot0] or 0) + slot2_2
			end)
		end
	end)

	slot7 = getProxy(ActivityProxy)

	table.Foreach(slot7:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2), function (slot0, slot1)
		if slot1 and not slot1:isEnd() then
			local slot2_2
			slot2_2 = slot1:getConfig("config_data")[1]

			_.each(slot1:getData1List(), function (slot0)
				slot5_1[slot0] = (slot5_1[slot0] or 0) + slot2_2
			end)
		end
	end)

	slot8 = 0
	slot9 = 0

	for slot13, slot14 in ipairs(BuffHelper.GetBackYardEnergyBuffs()) do
		slot9 = slot9 + tonumber(slot14:getConfig("benefit_effect"))
	end

	if slot0.type == DormShip.FLOOR_1 then
		slot2:updateProps({
			{
				i18n("word_lv"),
				slot1.level
			},
			{
				i18n("word_next_level"),
				math.max(slot3.exp - slot1.exp, 0)
			},
			{
				i18n("word_exp_chinese") .. i18n("word_get"),
				slot4
			},
			{
				i18n("word_nowenergy"),
				slot1.energy
			},
			{
				i18n("word_energy_recov_speed"),
				10 * (slot1:getRecoverEnergyPoint() + Ship.BACKYARD_1F_ENERGY_ADDITION + (slot5_1[slot1.id] or 0)) .. (slot9 > 0 and setColorStr("+" .. 10 * slot9, COLOR_GREEN) or "") .. "/h"
			}
		})
	elseif slot0.type == DormShip.FLOOR_2 then
		slot2:updateProps1({
			{
				i18n("word_lv"),
				slot1.level
			},
			{
				i18n("word_nowenergy"),
				slot1.energy
			},
			{
				i18n("word_energy_recov_speed"),
				10 * (slot1:getRecoverEnergyPoint() + Ship.BACKYARD_2F_ENERGY_ADDITION + (slot5_1[slot1.id] or 0)) .. (slot9 > 0 and setColorStr("+" .. 10 * slot9, COLOR_GREEN) or "") .. "/h"
			}
		})
	end

	setActive(slot2.propsTr, slot0.type == DormShip.FLOOR_1)
	setActive(slot2.propsTr1, slot0.type == DormShip.FLOOR_2)
end

slot0.CalcShipAddExpSpeed = function(slot0)
	slot1 = 0
	slot2 = getProxy(DormProxy):getRawData()

	return math.floor(slot0:GetBaseExp(slot2) * 3600 / pg.dorm_data_template[slot2.id].time)
end

slot0.GetBaseExp = function(slot0, slot1)
	local slot3, slot6
	slot2 = getProxy(PlayerProxy):getRawData()
	slot3 = slot1:GetFloorShipCnt(DormShip.FLOOR_1)

	if slot3 <= 0 then
		return 0
	end

	slot4 = pg.dorm_data_template[slot1.id]
	slot6 = 1

	for slot10, slot11 in pairs(BuffHelper.GetBackYardExpBuffs()) do
		if slot11:isActivate() then
			slot6 = tonumber(slot11:getConfig("benefit_effect")) / 100 + slot6
		end
	end

	slot10 = slot1:getComfortable()

	return pg.gameset["dorm_exp_ratio_by_" .. slot3].key_value / 100 * (pg.gameset.dorm_exp_base.key_value + slot4.exp * slot10 / (slot10 + pg.gameset.dorm_exp_ratio_comfort_degree.key_value)) * slot6 * (1 + 0.05 * slot2.level)
end

slot0.OnDispose = function(slot0)
	slot0.press.onLongPressed:RemoveAllListeners()
	slot0.press.onLongPressed:AddListener(nil)

	if slot0.info then
		slot0.info:clear()
	end
end

return slot0
