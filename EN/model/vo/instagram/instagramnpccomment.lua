local slot0_0, slot1_0
slot0_0 = class("InstagramNpcComment", import(".InstagramComment"))
slot1_0 = pg.activity_ins_ship_group_template

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot9, slot10
	slot9 = slot3
	slot10 = slot4

	slot0_0.super.Ctor(slot0, slot1, slot2, slot9, slot10)

	slot0.configId = slot0.id
	slot5 = slot0.level + 1

	for slot9, slot10 in ipairs(slot1.npc_reply) do
		assert(slot0.allReply[slot10], slot10)
		table.insert(slot0.replyList, InstagramNpcComment.New(slot0.allReply[slot10], slot2, slot5, slot0))
	end

	slot0.config = slot1_0[slot0:getConfig("ship_group")]
end

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_ins_npc_template
end

slot0_0.GetName = function(slot0)
	local slot1, slot2
	slot1 = slot0.config.name

	if type(slot1) == "table" then
		slot2 = getProxy(PlayerProxy):getData()

		return slot2 and slot2.name or ""
	end

	return slot1
end

slot0_0.GetPainting = function(slot0)
	return slot0.config.sculpture
end

slot0_0.GetType = function(slot0)
	return Instagram.TYPE_NPC_COMMENT
end

return slot0_0
