local slot0_0, slot1_0
slot0_0 = class("PlayerResChangeCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0, slot1)
	local slot3, slot4, slot6
	slot2 = slot1:getBody()
	slot3 = slot2.oldPlayer
	slot4 = slot2.newPlayer
	slot5 = false
	slot6 = pg.player_resource.all

	for slot10 = #slot6, 1, -1 do
		slot11 = slot6[slot10]

		if slot3:getResource(slot11) ~= slot4:getResource(slot11) then
			slot5 = true

			break
		end
	end

	if slot5 then
		slot0:UpdateActivies(slot3, slot4)
	end
end

slot1_0 = function(slot0, slot1, slot2)
	if slot2 == PlayerConst.ResDiamond then
		return slot1:getChargeGem() - slot0:getChargeGem()
	elseif slot2 == PlayerConst.ResFreeDiamond then
		return slot1:getFreeGem() - slot0:getFreeGem()
	end

	return slot1:getResource(slot2) - slot0:getResource(slot2)
end

slot0_0.UpdateActivies = function(slot0, slot1, slot2)
	local slot3, slot7, slot9, slot10, slot11
	slot0.activityProxy = slot0.activityProxy or getProxy(ActivityProxy)
	slot3 = {}
	slot7 = ActivityConst.ACTIVITY_TYPE_PT_RANK

	for slot7, slot8 in ipairs(slot0.activityProxy:getActivitiesByType(slot7)) do
		slot9 = slot8:GetPTDrop()

		if slot9 == DROP_TYPE_RESOURCE then
			slot10 = slot9.id

			assert(slot10)

			slot3[slot10] = slot3[slot10] or slot2:getResource(slot10) - slot1:getResource(slot10)

			slot0_0.UpdateActivity(slot8, slot3[slot10])
		end
	end

	slot7 = ActivityConst.ACTIVITY_TYPE_BOSS_RANK

	for slot7, slot8 in ipairs(slot0.activityProxy:getActivitiesByType(slot7)) do
		slot9 = slot8:getConfig("config_id")

		assert(slot9)

		slot3[slot9] = slot3[slot9] or slot2:getResource(slot9) - slot1:getResource(slot9)

		slot0_0.UpdateActivity(slot8, slot3[slot9])
	end

	slot7 = ActivityConst.ACTIVITY_TYPE_RETURN_AWARD

	for slot7, slot8 in ipairs(slot0.activityProxy:getActivitiesByType(slot7)) do
		slot9 = pg.activity_template_headhunting[slot8.id]

		assert(slot9)

		slot10 = slot9.pt
		slot3[slot10] = slot3[slot10] or slot2:getResource(slot10) - slot1:getResource(slot10)

		slot0_0.UpdateActivity(slot8, slot3[slot10])
	end

	slot7 = ActivityConst.ACTIVITY_TYPE_PIZZA_PT

	for slot7, slot8 in ipairs(slot0.activityProxy:getActivitiesByType(slot7)) do
		slot9 = slot8:getDataConfig("pt")

		assert(slot9)

		slot3[slot9] = slot3[slot9] or slot2:getResource(slot9) - slot1:getResource(slot9)

		slot0_0.UpdateActivity(slot8, slot3[slot9])
	end

	slot7 = ActivityConst.ACTIVITY_TYPE_PT_BUFF

	for slot7, slot8 in ipairs(slot0.activityProxy:getActivitiesByType(slot7)) do
		slot9 = slot8:getDataConfig("pt")

		if slot9 > 0 then
			assert(slot9)

			slot10 = slot9 == PlayerConst.ResDiamond and {
				PlayerConst.ResFreeDiamond,
				PlayerConst.ResDiamond
			}
			slot10 = slot10 or {
				slot9
			}
			slot11 = 0

			for slot15, slot16 in ipairs(slot10) do
				slot3[slot16] = slot3[slot16] or slot1_0(slot1, slot2, slot16)
				slot11 = slot11 + slot3[slot16]
			end

			slot0_0.UpdateActivity(slot8, slot11)
		end
	end
end

slot0_0.UpdateActivity = function(slot0, slot1)
	local slot2, slot3, slot5
	slot2 = getProxy(ActivityProxy)
	slot3 = slot0:getConfig("type")
	slot0 = slot2:getActivityById(slot0.id)

	if slot3 == ActivityConst.ACTIVITY_TYPE_PT_RANK then
		if not slot0:isEnd() and slot1 > 0 then
			slot0.data1 = slot0.data1 + slot1

			slot2:updateActivity(slot0)
		end
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_BOSS_RANK then
		if slot1 ~= 0 then
			slot0.data1 = slot0.data1 + slot1

			slot2:updateActivity(slot0)
		end
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_RETURN_AWARD then
		assert(pg.activity_template_headhunting[slot0.id])

		if slot1 ~= 0 then
			slot0.data3 = slot0.data3 + slot1

			slot2:updateActivity(slot0)
		end
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_PIZZA_PT then
		slot4 = slot0:getDataConfig("pt")
		slot1 = (slot0:getDataConfig("type") ~= 1 or math.max(slot1, 0)) and (slot0:getDataConfig("type") ~= 2 or math.min(slot1, 0)) and 0

		if not slot0:isEnd() and slot1 ~= 0 then
			slot0.data1 = slot0.data1 + math.abs(slot1)

			slot2:updateActivity(slot0)
		end
	elseif slot3 == ActivityConst.ACTIVITY_TYPE_PT_BUFF and slot0:getDataConfig("pt") > 0 then
		slot5 = slot0:getDataConfig("type") == 2
		slot1 = (slot0:getDataConfig("type") ~= 1 or math.max(slot1, 0)) and (not slot5 or math.min(slot1, 0)) and 0

		if not slot0:isEnd() and (slot1 > 0 or slot5) then
			slot0.data1 = slot0.data1 + math.abs(slot1)

			slot2:updateActivity(slot0)
		end
	end
end

return slot0_0
