local slot0_0
slot0_0 = class("PlayerProxy", import(".NetProxy"))
slot0_0.UPDATED = "PlayerProxy.UPDATED"

slot0_0.register = function(slot0_1)
	slot0_1._flags = {}
	slot0_1.combatFleetId = 1
	slot0_1.mainBGShiftFlag = false
	slot0_1.inited = false
	slot0_1.botHelp = false
	slot0_1.playerAssists = {}
	slot0_1.playerGuildAssists = {}
	slot0_1.summaryInfo = nil

	slot0_1:on(11000, function (slot0)
		slot0_1:sendNotification(GAME.TIME_SYNCHRONIZATION, slot0)
	end)
	slot0_1:on(11003, function (slot0)
		local slot1
		slot1 = Player.New(slot0)
		slot1.resUpdateTm = pg.TimeMgr.GetInstance():GetServerTime()

		slot0_1:updatePlayer(slot1)
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inAdmiral")
		pg.NewStoryMgr.GetInstance():SetData(slot0.story_list or {})
		print("days from regist time to new :" .. slot0_1.data:GetDaysFromRegister())

		if slot0_1.data:GetDaysFromRegister() == 1 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_2D_RETENTION)
		elseif slot0_1.data:GetDaysFromRegister() == 6 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_7D_RETENTION)
		end

		slot0_1.data:updateAttireFrame(AttireConst.TYPE_COMBAT_UI_STYLE, slot0.battle_ui or 0)
		slot0_0.SetDeviceMaxPlayerLevel(slot1.level)
	end)
	slot0_1:on(11004, function (slot0)
		local slot1
		if not slot0_1.data then
			return
		end

		slot1 = slot0_1.data:clone()

		slot1:updateResources(slot0.resource_list)

		slot1.resUpdateTm = pg.TimeMgr.GetInstance():GetServerTime()

		slot0_1:updatePlayer(slot1)

		if slot0_1.data:isFull() then
			-- Nothing
		end
	end)
	slot0_1:on(10999, function (slot0)
		if slot0.reason == LOGOUT_NEW_VERSION then
			originalPrint("new version kick flag")

			getProxy(SettingsProxy).newVersionKickFlag = true
		else
			slot0_1:sendNotification(GAME.LOGOUT, {
				code = slot0.reason
			})
		end
	end)
	slot0_1:on(11015, function (slot0)
		local slot1
		slot1 = slot0_1.data:clone()
		slot1.buff_list = {}

		for slot5, slot6 in ipairs(slot0.buff_list) do
			table.insert(slot1.buff_list, {
				id = slot6.id,
				timestamp = slot6.timestamp
			})
		end

		slot0_1:updatePlayer(slot1)
	end)
	slot0_1:on(11503, function (slot0)
		getProxy(ShopsProxy):removeChargeTimer(slot0.pay_id)
		slot0_1:sendNotification(GAME.CHARGE_SUCCESS, {
			shopId = slot0.shop_id,
			payId = slot0.pay_id,
			gem = slot0.gem,
			gem_free = slot0.gem_free
		})
	end)
	slot0_1:on(11802, function (slot0)
		local slot1
		slot1 = slot0_1.data:clone()

		slot1:UpdateCommonFlag(slot0.id, slot0.value == 1)
		slot0_1:updatePlayer(slot1)
	end)
end

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			local slot1
			slot1 = slot0_1:getData()

			slot1:resetBuyOilCount()

			for slot5, slot6 in pairs(slot1.vipCards) do
				if slot6:isExpire() then
					slot1.vipCards[slot6.id] = nil
				end
			end

			slot0_1:updatePlayer(slot1)
		end
	}
end

slot0_0.remove = function(slot0)
end

slot0_0.getSummaryInfo = function(slot0)
	return slot0.summaryInfo
end

slot0_0.setSummaryInfo = function(slot0, slot1)
	slot0.summaryInfo = slot1
end

slot0_0.updatePlayer = function(slot0, slot1)
	local slot2, slot3
	assert(isa(slot1, Player), "should be an instance of Player")

	if slot0.data then
		slot0:sendNotification(GAME.ON_PLAYER_RES_CHANGE, {
			oldPlayer = slot0.data,
			newPlayer = slot1
		})
	end

	slot2 = slot0.data
	slot2 = slot2 and slot0.data.level
	slot0.data = slot1:clone()

	slot0.data:display("updated")
	slot0:sendNotification(slot0_0.UPDATED, slot1:clone())

	if slot2 and slot2 ~= slot1.level then
		slot3 = getProxy(ActivityProxy)

		if slot3 then
			slot3:OnPlayerLevelChanged(slot2, slot1.level)
		end
	end
end

