local slot0_0
slot0_0 = class("NewEducateDropHelper")

slot0_0.HandleDrops = function(slot0)
	local slot1, slot3, slot2_1
	slot1 = {}
	slot2_1 = ipairs
	slot3 = slot0.base_drop or {}

	for slot5, slot6 in slot2_1(slot3) do
		table.insert(slot1, {
			type = slot6.type,
			id = slot6.id,
			number = slot6.number
		})
	end

	slot2_1 = ipairs
	slot3 = slot0.benefit_drop or {}

	for slot5, slot6 in slot2_1(slot3) do
		local slot7_1
		slot7_1 = {
			isBenefit = true,
			type = slot6.type,
			id = slot6.id,
			number = slot6.number
		}

		table.insert(slot1, slot7_1)
	end

	slot2_1 = {}

	for slot6, slot7_1 in ipairs(slot1) do
		switch(slot7_1.type, {
			[NewEducateConst.DROP_TYPE.ATTR] = function ()
				local slot0
				slot0 = slot0_0.AddAttrDrop(slot7_1)

				if slot0 then
					table.insert(slot2_1, slot0)
				end
			end,
			[NewEducateConst.DROP_TYPE.RES] = function ()
				local slot0
				slot0 = slot0_0.AddResDrop(slot7_1)

				if slot0 then
					table.insert(slot2_1, slot0)
				end
			end,
			[NewEducateConst.DROP_TYPE.POLAROID] = function ()
				local slot0
				slot0 = slot0_0.AddPolaroidDrop(slot7_1)

				if slot0 then
					table.insert(slot2_1, slot0)
				end
			end,
			[NewEducateConst.DROP_TYPE.BUFF] = function ()
				local slot0
				slot0 = slot0_0.AddBuffDrop(slot7_1)

				if slot0 then
					table.insert(slot2_1, slot0)
				end
			end,
			[NewEducateConst.DROP_TYPE.TAROT] = function ()
				local slot0
				slot0 = slot0_0.AddTarotDrop(slot7_1)

				if slot0 then
					table.insert(slot2_1, slot0)
				end
			end,
			[NewEducateConst.DROP_TYPE.CHOOSE] = function ()
				slot0_0.AddChooseState(slot7_1)
			end,
			[NewEducateConst.DROP_TYPE.UP_ENTRY] = function ()
				slot0_0.AddUpEntryState(slot7_1)
			end,
			[NewEducateConst.DROP_TYPE.TEMP_ROUND] = function ()
				slot0_0.AddTempRound(slot7_1)
			end
		})
	end

	slot0_0.UpdateBenefitDisplay(slot0.display)

	return slot2_1
end

slot0_0.AddAttrDrop = function(slot0)
	local slot1
	getProxy(NewEducateProxy):UpdateAttr(slot0.id, slot0.number)

	slot1 = pg.child2_attr[slot0.id].type

	return slot1 == NewEducateChar.ATTR_TYPE.ATTR and slot0 or nil
end

slot0_0.AddResDrop = function(slot0)
	local slot3
	slot1 = getProxy(NewEducateProxy)
	slot3 = math.max(0, slot1:GetCurChar():GetRes(slot0.id) + slot0.number - pg.child2_resource[slot0.id].max_value)

	slot1:UpdateRes(slot0.id, slot0.number)

	slot4 = {}

	return (not slot3 or setmetatable({
		overflow = slot3
	}, {
		__index = slot0
	})) and slot0
end

slot0_0.AddPolaroidDrop = function(slot0)
	getProxy(NewEducateProxy):AddPolaroid(slot0.id, slot0.number)

	return slot0
end

slot0_0.AddBuffDrop = function(slot0)
	local slot1, slot2
	if slot0_0.CheckReplaceTarot(slot0) then
		slot0_0.AddReplaceTarotState(slot0)

		return nil
	else
		getProxy(NewEducateProxy):AddBuff(slot0.id, slot0.number)

		slot1 = pg.child2_benefit_list[slot0.id]

		if slot0.number > 0 and slot1.is_show == 1 then
			slot2 = slot1.type

			if slot2 == NewEducateBuff.TYPE.TALENT or not slot0 then
				slot2 = nil
			end
		end

		return slot2
	end
end

slot0_0.AddTarotDrop = function(slot0)
	local slot1
	getProxy(NewEducateProxy):AddBuff(slot0.id, slot0.number)

	if slot0.number > 0 then
		slot1 = pg.child2_benefit_list[slot0.id].is_show

		if slot1 ~= 1 or not slot0 then
			slot1 = nil
		end
	end

	return slot1
end

slot0_0.AddTempRound = function(slot0)
	getProxy(NewEducateProxy):AddTempRound(slot0.number)
end

slot0_0.CheckReplaceTarot = function(slot0)
	if slot0.number <= 0 then
		return false
	end

	return pg.child2_benefit_list[slot0.id].type == NewEducateBuff.TYPE.TAROT and getProxy(NewEducateProxy):GetCurChar():GetTarotId()
end

slot0_0.AddReplaceTarotState = function(slot0)
	if slot0.number <= 0 then
		return
	end

	slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

	for slot5 = 1, slot0.number do
		slot1:AddReplaceTarotState(slot0.id)
	end

	pg.m02:sendNotification(GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM)
end

slot0_0.AddChooseState = function(slot0)
	if slot0.number <= 0 then
		return
	end

	slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

	for slot5 = 1, slot0.number do
		slot1:AddChooseState(slot0.id)
	end

	pg.m02:sendNotification(GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM)
end

slot0_0.AddUpEntryState = function(slot0)
	if slot0.number <= 0 then
		return
	end

	slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

	for slot5 = 1, slot0.number do
		slot1:AddChooseUpEntryState()
	end

	pg.m02:sendNotification(GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM)
end

slot0_0.UpdateBenefitDisplay = function(slot0)
	slot1 = getProxy(NewEducateProxy):GetCurChar():GetBenefitData()

	slot1:UpdateDisplayPct(slot0.benefit_display)
	slot1:UpdateDisplayNum(slot0.dollar_num_display)
	slot1:UpdateDisplayCounter(slot0.counter)
end

return slot0_0
