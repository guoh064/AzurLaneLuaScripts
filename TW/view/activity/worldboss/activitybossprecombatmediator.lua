local slot0_0
slot0_0 = class("ActivityBossPreCombatMediator", import("view.base.ContextMediator"))
slot0_0.ON_START = "PreCombatMediator:ON_START"
slot0_0.ON_COMMIT_EDIT = "PreCombatMediator:ON_COMMIT_EDIT"
slot0_0.ON_ABORT_EDIT = "PreCombatMediator:ON_ABORT_EDIT"
slot0_0.OPEN_SHIP_INFO = "PreCombatMediator:OPEN_SHIP_INFO"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "PreCombatMediator:CHANGE_FLEET_SHIPS_ORDER"
slot0_0.BEGIN_STAGE_PROXY = "PreCombatMediator:BEGIN_STAGE_PROXY"
slot0_0.SHOW_CONTINUOUS_OPERATION_WINDOW = "PreCombatMediator:SHOW_CONTINUOUS_OPERATION_WINDOW"
slot0_0.CONTINUOUS_OPERATION = "PreCombatMediator:CONTINUOUS_OPERATION"
slot0_0.ON_AUTO = "PreCombatMediator:ON_AUTO"
slot0_0.ON_SUB_AUTO = "PreCombatMediator:ON_SUB_AUTO"

slot0_0.register = function(slot0)
	slot0:bindEvent()

	slot0.ships = getProxy(BayProxy):getRawData()

	slot0.viewComponent:SetShips(slot0.ships)

	slot2 = slot0.contextData.fleets
	slot0.fleets = slot2

	slot0.viewComponent:SetFleets(slot2)
	slot0.viewComponent:SetPlayerInfo(getProxy(PlayerProxy):getData())
	slot0.viewComponent:SetCurrentFleet(slot2[1].id)

	for slot9, slot10 in ipairs(slot2) do
		if slot10:isSubmarineFleet() and slot10:isLegalToFight() == true then
			slot0.viewComponent:SetSubFlag(true)

			break
		end
	end

	slot0.viewComponent:SetTicketItemID(getProxy(ActivityProxy):getActivityById(slot0.contextData.actId):GetBossConfig():GetTicketID())
end

slot0_0.bindEvent = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.system

	slot0_1:bind(slot0_0.ON_ABORT_EDIT, function (slot0)
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_SUB_AUTO, function (slot0, slot1)
		slot0_1:onAutoSubBtn(slot1)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIPS_ORDER, function (slot0, slot1)
		slot0_1:refreshEdit(slot1)
	end)
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1, slot2)
		local slot3
		slot0_1.contextData.form = PreCombatLayer.FORM_EDIT
		slot3 = {}

		for slot7, slot8 in ipairs(slot2:getShipIds()) do
			table.insert(slot3, slot0_1.ships[slot8])
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1,
			shipVOs = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMIT_EDIT, function (slot0, slot1)
		slot0_1:commitEdit(slot1)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1_2, slot2_2)
		seriesAsync({
			function (slot0_3)
				local slot2, slot3, slot4
				if pg.battle_cost_template[slot1_1].enter_energy_cost == 0 then
					slot0_3()

					return
				end

				slot2, slot3 = nil
				slot2 = slot0_1.fleets[1]
				slot3 = "ship_energy_low_warn_no_exp"
				slot4 = {}

				for slot8, slot9 in ipairs(slot2.ships) do
					table.insert(slot4, getProxy(BayProxy):getShipById(slot9))
				end

				Fleet.EnergyCheck(slot4, slot2:GetName(), function (slot0)
					if slot0 then
						slot0_3()
					end
				end, nil, slot3)
			end,
			function (slot0)
				if slot0_1.contextData.OnConfirm then
					slot0_1.contextData.OnConfirm(slot0)
				else
					slot0()
				end
			end,
			function ()
				slot0_1.viewComponent:emit(slot0_0.BEGIN_STAGE_PROXY, {
					curFleetId = slot1_2,
					continuousBattleTimes = slot2_2
				})
			end
		})
	end)

	slot2_1 = function()
		local slot0, slot6, slot8
		slot0 = 0

		for slot4, slot5 in ipairs(slot0_1.contextData.fleets) do
			slot6 = slot5:GetCostSum().oil
			slot8 = slot0_1.contextData.costLimit[slot4 == 1 and 1 or 2]

			if slot8 > 0 then
				slot6 = math.min(slot6, slot8)
			end

			slot0 = slot0 + slot6
		end

		return slot0
	end

	slot0_1:bind(slot0_0.SHOW_CONTINUOUS_OPERATION_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ContinuousOperationWindowMediator,
			viewComponent = ContinuousOperationWindow,
			data = {
				mainFleetId = slot1,
				stageId = slot0_1.contextData.stageId,
				system = slot0_1.contextData.system,
				oilCost = slot2_1()
			}
		}))
	end)
	slot0_1:bind(slot0_0.BEGIN_STAGE_PROXY, function (slot0, slot1)
		local slot2
		slot2 = nil

		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			stageId = (not slot0_1.contextData.rivalId or slot0_1.contextData.rivalId) and slot0_1.contextData.stageId,
			mainFleetId = slot1.curFleetId,
			system = slot0_1.contextData.system,
			actId = slot0_1.contextData.actId,
			rivalId = slot0_1.contextData.rivalId,
			continuousBattleTimes = slot1.continuousBattleTimes,
			totalBattleTimes = slot1.continuousBattleTimes
		})
	end)
end

slot0_0.refreshEdit = function(slot0, slot1)
	slot2 = getProxy(FleetProxy)
	slot3 = slot0.contextData.actId

	slot2:updateActivityFleet(slot3, slot1.id, slot1)
	slot0.viewComponent:SetFleets(slot2:getActivityFleets()[slot3])
	slot0.viewComponent:UpdateFleetView(false)
end

slot0_0.commitEdit = function(slot0, slot1)
	getProxy(FleetProxy):commitActivityFleet(slot0.contextData.actId)
	slot1()
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.onAutoSubBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.removeShipFromFleet = function(slot0, slot1, slot2)
	slot1:removeShip(slot2)

	return true
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BEGIN_STAGE_DONE,
		PlayerProxy.UPDATED,
		GAME.BEGIN_STAGE_ERRO,
		PreCombatMediator.BEGIN_STAGE_PROXY,
		slot0_0.CONTINUOUS_OPERATION
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:SetPlayerInfo(getProxy(PlayerProxy):getData())
	elseif slot2 == GAME.BEGIN_STAGE_ERRO then
		if slot3 == 3 then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = true,
				content = i18n("battle_preCombatMediator_timeout"),
				onYes = function ()
					slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
				end
			})
		end
	elseif slot2 == PreCombatMediator.BEGIN_STAGE_PROXY then
		slot0_1.viewComponent:emit(PreCombatMediator.BEGIN_STAGE_PROXY, slot3)
	elseif slot2 == slot0_0.CONTINUOUS_OPERATION then
		slot0_1.viewComponent:emit(PreCombatMediator.ON_START, slot3.mainFleetId, slot3.battleTimes)
	end
end

return slot0_0
