slot0 = class("MetaCharacterTacticsRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4
	print("63313 request tactics info")

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(63313, {
		ship_id = slot1:getBody().id
	}, 63314, function (slot0)
		local slot1, slot2, slot3, slot4, slot7
		print("63314 requset success")

		slot1 = {}
		slot2 = ipairs
		slot3 = slot0.tasks or {}

		for slot5, slot6 in slot2(slot3) do
			slot7 = slot6.skill_id

			if not slot1[slot7] then
				slot1[slot7] = {}
			end

			table.insert(slot1[slot7], {
				taskID = slot6.task_id,
				finishCount = slot6.finish_cnt
			})
		end

		slot2 = {}
		slot3 = ipairs
		slot4 = slot0.skill_exp or {}

		for slot6, slot7 in slot3(slot4) do
			slot2[slot7.skill_id] = slot7.exp

			print("skill", slot7.skill_id, slot7.exp)
		end

		getProxy(MetaCharacterProxy):setMetaTacticsInfo(slot0)
		slot0_1:sendNotification(GAME.TACTICS_META_INFO_REQUEST_DONE, {
			shipID = slot0.ship_id,
			doubleExp = slot0.double_exp,
			normalExp = slot0.exp,
			curSkillID = slot0.skill_id or 0,
			switchCount = slot0.switch_cnt,
			taskInfoTable = slot1,
			skillExpTable = slot2
		})
	end)
end

return slot0
