slot0 = class("CarWashPhase2Page", import("view.dorm3d.Game.Dorm3dGameBaseSubView"))

slot0.Init = function(slot0)
	slot0:InitConfig()
	slot0:InitUI()
	slot0:BindEvent()
	slot0:Hide()
end

slot0.InitConfig = function(slot0)
	slot0.posConfig = pg.dorm3d_carwash_pos[slot0.contextData.gameConfig.pos_phase2]

	assert(slot0.posConfig, "CarWash phase2 pos config not found: " .. tostring(slot0.contextData.gameConfig.pos_phase2))

	slot0.tipInfos = {}
	slot0.displayTipInfos = {}
	slot0.carTipInfo = nil
	slot0.clickedTips = {}
end

slot0.InitUI = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.tipContainer = slot1:Find("tips")
	slot3 = slot0_1._tf
	slot0_1.tipList = UIItemList.New(slot0_1.tipContainer, slot3:Find("tips/tpl"))
	slot1 = slot0_1.tipList

	slot1:make(function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventInit then
			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = slot0_1.displayTipInfos[slot1_2]

				if not slot0 then
					return
				end

				if slot0.isCar then
					slot0_1:emit(CarWashCarSystem.PLAY_PHASE2_REACTION)

					return
				end

				if slot0_1.clickedTips[slot0.animId] then
					return
				end

				slot0_1:emit(CarWashGameFlowSystem.PLAY_PHASE2_REACTION, {
					animId = slot0.animId
				})
			end)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTipItem(slot1_2, slot2)
		end
	end)
end

slot0.BindEvent = function(slot0_1)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_GAME_STATE, function (slot0, slot1)
		if slot1.newValue == CarWashConst.GAME_STATE.PHASE_2 then
			slot0_1:Show()
			slot0_1:ResetTips()
			slot0_1:Flush()
		elseif slot1.newValue == CarWashConst.GAME_STATE.PHASE_1 or slot1.newValue == CarWashConst.GAME_STATE.END then
			slot0_1:Hide()
		end
	end)
	slot0_1:bind(CarWashLadySystem.UPDATE_PHASE2_TIPS, function (slot0, slot1)
		if slot0_1.contextData.gameStatus.currentState ~= CarWashConst.GAME_STATE.PHASE_2 then
			return
		end

		slot0_1.tipInfos = slot1 or {}

		slot0_1:Flush()
	end)
	slot0_1:bind(CarWashCarSystem.UPDATE_PHASE2_TIP, function (slot0, slot1)
		if slot0_1.contextData.gameStatus.currentState ~= CarWashConst.GAME_STATE.PHASE_2 then
			return
		end

		slot0_1.carTipInfo = slot1

		slot0_1:Flush()
	end)
	slot0_1:bind(CarWashGameFlowSystem.UPDATE_PHASE2_REACTION_PROGRESS, function (slot0, slot1)
		slot0_1.clickedTips[slot1.animId] = true

		slot0_1:Flush()
	end)
end

slot0.Flush = function(slot0)
	slot0.displayTipInfos = {}

	for slot4, slot5 in ipairs(slot0.tipInfos) do
		table.insert(slot0.displayTipInfos, slot5)
	end

	if slot0.carTipInfo then
		table.insert(slot0.displayTipInfos, slot0.carTipInfo)
	end

	slot0.tipList:align(#slot0.displayTipInfos)
end

slot0.UpdateTipItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.displayTipInfos[slot1]

	assert(slot3, "CarWash phase2 tip info not found: " .. tostring(slot1))
	setActive(slot2, slot3.visible)

	if slot3.visible then
		setLocalPosition(slot2, LuaHelper.ScreenToLocal(slot0.tipContainer, slot3.screenPosition, pg.UIMgr.GetInstance().uiCameraComp))
	end
end

slot0.ResetTips = function(slot0)
	slot0.tipInfos = {}
	slot0.displayTipInfos = {}
	slot0.carTipInfo = nil
	slot0.clickedTips = {}
end

return slot0
