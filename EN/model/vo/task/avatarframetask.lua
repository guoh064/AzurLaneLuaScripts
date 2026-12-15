local slot2, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("AvatarFrameTask", import(".Task"))
slot0_0.type_task_level = "task_level"
slot0_0.type_task_ship = "task_ship"
slot0_0.fillter_task_type = {
	slot0_0.type_task_level,
	slot0_0.type_task_ship
}
slot1_0 = slot0_0.fillter_task_type
slot2 = "avatar_task_level"
slot3_0 = {
	"avatar_upgrad_1",
	"avatar_upgrad_2",
	"avatar_upgrad_3"
}
slot4_0 = "avatar_task_ship_1"
slot5_0 = "avatar_task_ship_2"

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._actId = slot1
	slot0.configId = slot2
	slot0.id = slot3.id
	slot0.progress = slot3.progress or 0
	slot0.acceptTime = slot3.accept_time or 0
	slot0.submitTime = slot3.submit_time or 0
end

slot0_0.IsActEnd = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityById(pg.activity_event_avatarframe[slot0.configId].link_event)

	return not slot2 or slot2:isEnd()
end

slot0_0.updateProgress = function(slot0, slot1)
	slot0.progress = slot1 or 0
end

slot0_0.isFinish = function(slot0)
	return slot0:getConfig("target_num") <= slot0:getProgress()
end

slot0_0.getProgress = function(slot0)
	return slot0.progress or 0
end

slot0_0.isReceive = function(slot0)
	return false
end

slot0_0.getTaskStatus = function(slot0)
	if slot0:getConfig("target_num") <= slot0.progress then
		return 1
	end

	return 0
end

slot0_0.onAdded = function(slot0)
end

slot0_0.setTaskFinish = function(slot0)
	slot0.submitTime = 1

	slot0:updateProgress(slot0:getConfig("target_num"))
end

slot0_0.updateProgress = function(slot0, slot1)
	slot0.progress = slot1
end

slot0_0.isSelectable = function(slot0)
	return false
end

slot0_0.judgeOverflow = function(slot0, slot1, slot2, slot3)
	return false, false
end

slot0_0.IsUrTask = function(slot0)
	return false
end

slot0_0.GetRealType = function(slot0)
	return 6
end

slot0_0.IsOverflowShipExpItem = function(slot0)
	return false
end

slot0_0.ShowOnTaskScene = function(slot0)
	return true
end

slot0_0.getConfig = function(slot0, slot1)
	local slot2, slot3
	if not slot0.configData then
		slot2 = pg.activity_event_avatarframe[slot0.configId]

		if not slot2 then
			print("avatart id = " .. slot0.configId .. " is not found")

			return
		end

		slot3 = slot0:getTypeData(slot2, slot0.id)

		if not slot3 then
			return
		end

		slot4 = Clone(slot2.award_display)
		slot4[1][3] = slot3.award_num
		slot0.configData = {
			sub_type = 0,
			level = 1,
			item_id = slot2.pt_id,
			desc = slot3.desc,
			target_num = slot3.target_num,
			award_num = slot3.award_num,
			scene = slot3.scene,
			award_display = slot4
		}
	end

	return slot0.configData[slot1]
end

slot0_0.getTypeData = function(slot0, slot1, slot2)
	local slot7
	for slot6 = 1, #slot1_0 do
		slot7 = slot1_0[slot6]

		for slot12, slot13 in ipairs(slot1[slot7]) do
			if slot13[1] == slot2 then
				slot0.avatarType = slot7

				return slot0:createData(slot7, slot13)
			end
		end
	end
end

slot0_0.isAvatarTask = function(slot0)
	return true
end

slot0_0.getActId = function(slot0)
	return slot0._actId
end

slot0_0.createData = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot14
	slot3 = nil

	if slot1 == slot0_0.type_task_level then
		slot4, slot5, slot6, slot7, slot8, slot9 = unpack(slot2)
		slot10 = ""

		if slot6 > 0 and slot6 <= #slot3_0 then
			slot10 = pg.gametip[slot3_0[slot6]].tip
		end

		slot12 = pg.ship_data_statistics[slot5 * 10 + 1].name
		slot13, slot14 = nil

		for slot18, slot19 in ipairs(slot7) do
			assert(pg.chapter_template[slot19] ~= nil, "找不到chapterid = " .. slot19)

			slot14 = slot14 or {
				"ACTIVITY_MAP",
				{
					pg.chapter_template[slot19].act_id
				}
			}
			slot13 = (slot13 or pg.chapter_template[slot19].chapter_name) and slot13 .. "," .. pg.chapter_template[slot19].chapter_name
		end

		slot3 = {
			target_num = slot8,
			award_num = slot9,
			scene = slot14,
			desc = i18n("avatar_task_level", slot10, slot12, slot13, slot8)
		}
	elseif slot1 == slot0_0.type_task_ship then
		slot4, slot5, slot6, slot7 = unpack(slot2)
		slot8 = ShipGroup.getDefaultShipNameByGroupID(slot5)

		if slot6 == 1 then
			slot3 = {
				award_num = slot7,
				desc = i18n(slot4_0, slot8)
			}
		elseif slot6 == 2 then
			slot3 = {
				award_num = slot7,
				desc = i18n(slot5_0, slot8),
				scene = {
					"DOCKYARD",
					{
						mode = "overview"
					}
				}
			}
		end
	end

	return setmetatable(slot3, {
		__index = {
			award_num = 1,
			target_num = 1,
			desc = ""
		}
	})
end

return slot0_0
