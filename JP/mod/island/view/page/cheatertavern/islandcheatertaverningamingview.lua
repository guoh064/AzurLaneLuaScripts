local slot3, slot0_0, slot1_0, slot2_0
slot0_0 = class("IslandCheaterTavernInGamingView", import(".IslandCheaterTavernBaseView"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)
end

slot1_0 = {
	129,
	-52
}
slot2_0 = {
	{
		-406,
		205
	},
	{
		243,
		356
	},
	{
		406,
		152
	}
}
slot3 = {
	{
		-741,
		197
	},
	{
		-209.9,
		400
	},
	{
		680,
		300
	}
}

slot0_0.Init = function(slot0_1)
	local slot1, slot2, slot3_1
	slot0_1.super.Init(slot0_1)

	slot0_1.playerHudTFDic = {}
	slot0_1.uiplayerHudInfoList = UIItemList.New(slot0_1.uiplayerInfoList, slot0_1.uiplayerInfoItem)

	slot0_1.uiplayerHudInfoList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:OnInitPlayerHudInfoItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:OnUpdatePlayerHudInfoItem(slot1, slot2)
		end
	end)
	slot0_1.uiplayerHudInfoList:each(function (slot0, slot1)
		slot0_1:OnInitPlayerHudInfoItem(slot0, slot1)
	end)

	slot1 = pg.gameset.bar_punishment_limit.key_value

	setText(slot0_1.uicurHpNum, string.format("%s/%s", slot1, slot1))
	onButton(slot0_1, slot0_1.uiqueryBtn, function ()
		slot0_1:emit(IslandMediator.CHEATER_TAVERN_OPERATE, IslandCheaterTavernConst.PlayerOperateType.Query)
	end)

	slot2 = GetOrAddComponent(slot0_1.uishootBtn, "EventTriggerListener")
	slot3_1 = 10

	slot2:AddPointDownFunc(function (slot0, slot1)
		startPos = slot1.position
		hasTriggered = false
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		if hasTriggered or not startPos then
			return
		end

		if slot3_1 <= (slot1.position - startPos).magnitude then
			hasTriggered = true

			slot0_1:emit(IslandMediator.CHEATER_TAVERN_OPERATE, IslandCheaterTavernConst.PlayerOperateType.Shoot)
		end
	end)
	slot2:AddPointUpFunc(function (slot0, slot1)
		startPos = nil
	end)
	onButton(slot0_1, slot0_1.uiDelegate, function ()
		slot0_1:emit(IslandMediator.CHEATER_TAVERN_CANCEL_DELEGATE)
	end)
	onButton(slot0_1, slot0_1.uiputCardBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.cardViewManager:GetSelectCardKeyList()

		if IslandCheaterTavernConst.putCardTest then
			slot0_1.cardViewManager:PutDownMainCard(slot0)

			return
		end

		slot1 = #slot0

		if slot1 == 0 or IslandCheaterTavernConst.putCountMax < slot1 then
			return
		end

		slot0_1:emit(IslandMediator.CHEATER_TAVERN_OPERATE, IslandCheaterTavernConst.PlayerOperateType.PutCard, slot0)
	end)

	slot0_1.timeMgr = pg.TimeMgr.GetInstance()
	slot0_1.cardViewManager = IslandCheaterTavernCardViewManager.New(slot0_1.uicardList)

	setText(slot0_1.uiScoreNum, PlayRoomTools.GetPtScrore(PlayRoomTools.GetGameTypeID()))
	setText(slot0_1.uireakCardbgText, i18n("bar_ui_start2"))
	setText(slot0_1.uireakCardTipText, i18n("bar_ui_start1"))
	setText(slot0_1.uiScoreTitle, i18n("bar_ui_game3"))
	setText(slot0_1.uishootText, i18n("bar_ui_game4"))
	setText(slot0_1.uiOutText, i18n("bar_ui_game1"))
	setActive(slot0_1.uiTipsTf, false)
	setParent(slot0_1.uiTipsTf, pg.UIMgr.GetInstance().OverlayToast)
	slot0_1.cheaterTavernAgency:SetUILoadOver(true)
