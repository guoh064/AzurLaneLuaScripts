slot0 = class("CalcCatteryExpCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4
	slot4 = getProxy(CommanderProxy):GetCommanderHome()
	slot5 = slot1:getBody().isPeriod

	if not slot4 then
		return
	end

	slot0.commanderExps = {}
	slot7 = slot4:getConfig("exp_number")

	for slot11, slot12 in pairs(slot4:GetCatteries()) do
		if slot12:ExistCommander() then
			slot0:CalcExp(slot12, slot7, slot5)
		end
	end

	slot0:sendNotification(GAME.CALC_CATTERY_EXP_DONE, {
		commanderExps = slot0.commanderExps
	})
end

slot0.CalcExp = function(slot0, slot1, slot2, slot3)
	local slot5, slot6, slot8
	slot4 = slot2 / 3600
	slot5 = pg.TimeMgr.GetInstance():GetServerTime()
	slot6 = nil
	slot6 = not slot3 and slot5 - slot1:GetCalcExpTime() or 3600

	if slot6 > 0 then
		slot8 = slot0:AddCommanderExp(slot1:GetCommanderId(), math.floor(slot4 * slot6))

		table.insert(slot0.commanderExps, {
			id = slot1.id,
			value = slot8
		})
		slot1:UpdateCalcExpTime(slot5)

		if not getProxy(CommanderProxy):InCommanderScene() then
			slot1:UpdateCacheExp(slot8)
		end
	end
end

slot0.AddCommanderExp = function(slot0, slot1, slot2)
	local slot4, slot5, slot6
	slot3 = slot2
	slot4 = getProxy(CommanderProxy)
	slot5 = slot4:getCommanderById(slot1)
	slot6 = slot5:isMaxLevel()

	if slot6 then
		slot3 = 0
	end

	slot5:addExp(slot2)
	slot4:updateCommander(slot5)

	if not slot6 and slot5:isMaxLevel() then
		slot3 = math.max(slot2 - slot5.exp, 0)
	end

	return slot3
end

return slot0
