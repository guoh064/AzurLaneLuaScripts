local slot0_0
slot0_0 = class("CardPairsScene", import("..base.BaseUI"))
slot0_0.CARD_NUM = 18
slot0_0.GAME_STATE_BEGIN = 0
slot0_0.GAME_STATE_GAMING = 1
slot0_0.GAME_STATE_END = 2
slot0_0.config_init = false

slot0_0.getUIName = function(slot0)
	return "CardPairsUI"
end

slot0_0.setPlayerData = function(slot0, slot1)
	slot0.playerData = slot1
end

slot0_0.setActivityData = function(slot0, slot1)
	local slot2
	slot0.activityData = slot1

	if not slot0.config_init then
		slot2 = slot0.activityData:getConfig("config_client")[2]

		if slot2 then
			slot0.firstShowingTime = slot2.firstShowingTime
			slot0.showingTime = slot2.showingTime
			slot0.aniTime = slot2.aniTime
			slot0.cardEffectTimesMax = slot0.activityData:getConfig("config_data")[4]
		else
			slot0.firstShowingTime = 2
			slot0.showingTime = 0.3
			slot0.aniTime = 0.2
			slot0.cardEffectTimesMax = 7
		end

		CardPairsCard.ANI_TIME = slot0.aniTime
		slot0.config_init = true
	end

	slot0:updateTimes()

	if slot0.activityData.data4 <= 0 then
		setText(slot0.bestTxt, "--'--'--")
	else
		setText(slot0.bestTxt, slot0:getTimeFormat(slot0.activityData.data4))
	end
end

