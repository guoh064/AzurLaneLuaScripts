local slot0_0
slot0_0 = class("GameRoomSnackView", import(".GameRoomBaseSnackView"))

slot0_0.getUIName = function(slot0)
	return "GameRoomSnackUI"
end

slot0_0.OnSendMiniGameOPDone = function(slot0)
	slot0:updateCount()
end

slot0_0.OnGetAwardDone = function(slot0)
	if slot0.coinLayerVisible then
		slot0:openCoinLayer(true)
	end
end

slot0_0.addListener = function(slot0_1)
	slot0_0.super.addListener(slot0_1)

	if slot0_1:getGameRoomData() then
		slot0_1.gameHelpTip = slot0_1:getGameRoomData().game_help
	end

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1.gameHelpTip
		})
	end, SFX_PANEL)
end

slot0_0.updateSDModel = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot4_1
	slot1 = getProxy(PlayerProxy)
	slot2 = slot1:getData()
	slot3 = getProxy(BayProxy)
	slot4_1 = "Z28"
	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn()

	slot5 = PoolMgr.GetInstance()

	slot5:GetSpineChar(slot4_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.prefab = slot4_1
		slot0_1.model = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("stand2", 0)
		setParent(slot0, slot0_1.spineCharContainer)
	end)
end

slot0_0.updateSelectedList = function(slot0, slot1)
	local slot6, slot7, slot8, slot9, slot10
	slot1 = slot1 or {}

	for slot5 = 1, slot0_0.Order_Num do
		slot6 = slot0.selectedContainer:GetChild(slot5 - 1)
		slot7 = slot6:Find("Empty")
		slot8 = slot6:Find("Full")
		slot9 = slot8:Find("SnackImg")
		slot0.selectedTFList[slot5] = slot6
		slot10 = slot1[slot5]

		setActive(slot8, slot10)
		setActive(slot7, not slot10)

		if slot10 then
			setImageSprite(slot9, GetSpriteFromAtlas("ui/minigameui/newyearsnackui_atlas", "snack_" .. slot10))
		end
	end
end

slot0_0.updateSnackList = function(slot0, slot1)
	local slot5, slot6
	for slot5 = 1, slot0_0.Snack_Num do
		slot6 = slot0.snackContainer:GetChild(slot5 - 1)

		setImageSprite(slot6:Find("SnackImg"), GetSpriteFromAtlas("ui/minigameui/newyearsnackui_atlas", "snack_" .. slot1[slot5]))
		setActive(slot6:Find("SelectedTag"), false)

		slot0.snackTFList[slot5] = slot6
		slot5 = slot5 + 1
	end
end

slot0_0.updateSelectedOrderTag = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot0.selectedSnackTFList) do
		slot7 = slot6:Find("SelectedTag")

		if slot1 then
			setActive(slot7, false)
		else
			setImageSprite(slot7, GetSpriteFromAtlas("ui/minigameui/newyearsnackui_atlas", "order_" .. table.indexof(slot0.selectedIDList, slot5, 1)))
		end
	end
end

slot0_0.openResultView = function(slot0_1)
	slot0_1.packageData = {
		orderIDList = slot0_1.orderIDList,
		selectedIDList = slot0_1.selectedIDList,
		countTime = slot0_1.countTime,
		score = slot0_1.score,
		correctNumToEXValue = slot0_1:GetMGData():getConfig("simple_config_data").correct_value,
		scoreLevel = slot0_1:GetMGData():getConfig("simple_config_data").score_level,
		onSubmit = function (slot0)
			slot0_1:SendSuccess(slot0_1.packageData.score and slot0_1.packageData.score or 0)

			slot0_1.score = 0
			slot0_1.countTime = nil
			slot0_1.leftTime = slot0_1.orginSelectTime
			slot0_1.orderIDList = {}
			slot0_1.selectedIDList = {}
			slot0_1.snackIDList = {}

			slot0_1:updateSelectedOrderTag(true)

			slot0_1.selectedSnackTFList = {}

			slot0_1:openCoinLayer(true)
			slot0_1.animtor:SetBool("AniSwitch", slot0_0.Ani_Open_2_Close)
			slot0_1:setState(slot0_0.States_Before)
		end,
		onContinue = function ()
			slot0_1.score = slot0_1.packageData.score
			slot0_1.leftTime = slot0_1.packageData.countTime
			slot0_1.orderIDList = {}
			slot0_1.selectedIDList = {}
			slot0_1.snackIDList = {}
			slot0_1.selectedSnackTFList = {}

			slot0_1.animtor:SetBool("AniSwitch", slot0_0.Ani_Open_2_Close)
			slot0_1:setState(slot0_0.States_Memory)
		end
	}
	slot0_1.snackResultView = NewYearSnackResultView.New(slot0_1._tf, slot0_1.event, slot0_1.packageData)

	slot0_1.snackResultView:Reset()
	slot0_1.snackResultView:Load()
end

return slot0_0