end

slot0_0.OnCheaterOperateDone = function(slot0, slot1)
	if slot1.type == IslandCheaterTavernConst.PlayerOperateType.PutCard then
		setActive(slot0.uiopBtn, false)
		slot0:PutMainCardDone(slot1.arg_list)
	elseif slot1.type == IslandCheaterTavernConst.PlayerOperateType.Shoot then
		setActive(slot0.uishootOp, false)
	else
		setActive(slot0.uiopBtn, false)
	end
end

slot0_0.PutMainCardDone = function(slot0, slot1)
	slot0.cardViewManager:PutDownMainCard(slot1)

	slot0.cardDataList = slot0.cheaterTavernAgency:GetMainPlayerCards()

	slot0.cardViewManager:RefreshMainCard(slot0.cardDataList)
end

slot0_0.StartLastBountPerformTimer = function(slot0, slot1, slot2_1)
	if slot1 <= 0 then
		existCall(slot2_1)

		return
	end

	slot0.lastBountPerformTimer = Timer.New(function ()
		existCall(slot2_1)
	end, slot1, 1)

	slot0.lastBountPerformTimer:Start()
end

slot0_0.StopLastBountPerformTimer = function(slot0)
	if slot0.lastBountPerformTimer then
		slot0.lastBountPerformTimer:Stop()

		slot0.lastBountPerformTimer = nil
	end
end

slot0_0.HideCurrentBoutCoundDown = function(slot0)
	setActive(slot0.uicountDown, false)
	slot0:StopRoundCoundDown()
end