slot0_0.checkActivityEnd = function(slot0)
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("top/back")
	slot0.cardTpl = slot0._tf:Find("res/card")
	slot0.cardCon = slot0._tf:Find("card_con/layout")
	slot0.pics = slot0._tf:Find("res/pics")
	slot0.helpBtn = slot0._tf:Find("top/help_btn")
	slot0.timesTxt = slot0._tf:Find("num_txt")
	slot0.timeTxt = slot0._tf:Find("time_txt")
	slot0.bestTxt = slot0._tf:Find("best_txt")
	slot0.maskBtn = slot0._tf:Find("mask_btn")
	slot0.endTips = slot0._tf:Find("end_tips")

	slot0:hideChild(slot0._tf:Find("res"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("card_pairs_help_tip")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maskBtn, function ()
		local slot0
		if slot0_1.lastTimes > 0 then
			slot0_1:gameInit()
		else
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("card_pairs_tips"),
				onYes = function ()
					slot0_1:gameInit()
				end
			})
		end
	end, SFX_PANEL)

	slot0_1.updateTimer = Timer.New(function ()
		slot0_1:updateTimes()
	end, 10, -1)

	slot0_1.updateTimer:Start()

	slot0_1.showCards = {}
	slot0_1.showingCards = {}
	slot0_1.cardList = {}
	slot0_1.cardUIList = UIItemList.New(slot0_1.cardCon, slot0_1.cardTpl)

	slot0_1.cardUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.cardList[slot1 + 1]

			if slot3 ~= nil then
				slot3:initCard(slot0_1.cardIndexList[slot1 + 1][1])
			else
				table.insert(slot0_1.cardList, slot1 + 1, CardPairsCard.New(slot2, slot0_1.pics, slot0_1.cardIndexList[slot1 + 1][1], function (slot0)
					if slot0_1.gameState == slot0_1.GAME_STATE_GAMING then
						if slot0_1.isFrist then
							slot0_1.isFrist = false
							slot0_1.beginTime = Time.realtimeSinceStartup
							slot0_1.countTimer = Timer.New(function ()
								slot0_1:setTimeTxt(math.floor((Time.realtimeSinceStartup - slot0_1.beginTime) * 1000))
							end, 0.12, -1)

							slot0_1.countTimer:Start()
						end

						if slot0.canClick and slot0.enable and #slot0_1.showCards < 2 then
							slot0:aniShowBack(slot0.cardState == CardPairsCard.CARD_STATE_BACK)
						end
					end
				end, function (slot0, slot1)
					if slot0_1.gameState == slot0_1.GAME_STATE_GAMING then
						slot0:setEnable(false)

						if slot1 then
							table.insert(slot0_1.showCards, #slot0_1.showCards + 1, slot0)

							if #slot0_1.showCards == 2 then
								slot0_1:setAllCardEnale(false)
							end
						end
					end
				end, function (slot0, slot1)
					local slot2, slot3, slot4, slot5
					if slot0_1.gameState == slot0_1.GAME_STATE_GAMING then
						if slot1 then
							slot0:setOutline(true)
							table.insert(slot0_1.showingCards, #slot0_1.showingCards + 1, slot0)

							if #slot0_1.showingCards % 2 == 0 then
								slot2 = #slot0_1.showingCards
								slot3 = #slot0_1.showingCards - 1
								slot4 = slot0_1.showingCards[slot3]
								slot5 = slot0_1.showingCards[slot2]

								table.remove(slot0_1.showingCards, slot2)
								table.remove(slot0_1.showingCards, slot3)

								if slot4:getCardIndex() == slot5:getCardIndex() then
									slot4:setClear(true)
									slot5:setClear(true)

									slot0_1.curValue = slot0_1.curValue + 2

									if slot0_1.CARD_NUM <= slot0_1.curValue then
										slot0_1:gameEndHandler()
									else
										for slot9 = #slot0_1.showCards, 0, -1 do
											table.remove(slot0_1.showCards, slot9)
										end

										slot0_1:setAllCardEnale(true)
									end
								else
									slot4:aniShowBack(false, false, slot0_1.showingTime)
									slot5:aniShowBack(false, false, slot0_1.showingTime)
								end
							end
						else
							table.remove(slot0_1.showCards, #slot0_1.showCards)
							slot0_1:setAllCardEnale(#slot0_1.showingCards == 0)
						end
					end
				end))
			end
		end
	end)

	if not slot0_1:tryFirstPlayStory() then
		triggerButton(slot0_1.maskBtn)
	end
end

slot0_0.setAllCardEnale = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cardList) do
		slot6:setEnable(slot1)
	end
end

slot0_0.setTimeTxt = function(slot0, slot1)
	setText(slot0.timeTxt, slot0:getTimeFormat(slot1))
end

slot0_0.getTimeFormat = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = math.floor(slot1 / 60000)
	slot3 = math.floor(slot1 % 60000 / 1000)
	slot4 = math.floor(slot1 % 1000 / 10)

	return (slot2 >= 10 and slot2 or "0" .. slot2) .. "'" .. (slot3 >= 10 and slot3 or "0" .. slot3) .. "'" .. (slot4 >= 10 and slot4 or "0" .. slot4)
end

slot0_0.updateTimes = function(slot0)
	local slot2
	slot2 = math.ceil(os.difftime(pg.TimeMgr.GetInstance():GetServerTime(), slot0.activityData.data3) / 86400)

	if slot2 < 0 then
		slot2 = 0
	end

	if slot0.cardEffectTimesMax < slot2 then
		slot2 = slot0.cardEffectTimesMax or slot2
	end

	slot0.lastTimes = slot2 - slot0.activityData.data2

	setText(slot0.timesTxt, slot0.lastTimes >= 0 and slot0.lastTimes or 0)
end

slot0_0.gameInit = function(slot0)
	setActive(slot0.maskBtn, false)
	setActive(slot0.endTips, false)

	slot0.isFrist = true
	slot0.curValue = 0
	slot0.showCards = {}
	slot0.showingCards = {}
	slot0.cardIndexList = {}

	for slot4 = 1, slot0.CARD_NUM / 2 do
		table.insert(slot0.cardIndexList, #slot0.cardIndexList + 1, {
			slot4,
			math.random(0, 100)
		})
		table.insert(slot0.cardIndexList, #slot0.cardIndexList + 1, {
			slot4,
			math.random(0, 100)
		})
	end

	table.sort(slot0.cardIndexList, function (slot0, slot1)
		if slot1[2] < slot0[2] then
			return true
		end

		return false
	end)
	slot0:setTimeTxt(0)
	slot0:clearCountTimer()
	slot0:clearAllCard()
	slot0.cardUIList:align(slot0.CARD_NUM)

	slot0.gameState = slot0.GAME_STATE_BEGIN

	slot0:checkGameState()
