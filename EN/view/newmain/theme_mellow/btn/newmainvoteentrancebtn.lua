slot0 = class("NewMainVoteEntranceBtn")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._tf = slot1
	slot0.event = slot2
end

slot0.Init = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1.tip = slot0_1._tf:Find("tip")

	setActive(slot0_1.tip, slot0_1:IsShowTip())
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1.event:emit(NewMainMediator.GO_SCENE, SCENE.VOTEENTRANCE)
	end, SFX_MAIN)

	slot2 = getProxy(VoteProxy):IsAllRaceEnd()
	slot3 = slot0_1:AnyVoteActIsOpening()

	setActive(slot0_1._tf:Find("unopen"), not slot2 and slot3)
	setActive(slot0_1._tf:Find("end"), slot2)

	slot0_1._tf:GetComponent(typeof(Image)).enabled = not slot2 and not slot3
end

slot0.InShowTime = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1
	slot1 = slot1.getActivityById(slot2, ActivityConst.VOTE_ENTRANCE_ACT_ID)

	return slot1 and not slot1:isEnd()
end

slot0.AnyVoteActIsOpening = function(slot0)
	return getProxy(VoteProxy):AnyVoteActIsOpening()
end

slot0.IsShowTip = function(slot0)
	return NewMainVoteEntranceBtn.ShouldTipNewRace() or NewMainVoteEntranceBtn.ShouldTipVotes() or NewMainVoteEntranceBtn.ShouldTipAward() or NewMainVoteEntranceBtn.ShouldTipFinalAward()
end

slot0.ShouldTipFinalAward = function()
	local slot0, slot1, slot2, slot3
	slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.VOTE_ENTRANCE_ACT_ID)

	if not slot0 or slot0:isEnd() then
		return false
	end

	slot1 = slot0:getConfig("config_client")[2]
	slot1 = slot1 or -1
	slot2 = getProxy(TaskProxy)
	slot3 = slot2
	slot2 = slot2.getTaskById(slot3, slot1)

	if not slot2 then
		slot2 = getProxy(TaskProxy)
		slot3 = slot2
		slot2 = slot2.getFinishTaskById(slot3, slot1)
	end

	return slot2 and slot2:isFinish() and not slot2:isReceive()
end

slot0.ShouldTipNewRace = function()
	slot1 = getProxy(PlayerProxy):getRawData().id

	for slot5, slot6 in ipairs(getProxy(VoteProxy):GetVoteGroupList()) do
		if slot6 and slot6:IsOpening() and getProxy(VoteProxy):IsNewRace(slot6) then
			return true
		end
	end

	return false
end

slot0.ShouldTipVotes = function()
	for slot4, slot5 in ipairs(getProxy(VoteProxy):GetVoteGroupList()) do
		if getProxy(VoteProxy):GetVotesByConfigId(slot5.configId) > 0 then
			return true
		end
	end

	return false
end

slot0.ShouldTipAward = function()
	return getProxy(VoteProxy):ExistPastVoteAward()
end

slot0.Hide = function(slot0)
	if slot0._tf then
		setActive(slot0._tf, false)
	end
end

slot0.IsShowTip = function()
	return NewMainVoteEntranceBtn.ShouldTipNewRace() or NewMainVoteEntranceBtn.ShouldTipVotes() or NewMainVoteEntranceBtn.ShouldTipAward() or NewMainVoteEntranceBtn.ShouldTipFinalAward()
end

slot0.Dispose = function(slot0)
end

return slot0