slot0_0.UpdataLastBoutDisplay = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot3_1 = slot1_1.user_id
	slot4_1 = 0
	slot5_1 = nil
	slot6_1 = slot3_1 == getProxy(PlayerProxy):getRawData().id

	if slot6_1 then
		slot7_1 = slot0_1.cheaterTavernAgency:GetMainPlayer()

		if not slot7_1 then
			slot7_1 = slot0_1.cheaterTavernAgency:GetPlayerData(slot3_1)
		end
	end

	slot8_1 = getProxy(PlayerProxy)
	slot8_1 = slot8_1:getRawData().id

	slot9_1 = function()
		if slot6_1 then
			setActive(slot0_1.uiopBtn, false)
		end
	end

	switch(slot1_1.type, {
		[IslandCheaterTavernConst.PlayerOperateType.PutCard] = function ()
			slot9_1()
			slot0_1.cardViewManager:ClearTableCard()

			if slot6_1 then
				if slot2_1 then
					slot0_1.cardViewManager:PutDownMainCard(slot2_1)

					slot0_1.cardDataList = slot0_1.cheaterTavernAgency:GetMainPlayerCards()

					slot0_1.cardViewManager:RefreshMainCard(slot0_1.cardDataList)
				end
			else
				slot0_1.cardViewManager:OtherPlayerPutCard(slot3_1, slot1_1.return_list[2])
			end

			slot0_1.tableCardNum = slot1_1.return_list[2]
		end,
		[IslandCheaterTavernConst.PlayerOperateType.Query] = function ()
			local slot1, slot5, slot0_2, slot2_2, slot4_2, slot3_2
			slot9_1()

			slot0_1.tableCardNum = 0
			slot0_1.deskCardList = {}
			slot0_2 = slot1_1.return_list[1]

			setActive(slot0_1.uiqueryEffect, true)

			slot1 = nil

			if slot6_1 then
				setAnchoredPosition(slot0_1.uiqueryEffect, Vector2(slot1_0[1], slot1_0[2]))
			else
				slot1 = slot0_1.playerUserIndexDic[slot3_1]

				setAnchoredPosition(slot0_1.uiqueryEffect, Vector2(slot2_0[slot1][1], slot2_0[slot1][2]))
			end

			slot2_2 = nil

			if slot6_1 then
				slot2_2 = slot7_1.seat
				slot4_2 = CheatTavernCameraMgr.instance

				slot4_2:ActiveVirtualCamera("questSeet0" .. slot2_2)
				onNextTick(function ()
					slot0_1:UpdatePlayerHudInfo()
				end)
			else
				slot0_1.cardViewManager:PlayerCardSetActive(slot3_1, false)
			end

			slot3_2 = slot0_1.parent

			slot3_2:emitCore(CheaterTavernEvent.PLAYER_QUESTION_ANIMATION, slot3_1, slot6_1, slot2_2)

			slot3_2 = function()
				local slot1, slot2, slot3
				if slot6_1 then
					slot1 = CheatTavernCameraMgr.instance

					slot1:ActiveVirtualCamera("lookSeet0" .. slot2_2)
					onNextTick(function ()
						slot0_1:UpdatePlayerHudInfo()
					end)
				else
					slot0_1.cardViewManager:PlayerCardSetActive(slot3_1, true)
				end

				setActive(slot0_1.uiqueryEffect, false)
				CheatTavernCameraMgr.instance:ActiveVirtualCamera("shootSeet0" .. slot0_1.cheaterTavernAgency:GetMainPlayer().seat)
				slot0_1.cardViewManager:PlayerCardSetActive(slot8_1, false)

				slot2 = {}
				slot3 = #slot1_1.return_list

				for slot7 = 2, slot3 do
					table.insert(slot2, slot1_1.return_list[slot7])
				end

				slot0_1.cardViewManager:FlipTableCard(slot2)
			end

			slot4_2 = function()
				local slot1, slot2, slot8
				slot1 = slot0_1.cheaterTavernAgency:GetPlayerData(slot3_1):GetName()
				slot2 = slot0_1.cheaterTavernAgency:GetPlayerData(slot1_1.next_user_id):GetName()
				slot8 = slot0_2

				slot0_1:ShowTips(i18n(slot0_2 == 1 and "bar_tips_game1" or "bar_tips_game2", slot1), i18n("bar_tips_game5", slot8 == 1 and slot2 or slot1))
			end

			if slot0_1.questionTimer then
				slot0_1.questionTimer:Stop()
			end

			slot0_1.questionTimer = Timer.New(function ()
				slot3_2()
			end, 2, 1)

			if slot0_1.tipsTimer then
				slot0_1.tipsTimer:Stop()
			end

			slot0_1.tipsTimer = Timer.New(function ()
				slot4_2()
			end, 3.5, 1)
			slot5 = slot0_1.questionTimer

			slot5:Start()

			slot5 = slot0_1.tipsTimer

			slot5:Start()

			slot4_1 = pg.gameset.bar_question_time.key_value

			slot5_1 = function()
				setActive(slot0_1.uiTipsTf, false)
			end
		end,
		[IslandCheaterTavernConst.PlayerOperateType.Shoot] = function ()
			local slot5, slot10, slot11, slot0_2, slot1_2
			slot9_1()

			if slot6_1 then
				setActive(slot0_1.uishootOp, false)
			end

			slot0_1.cardViewManager:ClearTableCard()

			slot0_2 = slot1_1.return_list[2]
			slot1_2 = slot0_1.cheaterTavernAgency:GetMainPlayer().seat
			slot10, slot11 = slot7_1:GetCurrentBombId()
			slot5 = slot0_1.parent

			slot5:emitCore(CheaterTavernEvent.SHOOT_AND_TURN_TABLE, slot6_1, slot7_1.seat, slot10, slot11, slot0_2 == 1)

			slot4_1 = pg.gameset.bar_punishment_turntable_time.key_value

			slot5_1 = function()
				local slot3, slot4
				CheatTavernCameraMgr.instance:ActiveVirtualCamera("lookSeet0" .. slot1_2)
				slot0_1.cardViewManager:PlayerCardSetActive(slot8_1, true)
				slot0_1:ShowTips(i18n(slot0_2 == 1 and "bar_tips_game3" or "bar_tips_game4", slot7_1:GetName()))

				if slot0_2 == 1 then
					if slot6_1 then
						slot0_1.cardViewManager:DestroyMainCard()
					else
						slot0_1.cardViewManager:OtherPlayerCardDestroy(slot3_1)
					end

					slot0_1.parent:emitCore(CheaterTavernEvent.PLAYER_OUT_ANIMATION, slot3_1, slot7_1.seat, slot3_1 == getProxy(PlayerProxy):getRawData().id)
				end

				slot3 = slot0_1.playerUserIndexDic[slot3_1]

				if slot3 then
					slot4 = slot0_1.playerHudTFDic[slot3]

					if slot0_2 == 1 then
						setActive(slot4:Find("out"), slot0_1.playerList[slot3]:IsOut())
					end
				end

				onNextTick(function ()
					slot0_1:UpdatePlayerHudInfo()
				end)
			end
		end
	}, function ()
	end)

	return slot4_1, slot5_1
