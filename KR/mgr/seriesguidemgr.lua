local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
pg = pg or {}
pg.SeriesGuideMgr = singletonClass("SeriesGuideMgr")
slot0_0 = pg.SeriesGuideMgr
slot1_0 = false

log = function(...)
	if slot1_0 then
		originalPrint(...)
	end
end

slot2_0 = {
	IDLE = 1,
	BUSY = 2
}
slot0_0.CODES = {
	GUIDER = 1,
	CONDITION = 4,
	MAINUI = 2
}

slot0_0.isRunning = function(slot0)
	return slot0.state == slot2_0.BUSY
end

slot0_0.IsInit = function(slot0)
	return slot0.state and slot2_0.IDLE <= slot0.state
end

slot0_0.isNotFinish = function(slot0)
	local slot1
	slot1 = getProxy(PlayerProxy)

	if slot1 then
		return slot1:getRawData():GetGuideIndex(slot0:IsNewVersion()) < slot0.lastIndex - 1
	end
end

slot0_0.IsNewVersion = function(slot0)
	return slot0.isNewVersion
end

slot0_0.loadGuide = function(slot0, slot1)
	print("load guide script:", slot1)

	return require("GameCfg.guide.newguide." .. slot1)
end

slot0_0.getStepConfig = function(slot0, slot1)
	return slot0.guideCfgs[slot1]
end

slot0_0.CheckNewVersion = function(slot0, slot1, slot2)
	if slot1 then
		return true
	end

	slot3 = slot2:GetGuideIndex(true)
	slot4 = slot2:GetGuideIndex(false)

	print("guild index:", slot3, slot4)

	return slot4 <= slot3
end

slot0_0.Init = function(slot0, slot1, slot2)
	slot0.state = slot2_0.IDLE
	slot0.isNewVersion = slot0:CheckNewVersion(slot1, slot2)
	slot0.guideCfgs = slot0:loadGuide(slot0.isNewVersion and "SG002" or "SG001")
	slot0.lastIndex = #slot0.guideCfgs + 1
	slot0.guideMgr = pg.NewGuideMgr.GetInstance()
	slot0.protocols = {}
	slot0.onReceiceProtocol = nil

	slot0:setPlayer(slot2)
end

slot0_0.dispatch = function(slot0, slot1)
	if slot0:canPlay(slot1) then
		slot0.guideMgr:PlayNothing()
	end
end

slot0_0.start = function(slot0_1, slot1_1)
	if slot0_1:canPlay(slot1_1) then
		local slot2_1
		slot0_1.state = slot2_0.BUSY

		slot0_1.guideMgr:StopNothing()

		slot0_1.stepConfig = slot0_1:getStepConfig(slot0_1.currIndex)

		slot2_1 = function(slot0)
			slot0_1.state = slot2_0.IDLE
			slot0_1.protocols = {}

			if not slot0_1.stepConfig.interrupt then
				slot0_1:doNextStep(slot0_1.currIndex, slot0)
			end
		end

		slot0_1:doGuideStep(slot1_1, function (slot0_2, slot1)
			if slot0_1.stepConfig.end_segment and slot1 then
				slot0_1.guideMgr:Play(slot0_1.stepConfig.end_segment, slot1_1.code, function ()
					slot2_1(slot0_2)
				end, nil, function (slot0, slot1)
					slot0_1:Record(slot0_1.currIndex - 1, slot0, slot1, slot0_1.stepConfig.end_segment)
				end)
			else
				slot2_1(slot0_2)
			end
		end)
	end
end

slot0_0.doGuideStep = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot4_1, slot5_1
	if slot0_1.stepConfig.condition then
		local slot3_1, slot6_1
		slot3_1, slot4, slot5 = slot0_1:checkCondition(slot1_1)
		slot6_1 = slot5 and slot0_1.currIndex < slot4

		slot0_1:updateIndex(slot4, function ()
			slot2_1({
				slot3_1
			}, slot6_1)
		end)

		return
	end

	slot3 = slot0_1.stepConfig.segment[slot0_1:getSegmentIndex()]
	slot4_1 = slot3[1]
	slot5_1 = slot3[2]

	assert(slot5_1, "protocol can not be nil")
	seriesAsync({
		function (slot0)
			slot0_1.guideMgr:Play(slot4_1, slot1_1.code, slot0, function ()
				slot0_1:updateIndex(slot0_1.lastIndex)
			end, function (slot0, slot1)
				slot0_1:Record(slot0_1.currIndex, slot0, slot1, slot4_1)
			end)
			slot0_1.guideMgr:PlayNothing()
		end,
		function (slot0_2)
			if _.any(slot0_1.protocols, function (slot0)
				return slot0.protocol == slot5_1
			end) then
				slot0_2()

				return
			end

			slot0_1.onReceiceProtocol = function(slot0)
				if slot0 == slot5_1 then
					slot0_1.onReceiceProtocol = nil

					slot0_2()
				end
			end
		end,
		function (slot0)
			slot0_1.guideMgr:StopNothing()
			slot0_1:increaseIndex(slot0)
		end
	}, function ()
		slot2_1({
			slot0_0.CODES.GUIDER
		}, true)
	end)
