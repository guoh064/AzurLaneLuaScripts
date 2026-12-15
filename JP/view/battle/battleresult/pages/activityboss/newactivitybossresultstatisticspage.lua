local slot0_0, slot1_0, slot2_0
slot0_0 = class("NewActivityBossResultStatisticsPage", import("..NewBattleResultStatisticsPage"))

slot0_0.UpdateCommanders = function(slot0_1, slot1)
	parallelAsync({
		function (slot0)
			slot0_0.super.UpdateCommanders(slot0_1, slot0)
		end,
		function (slot0)
			slot0_1:LoadActivityBossRes(slot0)
		end
	}, slot1)
end

slot1_0 = function(slot0, slot1, slot2)
	local slot8
	slot3 = getProxy(ActivityProxy):RawGetActivityById(slot0)
	slot7 = 0
	slot8 = pg.activity_event_worldboss[slot3:getConfig("config_id")].use_oil_limit[slot2]
	slot12 = getProxy(FleetProxy):getActivityFleets()[slot0][slot2]:GetCostSum().oil

	if slot3:IsOilLimit(slot1) and slot8[1] > 0 then
		slot12 = math.min(slot12, slot8[1])
	end

	return slot7 + slot12
end

slot2_0 = function(slot0, slot1)
	return getProxy(ActivityProxy):RawGetActivityById(slot0):GetStageBonus(slot1)
end

slot0_0.GetTicketItemID = function(slot0, slot1)
	return pg.activity_event_worldboss[getProxy(ActivityProxy):RawGetActivityById(slot1):getConfig("config_id")].ticket
end

slot0_0.GetTicketUseCount = function(slot0)
	return 1
end

slot0_0.GetOilCost = function(slot0)
	if not (pg.battle_cost_template[slot0.contextData.system].oil_cost > 0) then
		return 0
	end

	return slot1_0(slot0.contextData.actId, slot0.contextData.stageId, slot0.contextData.mainFleetId)
end

slot0_0.InitActivityPanel = function(slot0, slot1)
	local slot2, slot3
	slot1:SetAsFirstSibling()

	slot0.playAgain = slot1:Find("playAgain")
	slot0.toggle = slot1:Find("playAgain/ticket/checkbox")
	slot2 = slot0:GetOilCost()
	slot3 = slot2_0(slot0.contextData.actId, slot0.contextData.stageId)

	setActive(slot1:Find("playAgain/bonus"), slot3 > 0)
	setActive(slot1:Find("playAgain/ticket"), slot3 <= 0)
	setText(slot1:Find("playAgain/bonus/Text"), slot3)

	if slot3 <= 0 then
		slot0:UpdateTicket(slot1)
	end

	setText(slot1:Find("playAgain/Text"), slot2)
	setText(slot1:Find("playAgain/Image"), i18n("re_battle"))
	setText(slot1:Find("playAgain/bonus/title"), i18n("expedition_extra_drop_tip"))
end

slot0_0.UpdateTicket = function(slot0, slot1)
	local slot4, slot5, slot7, slot10
	slot2 = slot0:GetTicketItemID(slot0.contextData.actId)

	setImageSprite(slot1:Find("playAgain/ticket/icon"), GetSpriteFromAtlas(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot2
	}):getIcon(), ""))

	slot4 = getProxy(PlayerProxy):getRawData():getResource(slot2)
	slot5 = slot0:GetTicketUseCount()
	slot6 = slot4 > 0

	if slot4 < slot5 then
		slot4 = setColorStr(slot4, COLOR_RED) or slot4
	end

	setText(slot1:Find("playAgain/ticket/Text"), slot5 .. "/" .. slot4)

	slot7 = getProxy(SettingsProxy):isTipActBossExchangeTicket() == 1
	slot10 = slot6

	setToggleEnabled(slot0.toggle, slot10)
	triggerToggle(slot0.toggle, slot6 and slot7)
end

slot0_0.LoadActivityBossRes = function(slot0_1, slot1_1)
	local slot2
	slot2 = ResourceMgr.Inst

	slot2:getAssetAsync("BattleResultItems/Activityboss", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1:InitActivityPanel(Object.Instantiate(slot0, slot0_1.bottomPanel).transform)
		slot1_1()
	end), true, true)
end

slot0_0.RegisterEvent = function(slot0_1, slot1_1)
	slot0_0.super.RegisterEvent(slot0_1, slot1_1)
	onToggle(slot0_1, slot0_1.toggle, function (slot0)
		getProxy(SettingsProxy):setActBossExchangeTicketTip(slot0 and 1 or 0)
	end, SFX_PANEL, SFX_CANCEL)
	onButton(slot0_1, slot0_1.playAgain, function ()
		slot0_1:OnPlayAgain(slot1_1)
	end, SFX_PANEL)
end

slot0_0.IsLastBonus = function(slot0)
	return slot0.contextData.isLastBonus
end

slot0_0.NotEnoughOilCost = function(slot0)
	local slot1
	slot1 = slot0:GetOilCost()

	if getProxy(PlayerProxy):getRawData().oil < slot1 then
		return true, slot1
	end

	return false
end

slot0_0.NotEnoughShipBag = function(slot0)
	if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
		return true
	end

	return false
end

slot0_0.NotEnoughEnergy = function(slot0)
	local slot3
	slot1 = getProxy(FleetProxy)
	slot3 = slot1:getActivityFleets()[slot0.contextData.actId][slot0.contextData.mainFleetId]

	if _.any(_.values(slot3.ships), function (slot0)
		local slot1, slot2
		slot1 = getProxy(BayProxy)
		slot2 = slot1
		slot1 = slot1.getShipById(slot2, slot0)

		return slot1 and slot1.energy == Ship.ENERGY_LOW
	end) then
		return true, slot3
	end

	return false
end

slot0_0.NotEnoughTicket = function(slot0)
	local slot4
	if slot2_0(slot0.contextData.actId, slot0.contextData.stageId) > 0 then
		return false
	end

	slot4 = getProxy(SettingsProxy):isTipActBossExchangeTicket() == 1

	if getProxy(PlayerProxy):getRawData():getResource(slot0:GetTicketItemID(slot0.contextData.actId)) > 0 and slot4 then
		return true
	end

	return false
end

slot0_0.OnPlayAgain = function(slot0, slot1)
	if slot0:IsLastBonus() then
		slot0:PassMsgbox("lastBonus", {
			content = i18n("expedition_drop_use_out")
		}, slot1)

		return
	end

	slot2, slot3 = slot0:NotEnoughOilCost()

	if slot2 then
		slot0:PassMsgbox("oil", slot3, slot1)

		return
	end

	if slot0:NotEnoughShipBag() then
		slot0:PassMsgbox("shipCapacity", nil, slot1)

		return
	end

	slot4, slot5 = slot0:NotEnoughEnergy()

	if slot4 then
		slot0:PassMsgbox("energy", slot5, slot1)

		return
	end

	if slot0:NotEnoughTicket() then
		pg.m02:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
			stageId = slot0.contextData.stageId
		})

		return
	end

	slot0:emit(NewBattleResultMediator.REENTER_STAGE)
end

slot0_0.PassMsgbox = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = getProxy(ContextProxy)
	slot4:GetPrevContext(1).data.msg = {
		type = slot1,
		param = slot2
	}

	slot3()
end

return slot0_0
