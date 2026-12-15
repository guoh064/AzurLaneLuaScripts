local slot0_0
slot0_0 = class("CarWashGamePage", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))
slot0_0.GUN_COUNT = 3

slot0_0.Init = function(slot0)
	slot0:InitConfig()
	slot0:InitUI()
	slot0:BindEvent()
end

slot0_0.InitConfig = function(slot0_1)
	slot0_1.posConfig = _.map(slot0_1.contextData.gameConfig.pos, function (slot0)
		return pg.dorm3d_carwash_pos[slot0]
	end)
	slot0_1.selectPosIndex = 1
	slot0_1.posUnlock = _.map(slot0_1.posConfig, function (slot0)
		return slot0.mood_value <= slot0_1.contextData.gameStatus.heartBeatValue
	end)
	slot0_1.heartBeatDotVals = _.map(slot0_1.posConfig, function (slot0)
		return slot0.mood_value
	end)

	table.insert(slot0_1.heartBeatDotVals, 100)
end

slot0_0.InitUI = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bottom/btn_shoot"), function ()
		slot0_1:emit(CarWashGameFlowSystem.SWITCH_SHOOTING)
	end)

	slot0_1.gunList = UIItemList.New(slot0_1._tf:Find("bottom/guns"), slot0_1._tf:Find("bottom/guns/gun1"))

	slot0_1.gunList:make(function (slot0, slot1_2, slot2)
		local slot3
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventInit then
			onButton(slot0_1, slot2, function ()
				if slot0_1.contextData.gameStatus.isShooting then
					return
				end

				if slot0_1.contextData.gameStatus.currentGunType == slot1_2 then
					return
				end

				slot0_1:emit(CarWashGameFlowSystem.SWITCH_GUN_TYPE, slot1_2)
			end)
		elseif slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.contextData.gameStatus.currentGunType == slot1_2

			setActive(slot2:Find("select"), slot3)
			setActive(slot2:Find("unselect"), not slot3)
		end
	end)
	slot0_1.gunList:align(slot0_0.GUN_COUNT)

	slot0_1.camsList = UIItemList.New(slot0_1._tf:Find("left/cams"), slot0_1._tf:Find("left/cams/camTpl"))

	slot0_1.camsList:make(function (slot0, slot1_2, slot2)
		local slot3, slot4, slot7
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventInit then
			onButton(slot0_1, slot2, function ()
				if slot0_1.posUnlock[slot1_2] and slot0_1.selectPosIndex ~= slot1_2 then
					slot0_1.selectPosIndex = slot1_2

					slot0_1:Flush()
					slot0_1:emit(CarWashTimelineSystem.PLAY_TRANSITION, {
						waitHold = true,
						type = CarWashTimelineSystem.TRANSITION.BLACK,
						onHold = function (slot0, slot1)
							slot0_1:emit(CarWashGameFlowSystem.SWITCH_LADY_POS, slot0_1.posConfig[slot0_1.selectPosIndex].id)
							slot0()
						end
					})
				end
			end)
		elseif slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.posUnlock[slot1_2]
			slot4 = slot0_1.selectPosIndex == slot1_2

			setActive(slot2:Find("lock"), not slot3)

			slot7 = slot2

			setActive(slot2.Find(slot7, "normal"), slot3 and not slot4)
			setActive(slot2:Find("select"), slot4)
		end
	end)
	slot0_1.camsList:align(#slot0_1.posConfig)

	slot0_1.favorList = UIItemList.New(slot0_1._tf:Find("left/favor/bar_root"), slot0_1._tf:Find("left/favor/bar_root/bar"))

	slot0_1.favorList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7
		slot1 = slot1 + 2

		if slot0 == UIItemList.EventUpdate then
			slot4 = slot0_1.heartBeatDotVals[slot1 - 1]
			slot5 = slot0_1.heartBeatDotVals[slot1] - slot4
			slot6 = math.max(0, math.min(slot0_1.contextData.gameStatus.heartBeatValue - slot4, slot5))
			slot7 = slot6 / slot5
			slot2:GetComponent(typeof(Slider)).value = slot7

			setActive(slot2:Find("dot/fill"), slot6 == slot5)
			setActive(slot2:Find("mask/Vx_bar"), slot7 > 0 and slot7 < 1)
		end
	end)
	slot0_1.favorList:align(#slot0_1.heartBeatDotVals - 1)

	slot0_1.cleanPersentText = slot0_1._tf:Find("top/clean/clean_rate")
	slot0_1.cleanRank = slot0_1._tf:Find("top/clean/rank")
	slot0_1.timeText = slot0_1._tf:Find("top/clean/time")

	slot0_1:UpdateTimeText(CarWashConst.GAME_DURATION)
	setText(slot0_1._tf:Find("left/favor/text"), i18n("dorm3d_carwash_mood"))
	setText(slot0_1._tf:Find("top/clean/clean_text"), i18n("dorm3d_carwash_clean"))
end

slot0_0.BindEvent = function(slot0_1)
	slot0_1:bind(CarWashGameFlowSystem.GAME_RESET, function ()
		slot0_1:InitConfig()
		slot0_1:Flush()

		slot0_1.needsRelock = true
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_IS_SHOOTING, function ()
		slot0_1:FlushShooting()
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_COUNTDOWN, function (slot0, slot1)
		slot0_1:UpdateTimeText(slot1.remainingSeconds)
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_HEART_BEAT_VALUE, function (slot0, slot1)
		local slot7
		for slot5, slot6 in ipairs(slot0_1.posConfig) do
			if not slot0_1.posUnlock[slot5] and slot6.mood_value <= slot1.newValue then
				slot0_1.posUnlock[slot5] = true
				slot7 = slot0_1._tf:Find("left/cams"):GetChild(slot5 - 1)

				triggerButton(slot7)
				slot7:GetComponent(typeof(Animation)):Play("anim_Dorm3dCarWashUI_lock_out")
			end
		end

		slot0_1:Flush()
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_STAINS_COUNT, function (slot0, slot1)
		slot0_1:FlushCleanPersent()
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_CURRENT_GUN_TYPE, function (slot0, slot1)
		slot0_1:Flush()
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_GAME_STATE, function (slot0, slot1)
		if slot1.newValue == CarWashConst.GAME_STATE.PHASE_1 then
			slot0_1:Show()

			if slot0_1.needsRelock then
				slot0_1.needsRelock = false

				slot0_1:PlayRelockAnim()
			end
		elseif slot1.newValue == CarWashConst.GAME_STATE.PHASE_2 or slot1.newValue == CarWashConst.GAME_STATE.END then
			slot0_1:Hide()
		end
	end)
end

slot0_0.PlayRelockAnim = function(slot0)
	slot1 = slot0._tf:Find("left/cams")

	for slot5, slot6 in ipairs(slot0.posUnlock) do
		if not slot6 then
			slot1:GetChild(slot5 - 1):GetComponent(typeof(Animation)):Play("anim_Dorm3dCarWashUI_relock")
		end
	end
end

slot0_0.UpdateTimeText = function(slot0, slot1)
	setText(slot0.timeText, slot0:FormatTime(slot1))
end

slot0_0.FormatTime = function(slot0, slot1)
	slot1 = math.max(slot1 or 0, 0)

	return string.format("%02d:%02d", math.floor(slot1 / 60), slot1 % 60)
end

slot0_0.FlushShooting = function(slot0)
	setActive(slot0._tf:Find("bottom/btn_shoot/on"), slot0.contextData.gameStatus.isShooting)
	setActive(slot0._tf:Find("bottom/btn_shoot/off"), not slot0.contextData.gameStatus.isShooting)
end

slot0_0.Flush = function(slot0)
	slot0:FlushShooting()
	slot0.gunList:align(slot0_0.GUN_COUNT)
	slot0.camsList:align(#slot0.posConfig)
	slot0.favorList:align(#slot0.heartBeatDotVals - 1)
	slot0:FlushCleanPersent()
end

slot0_0.FlushCleanPersent = function(slot0)
	local slot1, slot2_1
	slot1 = slot0:GetCleanPersent()
	slot2_1 = slot0:GetRank(slot1)

	setText(slot0.cleanPersentText, slot1 .. "%")
	eachChild(slot0.cleanRank, function (slot0)
		setActive(slot0, slot0.name == slot2_1)
	end)
end

slot0_0.GetCleanPersent = function(slot0)
	if slot0.contextData.gameStatus.stainsCountMax == 0 then
		return 0
	end

	return math.floor((1 - slot0.contextData.gameStatus.stainsCount / slot0.contextData.gameStatus.stainsCountMax) * 100)
end

slot0_0.GetRank = function(slot0, slot1)
	return CarWashConst.GetScoreRank(slot1)
end

return slot0_0
