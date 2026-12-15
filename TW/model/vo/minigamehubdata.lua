local slot0_0
slot0_0 = class("MiniGameHubData", import(".BaseVO"))

slot0_0.Ctor = function(slot0_1, slot1)
	slot0_0.super.Ctor(slot0_1, slot1)

	slot0_1.id = slot1.id
	slot0_1.configId = slot1.id
	slot0_1.count = slot1.available_cnt or slot0_1:getConfig("reborn_times")
	slot0_1.usedtime = slot1.used_cnt or 0
	slot0_1.ultimate = slot1.ultimate or 0
	slot0_1.highScores = {}

	underscore.each(slot1.maxscores or {}, function (slot0)
		slot0_1.highScores[slot0.key] = {
			slot0.value1,
			slot0.value2
		}
	end)
end

slot0_0.bindConfigTable = function(slot0)
	return pg.mini_game_hub
end

slot0_0.UpdateData = function(slot0_1, slot1)
	local slot2
	slot0_1.count = slot1.available_cnt or slot0_1.count
	slot0_1.usedtime = slot1.used_cnt or slot0_1.usedtime
	slot0_1.ultimate = slot1.ultimate or slot0_1.ultimate
	slot2 = slot1.maxscores

	underscore.each(slot1.maxscores or {}, function (slot0)
		slot0_1.highScores[slot0.key] = {
			slot0.value1,
			slot0.value2
		}
	end)
	print("Hub 更新", "ID:", tostring(slot0_1.id), "Count:", tostring(slot0_1.count), "UsedTime:", tostring(slot0_1.usedtime), "Ultimate:", tostring(slot0_1.ultimate))
end

slot0_0.CheckInTime = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("act_id")

	if slot1 ~= nil then
		slot2 = pg.activity_template[slot1]

		if slot2 then
			return pg.TimeMgr.GetInstance():inTime(slot2.time)
		end
	else
		return true
	end
end

return slot0_0
