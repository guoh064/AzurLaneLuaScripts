local slot0_0
slot0_0 = class("CarRacingGameScene")
slot0_0.FINISH_END_EFFECT = "CarRacingGameScene:finish end effect"

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot7
	slot0_1._TF = slot1
	slot0_1._event = slot2
	slot0_1._gameVo = slot3
	slot0_1._sceneMask = slot1:Find("sceneMask")
	slot0_1._tpl = slot1:Find("tpl")

	slot0_1._eventCallback = function(slot0, slot1, slot2)
		return slot0_1:onEventHandle(slot0, slot1, slot2)
	end

	slot0_1._gameRunningData = CarRacingGameRunningData.New(slot0_1._tpl, slot0_1._sceneMask, slot3)
	slot0_1._carMgr = CarRacingGameCarMgr.New(slot0_1._sceneMask, slot0_1._gameRunningData, slot0_1._eventCallback)
	slot0_1._itemMgr = CarRacingGameItemMgr.New(slot0_1._sceneMask, slot0_1._gameRunningData, slot0_1._eventCallback)
	slot0_1._bossMgr = CarRacingGameBossMgr.New(slot0_1._sceneMask, slot0_1._gameRunningData, slot0_1._eventCallback)
	slot0_1._cameraMgr = CarRacingGameCameraMgr.New(slot0_1._sceneMask, slot0_1._gameRunningData, slot0_1._eventCallback)
	slot0_1.effect = slot0_1._sceneMask:Find("sceneContainer/sceneBg_end/vx_caidai")
	slot7 = true
	slot0_1._finishParticles = slot0_1.effect:GetComponentsInChildren(typeof(ParticleSystem), slot7):ToTable()

	for slot7, slot8 in ipairs(slot0_1._finishParticles) do
		slot8.main.loop = false
	end

	slot0_1:ResetFinishEffect()

	slot0_1.seepdTaskid = pg.activity_event_racing_chat.get_id_list_by_type[2][1]
	slot0_1.clearTaskid = pg.activity_event_racing_chat.get_id_list_by_type[6][1]
	slot0_1.speedTaskFinish = false
	slot0_1.clearTaskFinish = false

	slot0_1:ShowContainer(false)
end

slot0_0.onEventHandle = function(slot0, slot1, slot2, slot3)
	if slot1 == CarRacingGameCarMgr.ALL_FINISH then
		slot0._event:emit(slot1, slot2, slot3)

		if not slot0._disposed then
			slot0:PlayFinishEffect()
		end
	elseif slot1 == CarRacingGameBossMgr.CATCH_CAR then
		return slot0._carMgr:CatchCar(slot2.car, slot2.duration)
	elseif slot1 == CarRacingGameItemMgr.HIT_ITEM then
		slot0._carMgr:StopCar(slot2.car:GetID(), slot2.item:GetStopTime(), slot2.item:GetCarHitAction())
		slot0._carMgr:CheckTask(slot2.car, 5)
	elseif slot1 == CarRacingGameConst.SEND_TASK_ID then
		slot0._event:emit(CarRacingGameConst.ADD_TASK, slot2.id)
	elseif slot1 == CarRacingGameCarMgr.ALL_STOP then
		slot0._event:emit(slot1, slot2, slot3)
	end
end

slot0_0.ResetFinishEffect = function(slot0)
	slot0._finishEffectStarted = false
	slot0._finishEffectPlaying = false

	for slot4, slot5 in ipairs(slot0._finishParticles) do
		slot5:Stop(false)
		slot5:Clear(false)
	end

	setActive(slot0.effect, false)
end

slot0_0.PlayFinishEffect = function(slot0)
	if slot0._finishEffectStarted then
		return
	end

	slot0._finishEffectStarted = true
	slot0._finishEffectPlaying = true

	setActive(slot0.effect, true)

	for slot4, slot5 in ipairs(slot0._finishParticles) do
		slot5:Clear(false)
		slot5:Play(false)
	end
end

slot0_0.CheckFinishEffect = function(slot0)
	if not slot0._finishEffectPlaying then
		return
	end

	for slot4, slot5 in ipairs(slot0._finishParticles) do
		if slot5:IsAlive(true) then
			return
		end
	end

	slot0._finishEffectPlaying = false

	setActive(slot0.effect, false)
	slot0._event:emit(slot0_0.FINISH_END_EFFECT)
end

slot0_0.Prepare = function(slot0)
	slot0:ResetFinishEffect()
	slot0._carMgr:Prepare()
	slot0._itemMgr:Prepare()
	slot0._bossMgr:Prepare()
	slot0._cameraMgr:Prepare()

	slot0.speedTaskFinish = false
	slot0.clearTaskFinish = false

	slot0:ShowContainer(true)
end

slot0_0.Step = function(slot0)
	local slot1
	slot1 = Time.deltaTime

	slot0._gameVo:Step(slot1)
	slot0._carMgr:Step(slot1)

	if slot0._disposed then
		return
	end

	slot0._itemMgr:Step(slot1)
	slot0._bossMgr:Step(slot1)
	slot0._cameraMgr:Step()
	slot0:CheckTask()
	slot0:CheckFinishEffect()
end

slot0_0.CheckTask = function(slot0)
	if slot0.speedTaskFinish == false and pg.activity_event_racing_chat[slot0.seepdTaskid].param <= slot0._gameRunningData:GetSpeedUpCnt() then
		slot0.speedTaskFinish = true

		slot0._event:emit(CarRacingGameConst.ADD_TASK, slot0.seepdTaskid)
	end

	if slot0.clearTaskFinish == false and pg.activity_event_racing_chat[slot0.clearTaskid].param <= slot0._gameRunningData:GetClearItemCnt() then
		slot0.clearTaskFinish = true

		slot0._event:emit(CarRacingGameConst.ADD_TASK, slot0.clearTaskid)
	end
end

slot0_0.Clear = function(slot0)
	slot0:ResetFinishEffect()
	slot0._bossMgr:Clear()
	slot0._itemMgr:Clear()
	slot0._carMgr:Clear()
	slot0._gameRunningData:Clear()
end

slot0_0.Dispose = function(slot0)
	if slot0._disposed then
		return
	end

	slot0:ResetFinishEffect()
	slot0._bossMgr:Dispose()
	slot0._itemMgr:Dispose()
	slot0._carMgr:Dispose()
	slot0._gameRunningData:Dispose()

	slot0._disposed = true
end

slot0_0.ShowContainer = function(slot0, slot1)
	setActive(slot0._sceneMask, slot1)
end

return slot0_0