end

slot0_0.checkGameState = function(slot0)
	if slot0.gameState == slot0.GAME_STATE_BEGIN then
		slot0:showAllCard()
	elseif slot0.gameState == slot0.GAME_STATE_GAMING then
		-- Nothing
	elseif slot0.gameState == slot0.GAME_STATE_END then
		slot0:clearCountTimer()
	end
end

slot0_0.gameEndHandler = function(slot0)
	local slot1, slot2
	slot0.gameState = slot0.GAME_STATE_END

	slot0:checkGameState()
	setActive(slot0.maskBtn, true)

	slot1 = math.floor((Time.realtimeSinceStartup - slot0.beginTime) * 1000)

	if slot1 < 0 then
		slot1 = 9 * slot0.aniTime or slot1
	end

	slot0:setTimeTxt(slot1)

	slot2 = slot0.lastTimes > 0 and slot0.activityData.data2 + 1
	slot2 = slot2 or slot0.activityData.data2

	if slot0.cardEffectTimesMax < slot2 then
		slot2 = slot0.cardEffectTimesMax or slot2
	end

	if slot0.lastTimes > 0 or slot1 < slot0.activityData.data4 then
		slot0:emit(CardPairsMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0.activityData.id,
			arg1 = slot2,
			arg2 = slot1
		})
	end

	setActive(slot0.endTips, true)
end

slot0_0.showAllCard = function(slot0_1)
	slot0_1:setAllCardEnale(false)

	slot0_1.timer = Timer.New(function ()
		for slot3, slot4 in pairs(slot0_1.cardList) do
			slot4:aniShowBack(true)
		end

		slot0_1.timer = Timer.New(function ()
			for slot3, slot4 in pairs(slot0_1.cardList) do
				slot4:aniShowBack()
			end

			slot0_1.timer = Timer.New(function ()
				slot0_1.gameState = slot0_1.GAME_STATE_GAMING

				slot0_1:checkGameState()
				slot0_1:setAllCardEnale(true)
			end, slot0_1.aniTime, 1)

			slot0_1.timer:Start()
		end, slot0_1.firstShowingTime, 1)

		slot0_1.timer:Start()
	end, 0.5, 1)

	slot0_1.timer:Start()
end

slot0_0.clearAllCard = function(slot0, slot1)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot1 then
		for slot5, slot6 in pairs(slot0.cardList) do
			slot6:destroy()
		end

		slot0.cardList = {}
	else
		for slot5, slot6 in pairs(slot0.cardList) do
			slot6:clear()
		end
	end
end

slot0_0.hideChild = function(slot0, slot1)
	for slot6 = 0, slot1.childCount - 1 do
		setActive(slot1:GetChild(slot6), false)
	end
end

slot0_0.tryFirstPlayStory = function(slot0_1)
	local slot1, slot2
	if slot0_1.activityData:getConfig("config_client")[1] then
		slot1 = slot0_1.activityData:getConfig("config_client")[1][1]

		if slot1 ~= nil and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) then
			slot2 = pg.NewStoryMgr.GetInstance()

			slot2:Play(slot1, function ()
				triggerButton(slot0_1.maskBtn)
			end)

			return true
		end

		return false
	else
		return false
	end
end

slot0_0.clearCountTimer = function(slot0)
	if slot0.countTimer ~= nil then
		slot0.countTimer:Stop()

		slot0.countTimer = nil
	end
end

slot0_0.willExit = function(slot0)
	slot0:clearAllCard(true)
	slot0:clearCountTimer()

	if slot0.updateTimer ~= nil then
		slot0.updateTimer:Stop()

		slot0.updateTimer = nil
	end
end

return slot0_0