end

slot0_0.UpdateCurrentBoutDisplay = function(slot0, slot1)
	local slot2, slot3
	slot2 = {
		user_id = slot1.next_user_id
	}

	if slot2.user_id == 0 then
		return
	end

	slot3 = nil
	slot3 = (slot1.next_type ~= 1 or IslandCheaterTavernConst.PlayerCurrentOperateType.PutCardOrQuery) and (slot1.next_type ~= 2 or IslandCheaterTavernConst.PlayerCurrentOperateType.ShootByOther) and IslandCheaterTavernConst.PlayerCurrentOperateType.ShootByOwn

	if IslandCheaterTavernConst.PlayerCurrentOperateType.ShootByOther <= slot3 then
		slot5, slot6 = slot0.cheaterTavernAgency:GetPlayerData(slot2.user_id):GetCurrentAndAllHp()

		if slot5 ~= slot6 then
			return
		end
	end

	slot2.operationType = slot3
	slot2.auto_time = slot1.auto_time

	slot0:UpdateOneBout(slot2)
end

slot0_0.OnCheaterOperateDoneNotify = function(slot0_1, slot1)
	local slot4, slot2_1, slot5_1
	slot2_1 = slot1.data

	slot0_1:HideCurrentBoutCoundDown()

	slot4, slot5_1 = slot0_1:UpdataLastBoutDisplay(slot2_1, slot1.putCard)

	slot0_1:StopLastBountPerformTimer()
	slot0_1:StartLastBountPerformTimer(slot4, function ()
		existCall(slot5_1)
		slot0_1:UpdateCurrentBoutDisplay(slot2_1)
	end)
end

slot0_0.OnPlayerEscape = function(slot0, slot1)
	local slot2
	slot2 = slot0.cheaterTavernAgency:GetPlayerData(slot1)

	if slot2:IsOut() then
		return
	end

	slot2:SetOutState()

	slot4 = slot0.playerHudTFDic[slot0.playerUserIndexDic[slot1]]

	setActive(slot4:Find("out"), true)
	setActive(slot4:Find("hp"), false)
	slot0.cardViewManager:OtherPlayerCardDestroy(slot1)
	slot0.parent:emitCore(CheaterTavernEvent.PLAYER_OUT_ANIMATION, slot1, slot2.seat, slot1 == getProxy(PlayerProxy):getRawData().id)
end

slot0_0.Show = function(slot0)
end

slot0_0.OnInitPlayerHudInfoItem = function(slot0, slot1, slot2)
	slot3 = tf(slot2)
	slot0.playerHudTFDic[slot1 + 1] = slot3

	setActive(slot3:Find("out"), false)
	setText(slot3:Find("out/outText"), i18n("bar_ui_game1"))

	slot4 = pg.gameset.bar_punishment_limit.key_value

	setText(slot3:Find("hp/hpNum"), string.format("%s/%s", slot4, slot4))
	setActive(slot0.uiOutGo, false)
	setActive(slot0.uiHpGo, true)
end

