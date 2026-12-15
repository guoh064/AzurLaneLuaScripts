local slot0_0
slot0_0 = class("Dorm3dInsProxy", import(".NetProxy"))
slot0_0.UNLOCK_TYPE_CHAT = 1
slot0_0.UNLOCK_TYPE_PHONE = 2
slot0_0.UNLOCK_TYPE_INS = 3

slot0_0.register = function(slot0_1)
	slot0_1.instagrams = {}
	slot0_1.insRoomList = slot0_1:BuildRoomList()
	slot0_1.insPhoneData = slot0_1:BuildPhoneData()

	slot0_1:on(28000, function (slot0)
		if DORM_LOCK_INS then
			return
		end

		slot0_1:HandleInsData(slot0.ins)
	end)
	slot0_1:on(28025, function (slot0)
		if DORM_LOCK_INS then
			return
		end

		for slot4, slot5_2 in ipairs(slot0.list) do
			switch(slot5_2.type, {
				[slot0_0.UNLOCK_TYPE_CHAT] = function ()
					getProxy(Dorm3dChatProxy):HandleAct(slot5_2)
				end,
				[slot0_0.UNLOCK_TYPE_PHONE] = function ()
					slot0_1:UnlockPhone(slot5_2.ship_id, slot5_2.act_id, slot5_2.time)
				end,
				[slot0_0.UNLOCK_TYPE_INS] = function ()
					slot0_1:UnlockInstagram(slot5_2.ship_id, slot5_2.act_id, slot5_2.time)
				end
			})
		end
	end)
end

slot0_0.HandleInsData = function(slot0, slot1)
	if not slot1 then
		return
	end

	for slot5, slot6 in ipairs(slot1) do
		slot0.instagrams[slot6.ship_group] = slot0:BuildInstagrams(slot6.ship_group, slot6.friend_list)

		slot0:ExtendPhoneData(slot6.ship_group, slot6.phone_list)
		getProxy(Dorm3dChatProxy):CreateChat(slot6)
	end
end

slot0_0.BuildInstagrams = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = {}
	slot4 = {}
	slot5 = ipairs
	slot6 = slot2 or {}

	for slot8, slot9 in slot5(slot6) do
		slot4[slot9.id] = slot9
	end

	slot5 = pg.dorm3d_ins_template.get_id_list_by_ship_group[slot1] or {}

	for slot9, slot10 in ipairs(slot5) do
		if slot4[slot10] then
			table.insert(slot3, Instagram3Dorm.New(slot4[slot10], false))
		else
			table.insert(slot3, Instagram3Dorm.New({
				id = slot10
			}))
		end
	end

	return slot3
end

slot0_0.GetInstagramList = function(slot0, slot1)
	return slot0.instagrams[slot1]
end

slot0_0.UnlockInstagram = function(slot0, slot1, slot2_1, slot3)
	local slot5
	slot5 = _.detect(slot0:GetInstagramList(slot1), function (slot0)
		return slot0.id == slot2_1
	end)

	if slot5 then
		slot5:Unlock(slot3)
	end
end

slot0_0.AnyInstagramShouldTip = function(slot0, slot1)
	local slot4
	slot4 = slot1

	return _.any(slot0:GetInstagramList(slot4) or {}, function (slot0)
		return slot0:ShouldTip()
	end)
end

slot0_0.AllInstagramShouldTip = function(slot0_1)
	return _.any(_.keys(slot0_1.instagrams), function (slot0)
		return slot0_1:AnyInstagramShouldTip(slot0) and slot0_1:GetRoomByGroupId(slot0):IsDownloaded()
	end)
end

slot0_0.BuildPhoneData = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(pg.dorm3d_ins_telephone_group.get_id_list_by_ship_group) do
		local slot7_1
		slot7_1 = {}

		_.each(slot6, function (slot0)
			table.insert(slot7_1, Dorm3dInsPhone.New(slot0))
		end)

		slot1[slot5] = slot7_1
	end

	return slot1
end

slot0_0.GetPhoneListByGroup = function(slot0, slot1)
	return slot0.insPhoneData[slot1]
end

slot0_0.UnlockPhone = function(slot0, slot1, slot2_1, slot3)
	local slot5
	slot5 = _.detect(slot0:GetPhoneListByGroup(slot1), function (slot0)
		return slot0.id == slot2_1
	end)

	if slot5 then
		slot5:Unlock(slot3)
	end
end

slot0_0.ExtendPhoneData = function(slot0, slot1, slot2)
	local slot3, slot9
	slot3 = slot0:GetPhoneListByGroup(slot1)

	for slot7, slot8_1 in ipairs(slot2) do
		slot9 = _.detect(slot3, function (slot0)
			return slot0.id == slot8_1.id
		end)

		if slot9 then
			slot9:ExtendsData(slot8_1)
		end
	end
end

slot0_0.ShoudTipPhoneById = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetPhoneListByGroup(slot1)

	if not slot2 then
		return false
	end

	return _.any(slot2, function (slot0)
		return slot0:ShouldTip()
	end)
end

slot0_0.AnyPhoneShouldTip = function(slot0_1)
	return _.any(_.keys(slot0_1.insPhoneData), function (slot0)
		return slot0_1:ShoudTipPhoneById(slot0)
	end)
end

slot0_0.BuildRoomList = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each(pg.dorm3d_rooms.all, function (slot0)
		if pg.dorm3d_rooms[slot0].type == 1 and #pg.dorm3d_rooms[slot0].character_pay > 0 then
			table.insert(slot1_1, Dorm3dInsPublicRoom.New(slot0))
		elseif pg.dorm3d_rooms[slot0].type == 2 then
			table.insert(slot1_1, Dorm3dInsCharRoom.New(slot0))
		end
	end)

	return slot1_1
end

slot0_0.GetRoomList = function(slot0)
	return slot0.insRoomList
end

slot0_0.GetRoomById = function(slot0, slot1_1)
	return _.detect(slot0.insRoomList, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.GetRoomByGroupId = function(slot0, slot1_1)
	return _.detect(slot0.insRoomList, function (slot0)
		return slot0:GetType() == 2 and slot0.groupId == slot1_1
	end)
end

return slot0_0
