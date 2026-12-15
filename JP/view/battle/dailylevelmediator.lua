local slot0_0
slot0_0 = class("DailyLevelMediator", import("..base.ContextMediator"))
slot0_0.ON_STAGE = "DailyLevelMediator:ON_STAGE"
slot0_0.ON_CHALLENGE = "DailyLevelMediator:ON_CHALLENGE"
slot0_0.ON_RESET_CHALLENGE = "DailyLevelMediator:ON_RESET_CHALLENGE"
slot0_0.ON_CONTINUE_CHALLENGE = "DailyLevelMediator:ON_CONTINUE_CHALLENGE"
slot0_0.ON_CHALLENGE_EDIT_FLEET = "DailyLevelMediator:ON_CHALLENGE_EDIT_FLEET"
slot0_0.ON_REQUEST_CHALLENGE = "DailyLevelMediator:ON_REQUEST_CHALLENGE"
slot0_0.ON_CHALLENGE_FLEET_CLEAR = "DailyLevelMediator.ON_CHALLENGE_FLEET_CLEAR"
slot0_0.ON_CHALLENGE_FLEET_RECOMMEND = "DailyLevelMediator.ON_CHALLENGE_FLEET_RECOMMEND"
slot0_0.ON_QUICK_BATTLE = "DailyLevelMediator:ON_QUICK_BATTLE"

slot0_0.register = function(slot0_1)
	local slot2, slot3, slot5, slot7, slot1_1
	slot1_1 = getProxy(DailyLevelProxy)
	slot2 = slot0_1.viewComponent

	slot2:setDailyCounts(slot1_1:getRawData())

	slot2 = getProxy(BayProxy)
	slot0_1.ships = slot2:getRawData()
	slot3 = slot0_1.viewComponent

	slot3:setShips(slot0_1.ships)

	slot3 = getProxy(PlayerProxy)
	slot5 = slot0_1.viewComponent

	slot5:updateRes(slot3:getData())

	slot5 = slot0_1.viewComponent
	slot7 = getProxy(ActivityProxy)

	slot5:setActivity(slot7:getActivityByType(ActivityConst.ACTIVITY_TYPE_DAILY_STAGE_BONUS))
	slot0_1:bind(slot0_0.ON_QUICK_BATTLE, function (slot0, slot1_2, slot2_2, slot3_2)
		local slot4
		slot4 = slot0_1

		slot4:CheckShipExpItemOverflow(slot2_2, function ()
			slot0_1:sendNotification(GAME.DAILY_LEVEL_QUICK_BATTLE, {
				dailyLevelId = slot1_2,
				stageId = slot2_2,
				cnt = slot3_2
			})
		end)
	end)
	slot0_1:bind(slot0_0.ON_STAGE, function (slot0, slot1_2)
		local slot2, slot3
		slot1_1.dailyLevelId = slot0_1.contextData.dailyLevelId
		slot2 = PreCombatLayer
		slot3 = SYSTEM_ROUTINE

		if pg.expedition_data_template[slot1_2.id].type == Stage.SubmarinStage then
			slot2 = PreCombatLayerSubmarine
			slot3 = SYSTEM_SUB_ROUTINE
		end

		slot0_1:addSubLayers(Context.New({
			mediator = PreCombatMediator,
			viewComponent = slot2,
			data = {
				stageId = slot1_2.id,
				system = slot3,
				OnConfirm = function (slot0)
					slot0_1:CheckShipExpItemOverflow(slot1_2.id, slot0)
				end
			}
		}))
	end)
end

slot0_0.CheckShipExpItemOverflow = function(slot0, slot1, slot2)
	local slot4
	if _.any(pg.expedition_data_template[slot1].award_display, function (slot0)
		local slot1, slot2
		slot1 = getProxy(BagProxy):getItemCountById(slot0[2])
		slot2 = Item.getConfigData(slot0[2])

		return slot0[1] == DROP_TYPE_ITEM and slot2.type == Item.EXP_BOOK_TYPE and slot2.max_num <= slot1
	end) then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("player_expResource_mail_fullBag"),
			onYes = slot2
		})
	else
		slot2()
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.DAILY_LEVEL_QUICK_BATTLE_DONE,
		GAME.REMOVE_LAYERS
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:updateRes(slot3)
	elseif slot2 == GAME.DAILY_LEVEL_QUICK_BATTLE_DONE then
		slot4 = slot3.awards

		if #slot4 > 0 then
			slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot4)
		end

		slot0.viewComponent:setDailyCounts(getProxy(DailyLevelProxy):getRawData())
		slot0.viewComponent:UpdateBattleBtn({
			id = slot3.stageId
		})
		slot0.viewComponent:UpdateDailyLevelCnt(slot3.dailyLevelId)
		slot0.viewComponent:UpdateDailyLevelCntForDescPanel(slot3.dailyLevelId)
	elseif slot2 == GAME.REMOVE_LAYERS and slot3.context.mediator.__cname == "PreCombatMediator" then
		setActive(slot0.viewComponent.blurPanel, true)
	end
end

return slot0_0