slot0_0.OnUpdatePlayerHudInfoItem = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = tf(slot2)
	slot5 = slot0.playerList[slot1 + 1]
	slot6 = slot5.seat
	slot8 = pg.island_world_objects[10110000 + slot6]
	slot13 = 2
	slot9 = slot8.param.position[1] + ({
		1,
		0,
		-1,
		0
	})[slot6] * slot13
	slot10 = slot8.param.position[3] + ({
		0,
		-1,
		0,
		1
	})[slot6] * slot13
	slot15 = 0

	if math.abs(slot0.cheaterTavernAgency:GetMainPlayer().seat - slot6) == 2 then
		slot15 = 0.3
	end

	slot3.localPosition = slot0:WorldPosition2LocalPosition(slot0.uiplayerInfoList, Vector3(slot9, IslandCheaterTavernConst.hudHeight + slot15, slot10))

	setText(slot3:Find("adapt/name"), tostring(slot5.player_info.name))

	slot18, slot19 = slot5:GetCurrentAndAllHp()

	setText(slot3:Find("hp/hpNum"), slot18 .. "/" .. slot19)
	setActive(slot3:Find("in_process"), slot0.operation and slot0.operation.user_id == slot5.user_id)
	setActive(slot3:Find("hp"), not slot5:IsOut())
	setActive(slot3:Find("adapt/delegate"), slot5:IsDelegate())
end

slot0_0.StartRounCountDown = function(slot0_1, slot1_1)
	slot0_1:StopRoundCoundDown()

	slot0_1.randCoundDownTimer = Timer.New(function ()
		local slot0, slot1, slot2, slot3
		slot0 = slot1_1 - slot0_1.timeMgr:GetServerTime()

		setActive(slot0_1.uiFirstTimeImg, true)
		setActive(slot0_1.uiSecondTimeImg, true)

		if slot0 < 0 then
			slot0 = 0

			setImageSprite(slot0_1.uiFirstTimeImg, slot0_1.parent:GetNumSpriteByIndex(0), true)
			setImageSprite(slot0_1.uiSecondTimeImg, slot0_1.parent:GetNumSpriteByIndex(0), true)
			slot0_1:StopRoundCoundDown()

			return
		end

		slot1 = math.floor(slot0 % 60)
		slot2 = math.floor(slot1 / 10)
		slot3 = slot1 % 10

		if slot2 <= 0 then
			setActive(slot0_1.uiFirstTimeImg, false)
			setImageSprite(slot0_1.uiSecondTimeImg, slot0_1.parent:GetNumSpriteByIndex(slot3), true)

			return
		end

		setImageSprite(slot0_1.uiFirstTimeImg, slot0_1.parent:GetNumSpriteByIndex(slot2), true)
		setImageSprite(slot0_1.uiSecondTimeImg, slot0_1.parent:GetNumSpriteByIndex(slot3), true)
	end, 1, -1)

	slot0_1.randCoundDownTimer.func()

	if slot0_1.randCoundDownTimer then
		slot0_1.randCoundDownTimer:Start()
	end
end

slot0_0.StopRoundCoundDown = function(slot0)
	if slot0.randCoundDownTimer then
		slot0.randCoundDownTimer:Stop()

		slot0.randCoundDownTimer = nil
	end
end

slot0_0.RemoveRealCardTipShowTime = function(slot0)
	if slot0.realCardTipShowTimer then
		slot0.realCardTipShowTimer:Stop()

		slot0.realCardTipShowTimer = nil
	end
end

slot0_0.OnCheaterEveryRoundStart = function(slot0)
	slot0.tableCardNum = 0

	slot0.cardViewManager:SetMainPlayerSeat(slot0.cheaterTavernAgency:GetMainPlayer().seat)
	slot0:SetActiveState(false)
	setActive(slot0.uiRondRealCardTips, false)
	setActive(slot0.uiputCardDestList, false)
	setActive(slot0.uiqueryEffect, false)
	setActive(slot0.uicountDown, false)
	setActive(slot0.uiDelegate, false)
	slot0:StopLastBountPerformTimer()
