local slot0_0
slot0_0 = class("BattleActivityBossResultLayer", import(".BattleResultLayer"))

slot0_0.showRightBottomPanel = function(slot0_1)
	local slot6, slot7, slot8, slot11, slot12, slot13, slot22, slot23, slot24, slot27, slot1_1, slot2_1, slot3_1, slot5_1, slot9_1, slot15_1, slot16_1, slot18_1, slot19_1
	slot1_1 = slot0_1._blurConatiner:Find("activitybossConfirmPanel")

	setActive(slot1_1, true)
	slot0_0.super.showRightBottomPanel(slot0_1)
	SetActive(slot0_1._rightBottomPanel, false)

	slot2_1 = slot0_1.contextData.system
	slot3_1 = slot2_1 ~= SYSTEM_BOSS_EXPERIMENT

	setActive(slot1_1:Find("playAgain"), slot3_1)
	onButton(slot0_1, slot1_1:Find("statisticsBtn"), function ()
		setActive(slot1_1:Find("playAgain"), slot0_1._atkBG.gameObject.activeSelf and slot3_1)
		triggerButton(slot0_1._statisticsBtn)
	end, SFX_PANEL)
	setText(slot1_1:Find("confirmBtn/Image"), i18n("text_confirm"))
	onButton(slot0_1, slot1_1:Find("confirmBtn"), function ()
		triggerButton(slot0_1._confirmBtn)
	end, SFX_CONFIRM)
	setText(slot1_1:Find("confirmBtn/Image"), i18n("text_confirm"))
	setText(slot1_1:Find("playAgain/Image"), i18n("re_battle"))
	setText(slot1_1:Find("playAgain/bonus/title"), i18n("expedition_extra_drop_tip"))

	slot5_1 = getProxy(FleetProxy):getActivityFleets()[slot0_1.contextData.actId]
	slot6 = slot1_1:Find("playAgain/bonus")
	slot7 = slot1_1:Find("playAgain/ticket")
	slot8 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
	slot9_1 = slot0_1.contextData.stageId
	slot11 = pg.activity_event_worldboss[slot8:getConfig("config_id")]
	slot12 = slot11.ticket
	slot13 = slot8:GetStageBonus(slot9_1)
	slot15_1 = 0
	slot16_1 = slot11.use_oil_limit[slot0_1.contextData.mainFleetId];

	(function (slot0, slot1)
		local slot2
		slot2 = slot0:GetCostSum().oil

		if slot1 > 0 then
			slot2 = math.min(slot2, slot16_1[1])
		end

		slot15_1 = slot15_1 + slot2
	end)(slot5_1[slot0_1.contextData.mainFleetId], slot8:IsOilLimit(slot9_1) and slot16_1[1] or 0)
	setText(slot1_1:Find("playAgain/Text"), slot15_1)

	slot18_1, slot19_1 = nil

	setActive(slot6, slot13 > 0)
	setActive(slot7, slot13 <= 0)
	setText(slot6:Find("Text"), slot13)

	if slot13 <= 0 then
		setImageSprite(slot7:Find("icon"), GetSpriteFromAtlas(Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot12
		}):getIcon(), ""))

		slot22 = getProxy(PlayerProxy):getRawData():getResource(slot12)
		slot19_1 = getProxy(SettingsProxy):isTipActBossExchangeTicket() == 1
		slot18_1 = slot22 > 0
		slot23 = 1
		slot24 = slot7:Find("checkbox")

		if slot2_1 == SYSTEM_BOSS_EXPERIMENT then
			slot23 = 0

			triggerToggle(slot24, false)
			setToggleEnabled(slot24, false)
		elseif slot2_1 == SYSTEM_HP_SHARE_ACT_BOSS then
			triggerToggle(slot24, true)
			setToggleEnabled(slot24, false)
		elseif slot2_1 == SYSTEM_ACT_BOSS then
			slot27 = slot18_1

			setToggleEnabled(slot24, slot27)
			triggerToggle(slot24, slot18_1 and slot19_1)
		end

		if slot22 < slot23 then
			slot22 = setColorStr(slot22, COLOR_RED) or slot22
		end

		setText(slot7:Find("Text"), slot23 .. "/" .. slot22)
		onToggle(slot0_1, slot24, function (slot0)
			slot19_1 = slot0

			getProxy(SettingsProxy):setActBossExchangeTicketTip(slot0 and 1 or 0)
		end, SFX_PANEL, SFX_CANCEL)
	end

	onButton(slot0_1, slot1_1:Find("playAgain"), function ()
		local slot2, slot4
		if slot0_1.contextData.isLastBonus then
			slot0_1:PassMsgbox("lastBonus", {
				content = i18n("expedition_drop_use_out")
			})

			return
		end

		if slot2_1 == SYSTEM_HP_SHARE_ACT_BOSS and not slot18_1 then
			pg.m02:sendNotification(GAME.GO_BACK)
			pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noTicket"))

			return
		end

		slot2 = getProxy(PlayerProxy):getRawData().oil

		if pg.battle_cost_template[slot0_1.contextData.system].oil_cost > 0 and slot2 < slot15_1 then
			slot0_1:PassMsgbox("oil", slot15_1)

			return
		end

		if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
			slot0_1:PassMsgbox("shipCapacity")

			return
		end

		slot4 = slot5_1[slot0_1.contextData.mainFleetId]

		if _.any(_.values(slot4.ships), function (slot0)
			local slot1, slot2
			slot1 = getProxy(BayProxy)
			slot2 = slot1
			slot1 = slot1.getShipById(slot2, slot0)

			return slot1 and slot1.energy == Ship.ENERGY_LOW
		end) then
			slot0_1:PassMsgbox("energy", slot4)

			return
		end

		if slot2_1 == SYSTEM_ACT_BOSS and slot18_1 and slot19_1 then
			pg.m02:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
				stageId = slot9_1
			})

			return
		end

		slot0_1:emit(NewBattleResultMediator.REENTER_STAGE)
	end)
end

slot0_0.PassMsgbox = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(ContextProxy)
	slot3:GetPrevContext(1).data.msg = {
		type = slot1,
		param = slot2
	}

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.HideConfirmPanel = function(slot0)
	setActive(slot0._blurConatiner:Find("activitybossConfirmPanel"), false)
end

return slot0_0