slot0_0.UpdatePlayerRes = function(slot0, slot1)
	local slot2, slot3, slot9
	if not slot0.data then
		return
	end

	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		slot9 = id2res(slot8.id)

		if slot8.count < 0 then
			slot3[slot9] = defaultValue(slot3[slot9], 0) - slot8.count
		else
			slot2[slot9] = defaultValue(slot2[slot9], 0) + slot8.count
		end
	end

	slot4 = slot0.data:clone()

	slot4:addResources(slot2)
	slot4:consume(slot3)
	slot0:updatePlayer(slot4)
end

slot0_0.updatePlayerMedalDisplay = function(slot0, slot1)
	slot0.data.displayTrophyList = slot1
end

slot0_0.getPlayerId = function(slot0)
	return slot0.data.id
end

slot0_0.setFlag = function(slot0, slot1, slot2)
	slot0._flags[slot1] = slot2
end

slot0_0.getFlag = function(slot0, slot1)
	return slot0._flags[slot1]
end

slot0_0.isSelf = function(slot0, slot1)
	return slot0.data.id == slot1
end

slot0_0.setInited = function(slot0, slot1)
	slot0.inited = slot1
end

slot0_0.getInited = function(slot0)
	return slot0.inited
end

slot0_0.setRefundInfo = function(slot0, slot1)
	slot2 = nil

	if slot1 and #slot1 > 0 then
		slot2 = {}

		for slot6, slot7 in ipairs(slot1) do
			table.insert(slot2, {
				shopId = slot7.shop_id,
				buyTime = slot7.buy_time,
				refundTime = slot7.refund_time
			})
		end
	end

	slot0.refundInfo = slot2
end

slot0_0.getRefundInfo = function(slot0)
	if not slot0.refundInfo then
		return nil
	end

	if #slot0.refundInfo <= 0 then
		return nil
	end

	return slot0.refundInfo
end

slot0_0.IsShowCommssionTip = function(slot0)
	local slot2, slot3, slot4, slot7, slot8, slot9, slot10, slot12, slot13, slot17, slot18, slot19, slot20, slot21, slot22, slot15_1, slot16_1
	slot2 = getProxy(EventProxy):hasFinishState()
	slot3 = getProxy(NavalAcademyProxy)
	slot4 = slot0:getRawData()
	slot7 = slot3:GetClassVO()
	slot8 = slot3:GetOilVO():isCommissionNotify(slot4.oilField)
	slot9 = slot3:GetGoldVO():isCommissionNotify(slot4.goldField)
	slot10 = slot7:GetGenResCnt()
	slot12 = 0

	for slot16_1, slot17 in ipairs(slot7:GetEffectAttrs()) do
		if slot17.attrName == "stock" then
			slot12 = slot17.value
		end
	end

	slot13 = NotifyTipHelper.ShouldShowUrTip()
	slot15_1 = 0

	_.each(_.values(slot3:getStudents()), function (slot0)
		if slot0:getFinishTime() <= pg.TimeMgr.GetInstance():GetServerTime() then
			slot15_1 = slot15_1 + 1
		end
	end)

	slot16_1 = 0

	_.each(getProxy(TechnologyProxy):getPlanningTechnologys(), function (slot0)
		if slot0:isCompleted() then
			slot16_1 = slot16_1 + 1
		end
	end)

	slot17 = WorldBossConst.GetCommissionSceneMetaBossBtnState()
	slot18 = CommissionMetaBossBtn.STATE_GET_AWARDS == slot17 or CommissionMetaBossBtn.STATE_FINSH_BATTLE == slot17
	slot19 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)
	slot20 = false

	if slot19 and not slot19:isEnd() then
		slot20 = #slot19:GetCrusingUnreceiveAward() > 0
	end

	slot21 = getProxy(ChapterAutoProxy)
	slot22 = slot21
	slot21 = slot21.IsShowTipInCommssionUI(slot22)

	if not slot18 and not slot2 and not slot8 and not slot9 then
		if slot12 ~= 0 then
			slot22 = slot12 - 10

			if slot10 <= slot22 then
				if not slot13 then
					if slot15_1 <= 0 then
						slot22 = 0

						if slot16_1 <= slot22 and not slot20 then
							slot22 = slot21

							if slot21 then
								slot22 = false
							end
						end
					end
				end
			else
				slot22 = true
			end
		end
	end

	return slot22
end

slot0_0.SetDeviceMaxPlayerLevel = function(slot0)
	if slot0_0.GetDeviceMaxPlayerLevel() < slot0 then
		PlayerPrefs.SetInt("DeviceMaxPlayerLevel", slot0)
		PlayerPrefs.Save()
	end
end

slot0_0.GetDeviceMaxPlayerLevel = function()
	return PlayerPrefs.GetInt("DeviceMaxPlayerLevel", 0)
end

return slot0_0