end

slot0_0.OnCheaterEveryRoundStartDone = function(slot0_1, slot1_1)
	local slot5
	CheatTavernCameraMgr.instance:ActiveVirtualCamera("lookSeet0" .. slot0_1.cheaterTavernAgency:GetMainPlayer().seat)
	slot0_1:HideCurrentBoutCoundDown()
	slot0_1:SetActiveState(true)
	setActive(slot0_1.uiRondRealCardTips, true)

	slot5 = pg.bar_card[slot0_1.cheaterTavernAgency:GetRealCard()]

	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. slot5.card_res, "", slot0_1.uirealCard)
	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. slot5.card_res, "", slot0_1.uirealCardTip)
	slot0_1:RemoveRealCardTipShowTime()

	slot0_1.realCardTipShowTimer = Timer.New(function ()
		setActive(slot0_1.uiRondRealCardTips, false)
		slot0_1:UpdateOneBout(slot1_1)
	end, pg.gameset.bar_refreshcard_time.key_value, 1)

	slot0_1.realCardTipShowTimer:Start()
	slot0_1:ResetBountOp()
	slot0_1:InitPlayerHudInfo()
	slot0_1:InitMainCard()
	slot0_1:InitOtherPlayerCard()
	slot0_1:UpdateDelegateState()
end

slot0_0.OnCheaterReconected = function(slot0, slot1)
	setActive(slot0.uiRondRealCardTips, false)

	slot0.tableCardNum = 0

	slot0.cardViewManager:SetMainPlayerSeat(slot0.cheaterTavernAgency:GetMainPlayer().seat)
	slot0:SetActiveState(true)
	slot0:HideCurrentBoutCoundDown()

	slot4 = pg.bar_card[slot0.cheaterTavernAgency:GetRealCard()]

	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. slot4.card_res, "", slot0.uirealCard)
	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. slot4.card_res, "", slot0.uirealCardTip)
	slot0:ResetBountOp()
	slot0:InitPlayerHudInfo()
	slot0:InitMainCard()
	slot0:InitOtherPlayerCard()
	slot0:UpdateDelegateState()
	slot0:UpdateOneBout(slot1)
end

slot0_0.InitMainCard = function(slot0)
	slot0.cardDataList = slot0.cheaterTavernAgency:GetMainPlayerCards()

	slot0.cardViewManager:DestroyMainCard()
	slot0.cardViewManager:InitMainCard(slot0.cardDataList)
end

slot0_0.InitPlayerHudInfo = function(slot0)
	slot0.playerList, slot0.playerUserIndexDic = slot0.cheaterTavernAgency:GetPlayerList()
end

slot0_0.InitOtherPlayerCard = function(slot0)
	slot0.cardViewManager:InitOtherPlayerCard(slot0.playerList)
end

