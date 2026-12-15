local slot0_0
slot0_0 = class("NewEducateProxy", import(".NetProxy"))
slot0_0.RESOURCE_UPDATED = "NewEducateProxy.RESOURCE_UPDATED"
slot0_0.ATTR_UPDATED = "NewEducateProxy.ATTR_UPDATED"
slot0_0.PERSONALITY_UPDATED = "NewEducateProxy.PERSONALITY_UPDATED"
slot0_0.TALENT_UPDATED = "NewEducateProxy.TALENT_UPDATED"
slot0_0.STATUS_UPDATED = "NewEducateProxy.STATUS_UPDATED"
slot0_0.TAROT_UPDATED = "NewEducateProxy.TAROT_UPDATED"
slot0_0.POLAROID_UPDATED = "NewEducateProxy.POLAROID_UPDATED"
slot0_0.ENDING_UPDATED = "NewEducateProxy.ENDING_UPDATED"
slot0_0.NEXT_ROUND = "NewEducateProxy.NEXT_ROUND"

slot0_0.register = function(slot0)
	slot0.data = {}
end

slot0_0.ReqDataCheck = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in ipairs(pg.child2_data.all) do
		table.insert(slot2, function (slot0)
			if not slot0_1.data[slot7_1] then
				pg.m02:sendNotification(GAME.NEW_EDUCATE_REQUEST, {
					id = slot7_1,
					callback = slot0
				})
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot2, function ()
		existCall(slot1_1)
	end)
end

slot0_0.GetChar = function(slot0, slot1)
	return slot0.data[slot1]
end

slot0_0.UpdateChar = function(slot0, slot1, slot2)
	slot3 = NewEducateChar.New(slot1)
	slot0.data[slot3.id] = slot3

	slot0.data[slot3.id]:InitPermanent(slot2)
	slot0.data[slot3.id]:InitFSM(slot1.fsm)
end

slot0_0.ResetChar = function(slot0, slot1, slot2)
	slot3 = slot0.data[slot1]:GetPermanentData()

	slot3:AddGameCnt()

	slot0.data[slot1] = NewEducateChar.New(slot2)

	slot0.data[slot1]:SetPermanent(slot3)
	slot0.data[slot1]:InitFSM(slot2.fsm)
end

slot0_0.RefreshChar = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.data[slot1]:GetPermanentData()
	slot0.data[slot1] = NewEducateChar.New(slot2)

	slot0.data[slot1]:SetPermanent(slot3)
	slot0.data[slot1]:InitFSM(slot2.fsm)
	NewEducateHelper.ClearEventPerformance(slot0.data[slot1])
end

slot0_0.SetCurChar = function(slot0, slot1)
	slot0.curId = slot1
end

slot0_0.GetCurChar = function(slot0)
	return slot0.data[slot0.curId]
end

slot0_0.AddTempRound = function(slot0, slot1)
	slot0.data[slot0.curId]:GetRoundData():AddTempCnt(slot1)
end

slot0_0.AddBuff = function(slot0, slot1, slot2)
	local slot3
	assert(pg.child2_benefit_list[slot1], "child2_benefit_list不存在id" .. slot1)

	if not pg.child2_benefit_list[slot1] then
		return
	end

	slot0.data[slot0.curId]:AddBuff(slot1, slot2)

	slot3 = pg.child2_benefit_list[slot1].type

	if slot3 == NewEducateBuff.TYPE.TALENT then
		slot0:sendNotification(slot0_0.TALENT_UPDATED)
	elseif slot3 == NewEducateBuff.TYPE.STATUS then
		slot0:sendNotification(slot0_0.STATUS_UPDATED)
	else
		slot0:sendNotification(slot0_0.TAROT_UPDATED)
	end
end

slot0_0.UpdateResources = function(slot0, slot1)
	slot0.data[slot0.curId]:SetResources(slot1)
	slot0:sendNotification(slot0_0.RESOURCE_UPDATED)
end

slot0_0.UpdateRes = function(slot0, slot1, slot2)
	slot0.data[slot0.curId]:UpdateRes(slot1, slot2)
	slot0:sendNotification(slot0_0.RESOURCE_UPDATED)
end

slot0_0.UpdateAttrs = function(slot0, slot1)
	slot0.data[slot0.curId]:SetAttrs(slot1)
	slot0:sendNotification(slot0_0.ATTR_UPDATED)
end

slot0_0.UpdateAttr = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.data[slot0.curId]:GetPersonalityTag()

	slot0.data[slot0.curId]:UpdateAttr(slot1, slot2)
	slot0:sendNotification(slot0_0.ATTR_UPDATED)

	if slot1 == slot0.data[slot0.curId]:GetPersonalityId() then
		slot0:sendNotification(slot0_0.PERSONALITY_UPDATED, {
			number = slot2,
			oldTag = slot3
		})
	end
end

slot0_0.AddPolaroid = function(slot0, slot1, slot2)
	slot0.data[slot0.curId]:GetPermanentData():AddPolaroid(slot1)
	slot0:sendNotification(slot0_0.POLAROID_UPDATED)
	pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataPolariod(slot0.data[slot0.curId]:GetGameCnt(), slot0.data[slot0.curId]:GetRoundData().round, slot1))
end

slot0_0.AddActivatedEndings = function(slot0, slot1)
	slot0.data[slot0.curId]:GetPermanentData():AddActivatedEndings(slot1)
	slot0:sendNotification(slot0_0.ENDING_UPDATED)
end

slot0_0.AddFinishedEnding = function(slot0, slot1)
	slot0.data[slot0.curId]:GetPermanentData():AddFinishedEnding(slot1)
	slot0:sendNotification(slot0_0.ENDING_UPDATED)
end

slot0_0.UpdateUnlock = function(slot0, slot1)
	slot1 = slot1 or slot0.curId

	if not slot0.data[slot1] then
		return
	end

	slot0.data[slot1]:GetPermanentData():UpdateSecretaryIDs(true)
end

slot0_0.Costs = function(slot0_1, slot1)
	underscore.each(slot1, function (slot0)
		slot0_1:Cost(slot0)
	end)
end

slot0_0.Cost = function(slot0_1, slot1_1)
	switch(slot1_1.type, {
		[NewEducateConst.DROP_TYPE.ATTR] = function ()
			slot0_1:UpdateAttr(slot1_1.id, -slot1_1.number)
		end,
		[NewEducateConst.DROP_TYPE.RES] = function ()
			slot0_1:UpdateRes(slot1_1.id, -slot1_1.number)
		end
	}, function ()
		assert(false, "非法消耗类型:" .. slot1_1.type)
	end)
end

slot0_0.NextRound = function(slot0)
	slot0.data[slot0.curId]:OnNextRound()
	slot0:sendNotification(slot0_0.NEXT_ROUND)
end

slot0_0.GetStoryInfo = function(slot0)
	slot1 = slot0.data[slot0.curId]

	return slot1:GetPaintingName(), slot1:GetCallName(), slot1:GetBGName()
end

slot0_0.RecordEnterTime = function(slot0, slot1)
	slot0.enterTimeStamp = slot1 and 0 or pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.GetEnterTime = function(slot0)
	return slot0.enterTimeStamp or 0
end

slot0_0.remove = function(slot0)
end

return slot0_0