end

slot0_0.Record = function(slot0, slot1, slot2, slot3, slot4)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildGuide(slot0:IsNewVersion(), slot1, slot2, pg.TimeMgr.GetInstance():GetServerTime() - slot3, slot4))
end

slot0_0.getSegmentIndex = function(slot0)
	slot1 = 1

	if slot0.stepConfig.getSegment then
		slot1 = slot0.stepConfig.getSegment()
	end

	return slot1
end

slot3_0 = 1
slot4_0 = 2
slot5_0 = 3

slot0_0.checkCondition = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0.stepConfig
	slot3, slot4 = nil
	slot5 = true
	slot6 = slot2.condition.arg

	if slot6[1] == slot3_0 then
		slot4, slot3 = slot0:checkPtotocol({
			protocol = slot6[2],
			func = slot2.condition.func
		}, slot1)
	elseif slot6[1] == slot4_0 then
		slot4, slot3 = slot2.condition.func(getProxy(BayProxy):getShipById(getProxy(PlayerProxy):getRawData().character))
		slot0.stepConfig.condition = nil
	elseif slot6[1] == slot5_0 then
		slot4, slot3 = slot2.condition.func(NewServerCarnivalScene.isShow())
		slot0.stepConfig.condition = nil
		slot5 = false
	end

	assert(slot3, "index can not be nil")

	return slot4, slot3, slot5
end

slot0_0.checkPtotocol = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = slot1.protocol

	return slot1.func(slot2.view, (_.select(slot0.protocols, function (slot0)
		return slot0.protocol == slot3_1
	end)[1] or {}).args)
end

slot0_0.increaseIndex = function(slot0, slot1)
	slot0:updateIndex(slot0.currIndex + 1, slot1)
end

slot0_0.updateIndex = function(slot0, slot1, slot2)
	pg.m02:sendNotification(GAME.UPDATE_GUIDE_INDEX, {
		isNewVersion = slot0:IsNewVersion(),
		index = slot1,
		callback = slot2
	})
end

slot0_0.doNextStep = function(slot0, slot1, slot2)
	local slot4
	slot0.stepConfig = nil

	if slot0:isEnd() then
		return
	end

	slot3 = slot0.guideCfgs[slot1]
	slot4 = {
		view = slot3.view[#slot3.view],
		code = slot2
	}

	if slot0:canPlay(slot4) then
		slot0:start(slot4)
	end
end

slot0_0.isEnd = function(slot0)
	return slot0.currIndex > #slot0.guideCfgs or not ENABLE_GUIDE
end

slot0_0.receiceProtocol = function(slot0, slot1, slot2, slot3)
	if not slot0:IsInit() then
		return
	end

	table.insert(slot0.protocols, {
		protocol = slot1,
		args = slot2,
		data = slot3
	})

	if slot0.onReceiceProtocol then
		slot0.onReceiceProtocol(slot1)
	end
end

slot0_0.canPlay = function(slot0, slot1)
	local slot2
	if slot0.state ~= slot2_0.IDLE then
		log("guider is busy")

		return false
	end

	if not ENABLE_GUIDE then
		log("ENABLE is false")

		return false
	end

	if not slot0.guideMgr then
		log("guideMgr is nil")

		return false
	end

	if not slot0.playerLevel then
		log("player is nil")

		return false
	end

	if slot0:isEnd() then
		log("guider is end")

		return false
	end

	slot2 = slot0:getStepConfig(slot0.currIndex)

	if not table.contains(slot2.view, slot1.view) then
		log("view is erro", slot0.currIndex, slot1.view, slot2.view[1], slot2.view[2])

		return false
	end

	return true
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerLevel = slot1.level
	slot2 = slot1:GetGuideIndex(slot0:IsNewVersion())
	slot0.playerIndex = slot2
	slot0.currIndex = slot2

	slot0:compatibleOldPlayer()
end

slot0_0.dispose = function(slot0)
	slot0.playerLevel = nil
	slot0.protocols = {}
	slot0.state = slot2_0.IDLE
end

slot0_0.compatibleOldPlayer = function(slot0_1)
	local slot1_1
	if not slot0_1.playerLevel then
		return
	end

	slot1_1 = function()
		slot0_1:updateIndex(slot0_1.lastIndex)
	end

	if slot0_1.playerLevel >= 5 and slot0_1.playerIndex < slot0_1.lastIndex then
		slot1_1()

		return
	end

	if slot0_1.playerIndex ~= slot0_1.lastIndex then
		pg.SystemGuideMgr.GetInstance():FixGuide(function ()
			if slot0_1.playerIndex > 1 and slot0_1.playerIndex < 101 then
				slot1_1()
			end
		end)
	end
end