slot0_0.UpdatePlayerHudInfo = function(slot0)
	slot0.uiplayerHudInfoList:align(#slot0.playerList)
end

slot0_0.ResetBountOp = function(slot0)
	setActive(slot0.uiopBtn, false)
	setActive(slot0.uishootOp, false)
end

slot0_0.UpdateOneBout = function(slot0, slot1)
	local slot2
	setActive(slot0.uiopBtn, false)
	setActive(slot0.uishootOp, false)

	slot0.operation = slot1

	slot0:UpdatePlayerHudInfo()
	slot0:UpdataHp()

	if IslandCheaterTavernConst.putCardTest then
		setActive(slot0.uiopBtn, true)
		setActive(slot0.uiopBtn:Find("putCard"), true)

		return
	end

	setActive(slot0.uicountDown, true)
	slot0:StartRounCountDown(slot1.auto_time)

	if not slot0:IsSelf(slot1.user_id) then
		return
	end

	if IslandCheaterTavernConst.PlayerCurrentOperateType.ShootByOther <= slot1.operationType then
		slot2 = slot0.cheaterTavernAgency:GetMainPlayer()
		slot3, slot4 = slot2:GetCurrentAndAllHp()

		if slot3 == slot4 then
			slot0.cardViewManager:ClearTableCard()
			setActive(slot0.uishootOp, true)
			slot0.parent:emitCore(CheaterTavernEvent.FIRST_TAKE_SHOOT_TIPS, slot2.seat)
		end

		return
	end

	setActive(slot0.uiopBtn, true)
	IslandCheaterTavernRecordTools.StartPutCardTime()
	setActive(slot0.uiopBtn:Find("putCard"), not slot0.cheaterTavernAgency:CheckCanOnlyQurey())
	setActive(slot0.uiopBtn:Find("query"), slot0.tableCardNum > 0)
end

slot0_0.UpdataHp = function(slot0)
	local slot1
	slot1 = slot0.cheaterTavernAgency:GetMainPlayer()

	if slot1:IsOut() then
		setActive(slot0.uiOutGo, true)
		setActive(slot0.uiHpGo, false)
	else
		setActive(slot0.uiOutGo, false)
		setActive(slot0.uiHpGo, true)

		slot2, slot3 = slot1:GetCurrentAndAllHp()

		setText(slot0.uicurHpNum, slot2 .. "/" .. slot3)
	end
end

slot0_0.OnInit = function(slot0)
end

slot0_0.OnHide = function(slot0)
	setParent(slot0.uiTipsTf, slot0._tf)

	if slot0.cardViewManager then
		slot0.cardViewManager:Destroy()

		slot0.cardViewManager = nil
	end

	slot0:StopRoundCoundDown()
	slot0:RemoveRealCardTipShowTime()
	slot0:StopLastBountPerformTimer()

	if slot0.questionTimer then
		slot0.questionTimer:Stop()

		slot0.questionTimer = nil
	end

	if slot0.tipsTimer then
		slot0.tipsTimer:Stop()

		slot0.tipsTimer = nil
	end

	slot0:StopHideTipsTimer()
end

slot0_0.WorldPosition2LocalPosition = function(slot0, slot1, slot2)
	slot3 = pg.UIMgr.GetInstance().overlayCameraComp

	return LuaHelper.ScreenToLocal(slot1:GetComponent("RectTransform"), slot3:ViewportToScreenPoint(CheatTavernCameraMgr.instance._mainCamera:WorldToViewportPoint(slot2)), slot3)
end

slot0_0.UpdateDelegateState = function(slot0)
	setActive(slot0.uiDelegate, slot0.cheaterTavernAgency:GetMainPlayer():IsDelegate())
	slot0:UpdatePlayerHudInfo()
end

slot0_0.DestroyMainCard = function(slot0)
	if slot0.cardViewManager then
		slot0.cardViewManager:DestroyMainCard()
	end
end

slot0_0.ShowTips = function(slot0_1, slot1, slot2)
	if slot2 == nil then
		setText(slot0_1.uiResultText, slot1)
		setActive(slot0_1.uiResultText, true)
		setActive(slot0_1.uiQueryText, false)
		setActive(slot0_1.uiPunishmentText, false)
	else
		setText(slot0_1.uiQueryText, slot1)
		setText(slot0_1.uiPunishmentText, slot2)
		setActive(slot0_1.uiResultText, false)
		setActive(slot0_1.uiQueryText, true)
		setActive(slot0_1.uiPunishmentText, true)
	end

	slot0_1:StopHideTipsTimer()
	setActive(slot0_1.uiTipsTf, false)
	setActive(slot0_1.uiTipsTf, true)

	slot0_1.hideTipsTimer = Timer.New(function ()
		slot0_1.uiTipsAnimator:SetTrigger("hide")
	end, 2, 1)

	slot0_1.hideTipsTimer:Start()
end

slot0_0.StopHideTipsTimer = function(slot0)
	if slot0.hideTipsTimer then
		slot0.hideTipsTimer:Stop()

		slot0.hideTipsTimer = nil
	end
end

return slot0_0
