local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("TouchCakePopUI")
slot1_0, slot2_0 = nil
slot3_0 = {
	"#F38D48FF",
	"#37C4D0FF",
	"#DD8583FF"
}
slot4_0 = "#AE8F8FFF"

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._tf = slot1
	slot0._event = slot2
	slot1_0 = TouchCakeGameVo
	slot2_0 = TouchCakeGameEvent

	slot0:initCountUI()
	slot0:initLeavelUI()
	slot0:initPauseUI()
	slot0:initSettlementUI()
	slot0:initRankUI()
end

slot0.initCountUI = function(slot0_1)
	local slot1
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetOrAddComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))
	slot1 = slot0_1.countDft

	slot1:SetTriggerEvent(function ()
	end)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		slot0_1._event:emit(slot2_0.COUNT_DOWN)
	end)
end

slot0.initLeavelUI = function(slot0_1)
	local slot1
	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")
	slot1 = GetComponent(findTF(slot0_1.leaveUI, "ad/desc"), typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.leaveUI, false)
	onButton(slot0_1._event, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1._event:emit(slot2_0.LEVEL_GAME, true)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
		slot0_1._event:emit(slot2_0.LEVEL_GAME, false)
	end, SFX_CANCEL)
end

slot0.initPauseUI = function(slot0_1)
	local slot1
	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	setActive(slot0_1.pauseUI, false)

	slot1 = GetComponent(findTF(slot0_1.pauseUI, "ad/desc"), typeof(Image))

	slot1:SetNativeSize()
	onButton(slot0_1._event, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1._event:emit(slot2_0.PAUSE_GAME, false)
	end, SFX_CANCEL)
end

slot0.initSettlementUI = function(slot0_1)
	local slot1
	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")
	slot1 = GetComponent(findTF(slot0_1.settlementUI, "ad/HighImg"), typeof(Image))

	slot1:SetNativeSize()

	slot1 = GetComponent(findTF(slot0_1.settlementUI, "ad/CurImg"), typeof(Image))

	slot1:SetNativeSize()
	setActive(slot0_1.settlementUI, false)
	onButton(slot0_1._event, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		slot0_1:clearUI()
		slot0_1._event:emit(slot2_0.BACK_MENU)
	end, SFX_CANCEL)
end

slot0.initRankUI = function(slot0_1)
	local slot1
	slot0_1.rankUI = findTF(slot0_1._tf, "pop/RankUI")

	slot0_1:showRank(false)

	slot1 = GetComponent(findTF(slot0_1.rankUI, "ad/img/score"), typeof(Image))

	slot1:SetNativeSize()

	slot1 = GetComponent(findTF(slot0_1.rankUI, "ad/img/time"), typeof(Image))

	slot1:SetNativeSize()

	slot1 = GetComponent(findTF(slot0_1.rankUI, "ad/imgDesc"), typeof(Image))

	slot1:SetNativeSize()

	slot0_1._rankImg = findTF(slot0_1.rankUI, "ad/img")
	slot0_1._rankBtnClose = findTF(slot0_1.rankUI, "ad/btnClose")
	slot0_1._rankContent = findTF(slot0_1.rankUI, "ad/list/content")
	slot0_1._rankItemTpl = findTF(slot0_1.rankUI, "ad/list/content/itemTpl")
	slot0_1._rankEmpty = findTF(slot0_1.rankUI, "ad/empty")
	slot0_1._rankDesc = findTF(slot0_1.rankUI, "ad/desc")
	slot0_1._rankItems = {}
	slot0_1.myRankItem = findTF(slot0_1.rankUI, "ad/myRankItem")

	setActive(slot0_1._rankItemTpl, false)
	onButton(slot0_1._event, findTF(slot0_1.rankUI, "ad/close"), function ()
		slot0_1:showRank(false)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1._rankBtnClose, function ()
		slot0_1:showRank(false)
	end, SFX_CANCEL)
end

slot0.updateRankData = function(slot0, slot1)
	slot2 = getProxy(PlayerProxy)
	slot3 = slot2:getData()
	slot7 = {
		score = 0,
		player_id = slot2:getPlayerId(),
		name = slot2:getData().name
	}

	slot0:setRankItemData(slot0.myRankItem, slot7, 0)

	for slot7 = 1, #slot1 do
		slot8 = nil

		if slot7 > #slot0._rankItems then
			slot9 = tf(instantiate(slot0._rankItemTpl))

			setActive(slot9, false)
			setParent(slot9, slot0._rankContent)
			table.insert(slot0._rankItems, slot9)
		end

		slot8 = slot0._rankItems[slot7]

		if getProxy(PlayerProxy):isSelf(slot1[slot7].player_id) then
			slot0:setRankItemData(slot0.myRankItem, slot1[slot7], slot7)
		end

		slot0:setRankItemData(slot8, slot1[slot7], slot7)
		setActive(slot8, true)
	end

	for slot7 = #slot1 + 1, #slot0._rankItems do
		setActive(slot0._rankItems, false)
	end

	setActive(slot0._rankEmpty, #slot1 == 0)
	setActive(slot0._rankImg, #slot1 > 0)
end

slot0.setRankItemData = function(slot0, slot1, slot2, slot3)
	local slot6, slot7, slot8, slot9, slot10
	slot6 = slot2.position
	slot7 = slot2.score
	slot8 = slot2.time_data
	slot9 = getProxy(PlayerProxy):isSelf(slot2.player_id)

	setText(findTF(slot1, "nameText"), slot2.name)
	slot0:setChildVisible(findTF(slot1, "bg"), false)
	slot0:setChildVisible(findTF(slot1, "rank"), false)

	slot10 = nil

	if slot3 > 0 and slot3 <= 3 then
		setActive(findTF(slot1, "bg/" .. slot3), true)
		setActive(findTF(slot1, "rank/" .. slot3), true)
		setText(findTF(slot1, "score"), setColorStr(slot7, slot3_0[slot3]))
	elseif slot9 then
		setActive(findTF(slot1, "bg/me"), true)
		setActive(findTF(slot1, "rank/count"), true)
		setText(findTF(slot1, "score"), setColorStr(slot7, slot4_0))
	else
		setActive(findTF(slot1, "bg/other"), true)
		setActive(findTF(slot1, "rank/count"), true)
		setText(findTF(slot1, "score"), setColorStr(slot7, slot4_0))
	end

	setText(findTF(slot1, "rank/count"), tostring(slot3))
	setActive(findTF(slot1, "imgMy"), slot9)
end

slot0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0.showRank = function(slot0, slot1)
	setActive(slot0.rankUI, slot1)
end

slot0.updateSettlementUI = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot9
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot1_0.scoreNum
	slot3 = math.floor(slot1_0.gameTime)
	slot4 = getProxy(MiniGameProxy):GetHighScore(slot1_0.game_id)

	if slot4 and true then
		slot5 = #slot4 > 0 and slot4[1]

		if not slot5 then
			slot5 = 0
		end
	end

	slot6 = slot4 and #slot4 > 1 and slot4[2] or 0

	setActive(findTF(slot0.settlementUI, "ad/new"), slot5 < slot2)

	if slot2 > 0 and slot5 < slot2 then
		slot0._event:emit(slot2_0.STORE_SERVER, {
			slot2,
			slot3
		})
	elseif slot2 > 0 and slot2 == slot5 and slot6 < slot3 then
		slot0._event:emit(slot2_0.STORE_SERVER, {
			slot2,
			slot3
		})
	end

	slot7 = findTF(slot0.settlementUI, "ad/highText")

	setText(findTF(slot0.settlementUI, "ad/currentText"), slot2)
	setText(slot7, slot5)

	slot9 = slot1_0.GetGameTimes()

	if slot9 and slot9 > 0 and not slot0.sendSuccessFlag then
		slot0._event:emit(slot2_0.SUBMIT_GAME_SUCCESS)
	end
end

slot0.backPressed = function(slot0)
	if isActive(slot0.pauseUI) then
		slot0:resumeGame()
		slot0._event:emit(slot2_0.PAUSE_GAME, false)
	elseif isActive(slot0.leaveUI) then
		slot0:resumeGame()
		slot0._event:emit(slot2_0.LEVEL_GAME, false)
	elseif not isActive(slot0.pauseUI) and not isActive(slot0.pauseUI) then
		if not slot1_0.startSettlement then
			slot0:popPauseUI()
			slot0._event:emit(slot2_0.PAUSE_GAME, true)
		end
	else
		slot0:resumeGame()
	end
end

slot0.resumeGame = function(slot0)
	setActive(slot0.leaveUI, false)
	setActive(slot0.pauseUI, false)
end

slot0.popLeaveUI = function(slot0)
	if isActive(slot0.pauseUI) then
		setActive(slot0.pauseUI, false)
	end

	setActive(slot0.leaveUI, true)
end

slot0.popPauseUI = function(slot0)
	if isActive(slot0.leaveUI) then
		setActive(slot0.leaveUI, false)
	end

	setActive(slot0.pauseUI, true)
end

slot0.updateGameUI = function(slot0, slot1)
	setText(slot0.scoreTf, slot1.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot1.gameTime))
end

slot0.readyStart = function(slot0)
	slot0:popCountUI(true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_COUNT_DOWN)
end

slot0.popCountUI = function(slot0, slot1)
	setActive(slot0.countUI, slot1)
end

slot0.popSettlementUI = function(slot0, slot1)
	setActive(slot0.settlementUI, slot1)
end

slot0.clearUI = function(slot0)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
end

return slot0
