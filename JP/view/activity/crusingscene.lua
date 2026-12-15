local slot0_0
slot0_0 = class("CrusingScene", import("view.base.BaseUI"))
slot0_0.optionsPath = {
	"top/home"
}
slot0_0.FrameSpeed = 10
slot0_0.PlaySpeed = 1.5

slot0_0.getUIName = function(slot0)
	return "CrusingUI"
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot2_1 = getProxy(ActivityProxy)
	slot2_1 = slot2_1:getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)
	slot3_1 = PoolMgr.GetInstance()
	slot4 = {}

	table.insert(slot4, function (slot0_2)
		local slot2, slot1_2
		slot1_2 = pg.battlepass_event_pt[slot2_1.id].crusing_map
		slot2 = slot3_1

		slot2:GetPrefab("crusingmap/" .. slot1_2, "", true, function (slot0)
			slot0_1.rtMap = tf(slot0)
			slot0_1.PhaseFrame, slot0_1.AllFrameCount = CrusingMapInfo.GetPhaseFrame(slot1_2)

			slot0_2()
		end)
	end)
	table.insert(slot4, function (slot0_2)
		local slot1
		slot1 = slot3_1

		slot1:GetSpineChar(pg.battlepass_event_pt[slot2_1.id].spine_name, true, function (slot0)
			slot0_1.rtModel = tf(slot0)

			slot0_2()
		end)
	end)
	parallelAsync(slot4, function ()
		setParent(slot0_1.rtModel, slot0_1.rtMap:Find("icon/model"))

		slot0_1.rtModel.localScale = Vector3.one

		slot1_1()
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_0.super.getResource(slot0)
	slot2 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot2 then
		slot3 = pg.battlepass_event_pt[slot2.id]
		slot4 = {
			slot3.crusing_map and "crusingmap/" .. slot3.crusing_map,
			slot3.spine_name and "char/" .. slot3.spine_name
		}

		for slot8, slot9 in ipairs(slot4) do
			if noEmptyStr(slot9) and not table.contains(slot1, slot9) then
				table.insert(slot1, slot9)
			end
		end
	end

	return slot1
end

slot0_0.init = function(slot0_1)
	slot0_1.rtBg = slot0_1._tf:Find("bg")
	slot0_1.scrollMap = slot0_1.rtBg:Find("map_scroll")
	slot0_1.btnTask = slot0_1.rtBg:Find("task_btn")
	slot0_1.textTip = slot0_1.rtBg:Find("tip")
	slot0_1.rtAward = slot0_1._tf:Find("award_panel")
	slot0_1.textPhase = slot0_1.rtAward:Find("phase/Text")
	slot0_1.sliderPt = slot0_1.rtAward:Find("Slider")
	slot0_1.comScroll = GetComponent(slot0_1.rtAward:Find("view/content"), "LScrollRect")

	slot0_1.comScroll.onUpdateItem = function(slot0, slot1)
		slot0_1:updateAwardInfo(tf(slot1), slot0_1.awardList[slot0 + 1])
	end

	slot0_1.rtNextAward = slot0_1.rtAward:Find("next")
	slot0_1.btnAll = slot0_1.rtAward:Find("btn_all")
	slot0_1.btnPay = slot0_1.rtAward:Find("btn_pay")
	slot0_1.btnAfter = slot0_1.rtAward:Find("btn_after")
	slot0_1.btnFinish = slot0_1.rtAward:Find("btn_finish")
	slot0_1.rtTop = slot0_1._tf:Find("top")
	slot0_1.btnBack = slot0_1.rtTop:Find("back")
	slot0_1.btnHelp = slot0_1.rtTop:Find("help")
	slot0_1.textDay = slot0_1.rtTop:Find("day/Text")
	slot0_1.chargeTipWindow = ChargeTipWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.LTDic = {}
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot4, slot3_1, slot7_1
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnTask, function ()
		if slot0_1.phase < #slot0_1.awardList then
			slot0_1:emit(CrusingMediator.EVENT_OPEN_TASK)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("battlepass_complete"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnAll, function ()
		local slot0, slot1
		slot0 = slot0_1.activity:GetCrusingUnreceiveAward()

		if #slot0 > 0 then
			slot1 = {}

			if slot0_1:checkLimitMax(slot0) then
				table.insert(slot1, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("player_expResource_mail_fullBag"),
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot1, function ()
				slot0_1:emit(CrusingMediator.EVENT_GET_AWARD_ALL)
			end)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnPay, function ()
		slot0_1:openBuyPanel()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnAfter, function ()
		local slot0, slot1
		slot0 = slot0_1.activity:GetCrusingUnreceiveAward()

		if #slot0 > 0 then
			slot1 = {}

			if slot0_1:checkLimitMax(slot0) then
				table.insert(slot1, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("player_expResource_mail_fullBag"),
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot1, function ()
				slot0_1:emit(CrusingMediator.EVENT_GET_AWARD_ALL)
			end)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("battlepass_main_help_" .. pg.battlepass_event_pt[slot0_1.activity.id].map_name)
		})
	end, SFX_PANEL)

	slot1 = function(slot0)
		local slot1
		slot1 = {
			_tf = slot0,
			rtLine = slot0:Find("line"),
			rtIcon = slot0:Find("icon"),
			rtSimple = slot0:Find("simple")
		}

		setParent(slot0, slot0_1.scrollMap)
		SetCompomentEnabled(slot0, typeof(Image), false)

		slot0.name = "map_tpl"

		SetAction(slot1.rtIcon:Find("model"):GetChild(0), "normal")

		return slot1
	end

	slot0_1.maps = {
		slot1(slot0_1.rtMap)
	}

	while #slot0_1.maps < 3 do
		table.insert(slot0_1.maps, slot1(tf(Instantiate(slot0_1.rtMap))))
	end

	Canvas.ForceUpdateCanvases()

	for slot5, slot6 in ipairs(slot0_1.maps) do
		setParent(slot6.rtLine, slot0_1.scrollMap:Find("bg"), true)
	end

	slot2 = GetComponent(slot0_1.textTip, "RichText")

	slot2:AddSprite("pt", GetSpriteFromAtlas(Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot0_1.ptId
	}):getIcon(), ""))
	setText(slot0_1.textTip, i18n("battlepass_main_tip_" .. pg.battlepass_event_pt[slot0_1.activity.id].map_name))

	slot2 = slot0_1.activity.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

	setText(slot0_1.textDay, i18n("battlepass_main_time", math.floor(slot2 / 86400), math.floor(slot2 % 86400 / 3600)))

	slot3_1 = GetComponent(slot0_1.scrollMap, typeof(ScrollRect))
	slot4 = slot3_1.content.rect.width
	slot7_1 = slot4 / 3 / (slot4 - slot3_1.viewport.rect.width)

	onScroll(slot0_1, slot0_1.scrollMap, function (slot0)
		local slot2
		if slot0.x < 0.1 then
			slot2 = slot3_1.normalizedPosition
			slot2.x = slot0.x + slot7_1
			slot3_1.normalizedPosition = slot2
			slot3_1.velocity = slot3_1.velocity
		elseif slot0.x > 0.9 then
			slot2 = slot3_1.normalizedPosition
			slot2.x = slot0.x - slot7_1
			slot3_1.normalizedPosition = slot2
			slot3_1.velocity = slot3_1.velocity
		end
	end)
	slot0_1:onScroll(slot0_1.comScroll, function (slot0)
		slot0_1:updateNextAward(slot0.y)
	end)
	slot0_1:updateAwardPanel()
	slot0_1:buildPhaseAwardScrollPos()

	if slot0_1.phase == 0 then
		slot0_1.comScroll:ScrollTo(0)
	elseif slot0_1.phase == #slot0_1.awardList then
		slot0_1.comScroll:ScrollTo(1)
	else
		slot0_1.comScroll:ScrollTo(math.clamp(slot0_1.phasePos[slot0_1.phase], 0, 1))
	end

	slot0_1:updateMapStatus()
	LoadImageSpriteAtlasAsync(Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot0_1.ptId
	}):getIcon(), "", slot0_1.sliderPt:Find("Text/icon"), true)
	slot0_1:updateMapWay()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.LTDic) do
		if slot5 then
			LeanTween.cancel(slot4)
		end
	end

	slot1 = PoolMgr.GetInstance()
	slot2 = pg.battlepass_event_pt[slot0.activity.id].crusing_map
	slot3 = pg.battlepass_event_pt[slot0.activity.id].spine_name

	for slot7, slot8 in ipairs(slot0.maps) do
		setParent(slot8.rtLine, slot8._tf, true)
		slot1:ReturnSpineChar(slot3, go(slot8.rtIcon:Find("model"):GetChild(0)))
		slot1:ReturnPrefab("crusingmap/" .. slot2, "", go(slot8._tf))
	end

	if slot0.chargeTipWindow then
		slot0.chargeTipWindow:Destroy()

		slot0.chargeTipWindow = nil
	end
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1

	for slot5, slot6 in pairs(slot1:GetCrusingInfo()) do
		slot0[slot5] = slot6
	end
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.updateAwardInfo = function(slot0_1, slot1, slot2)
	local slot3, slot7, slot4_1, slot5_1
	slot3 = slot2.pt <= slot0_1.pt

	if slot1:Find("mask") then
		setActive(slot1:Find("mask"), not slot3)
	end

	setText(slot1:Find("Text"), slot2.id)

	slot4_1 = Drop.Create(slot2.award)

	updateDrop(slot1:Find("award"), slot4_1)

	slot7 = slot1

	setActive(slot1.Find(slot7, "award/get"), slot3 and not slot0_1.awardDic[slot2.pt])
	setActive(slot1:Find("award/got"), slot0_1.awardDic[slot2.pt])
	setActive(slot1:Find("award/mask"), slot0_1.awardDic[slot2.pt])
	onButton(slot0_1, slot1:Find("award"), function ()
		slot0_1:emit(slot0_0.ON_DROP, slot4_1)
	end, SFX_CONFIRM)

	slot5_1 = Drop.Create(slot2.award_pay)

	updateDrop(slot1:Find("award_pay"), slot5_1)
	setActive(slot1:Find("award_pay/lock"), not slot0_1.isPay)
	setActive(slot1:Find("award_pay/get"), slot0_1.isPay and slot3 and not slot0_1.awardPayDic[slot2.pt])
	setActive(slot1:Find("award_pay/got"), slot0_1.awardPayDic[slot2.pt])
	setActive(slot1:Find("award_pay/mask"), not slot0_1.isPay or slot0_1.awardPayDic[slot2.pt])
	onButton(slot0_1, slot1:Find("award_pay"), function ()
		slot0_1:emit(slot0_0.ON_DROP, slot5_1)
	end, SFX_CONFIRM)
end

slot0_0.updateAwardPanel = function(slot0)
	local slot1
	setText(slot0.textPhase, slot0.phase)

	if slot0.phase < #slot0.awardList then
		slot1 = slot0.phase == 0 and 0 or slot0.awardList[slot0.phase].pt
		slot2 = slot0.pt - slot1
		slot3 = slot0.awardList[slot0.phase + 1].pt - slot1

		setSlider(slot0.sliderPt, 0, slot3, slot2)
		setText(slot0.sliderPt:Find("Text"), slot2 .. "/" .. slot3)
	else
		setSlider(slot0.sliderPt, 0, 1, 1)
		setText(slot0.sliderPt:Find("Text"), "MAX")
	end

	slot0.nextAward = nil

	slot0.comScroll:SetTotalCount(#slot0.awardList - 1)
	slot0:updateNextAward(slot0.comScroll.value)

	slot1 = #slot0.activity:GetCrusingUnreceiveAward() > 0

	setActive(slot0.btnAll, not slot0.isPay and slot1)
	setActive(slot0.btnPay, not slot0.isPay)
	setActive(slot0.rtAward:Find("text_image_3"), not slot0.isPay)
	setActive(slot0.btnFinish, slot0.isPay and slot0.phase == #slot0.awardList and not slot1)
	setActive(slot0.btnAfter, slot0.isPay and not isActive(slot0.btnFinish))
	setButtonEnabled(slot0.btnAfter, slot1)
end

slot0_0.updateMapStatus = function(slot0_1)
	for slot4, slot5_1 in ipairs(slot0_1.maps) do
		local slot6_1, slot7_1
		slot6_1 = nil
		slot7_1 = {}

		eachChild(slot5_1.rtLine, function (slot0)
			local slot1, slot2
			slot1 = tonumber(slot0.name)

			if slot0_1.phase < slot1 then
				if not slot6_1 then
					slot6_1 = slot1

					table.insert(slot7_1, slot0)
					setActive(slot0, true)
				elseif slot1 < slot6_1 then
					while #slot7_1 > 0 do
						setActive(table.remove(slot7_1), false)
					end

					slot6_1 = slot1

					table.insert(slot7_1, slot0)
					setActive(slot0, true)
				elseif slot6_1 == slot1 then
					table.insert(slot7_1, slot0)
					setActive(slot0, true)
				else
					setActive(slot0, false)
				end
			else
				setActive(slot0, true)
			end

			slot2 = slot0_1.phase < slot1

			setGray(slot0, not slot2, false)
			setImageAlpha(slot0, slot2 and 1 or 0.9)

			if isActive(slot0) then
				local slot3_2, slot4_2
				slot3_2 = nil

				slot3_2 = function(slot0, slot1_3)
					local slot2
					slot2 = getImageSprite(slot0)

					if slot2 then
						setImageSprite(slot1_3, slot2)
					end

					eachChild(slot0, function (slot0)
						slot3_2(slot0, slot1_3:Find(slot0.name))
					end)
				end

				slot4_2 = slot5_1.rtSimple
				slot4_2 = slot4_2:Find(slot2 and "active" or "gray")

				eachChild(slot0, function (slot0)
					slot3_2(slot4_2:Find(slot0.name), slot0)
				end)
			end
		end)
	end
end

slot0_0.updateMapWay = function(slot0_1)
	local slot1, slot5, slot8
	if slot0_1.exited or slot0_1.contextData.frozenMapUpdate then
		return
	end

	slot1 = PlayerPrefs.GetInt(string.format("crusing_%d_phase_display", slot0_1.activity.id), 0)
	slot5 = slot0_1.activity.id

	PlayerPrefs.SetInt(string.format("crusing_%d_phase_display", slot5), slot0_1.phase)

	for slot5, slot6_1 in ipairs(slot0_1.maps) do
		local slot7_1
		slot7_1 = GetComponent(slot6_1.rtIcon, typeof(Animator))

		if slot1 < slot0_1.phase then
			local slot9_1, slot10_1
			slot8 = slot0_1.PhaseFrame[slot1]
			slot9_1 = slot0_1.PhaseFrame[slot0_1.phase]
			slot7_1.speed = slot0_0.PlaySpeed

			slot7_1:Play("empty")
			slot7_1:Play("mix", 0, slot8 / slot0_1.AllFrameCount)

			if slot6_1.rtIcon:Find("model").childCount > 0 then
				SetAction(slot6_1.rtIcon:Find("model"):GetChild(0), "move")
			end

			slot10_1 = nil
			slot10_1 = LeanTween.delayedCall((slot9_1 - slot8) / slot0_0.FrameSpeed / slot0_0.PlaySpeed, System.Action(function ()
				slot7_1.speed = 0

				slot7_1:Play("empty")
				slot7_1:Play("mix", 0, slot9_1 / slot0_1.AllFrameCount)

				slot0_1.LTDic[slot10_1] = false

				if slot6_1.rtIcon:Find("model").childCount > 0 then
					SetAction(slot6_1.rtIcon:Find("model"):GetChild(0), "normal")
				end
			end)).uniqueId
			slot0_1.LTDic[slot10_1] = true
		else
			slot7_1.speed = 0

			slot7_1:Play("empty")
			slot7_1:Play("mix", 0, slot0_1.PhaseFrame[slot0_1.phase] / slot0_1.AllFrameCount)
		end
	end
end

slot0_0.buildPhaseAwardScrollPos = function(slot0)
	slot0.phasePos = {}

	for slot4 = 1, #slot0.awardList - 1 do
		table.insert(slot0.phasePos, slot0.comScroll:HeadIndexToValue(slot4 - 1))
	end
end

slot0_0.onScroll = function(slot0, slot1, slot2)
	slot3 = slot1.onValueChanged

	assert(slot2, "callback should exist")
	slot3:RemoveAllListeners()
	pg.DelegateInfo.Add(slot0, slot3)
	slot3:AddListener(slot2)
end

slot0_0.updateNextAward = function(slot0, slot1)
	local slot3, slot8
	if not slot0.phasePos then
		return
	end

	slot2 = slot0.phasePos[#slot0.phasePos] - 1
	slot3 = #slot0.awardList

	for slot7 = slot3 - 1, 1, -1 do
		slot8 = slot0.awardList[slot7]

		if slot0.phasePos[slot7] < slot1 + slot2 or slot8.pt <= slot0.pt then
			break
		elseif slot8.isImportent then
			slot3 = slot7
		end
	end

	if slot0.nextAward ~= slot3 then
		slot0.nextAward = slot3

		slot0:updateAwardInfo(slot0.rtNextAward, slot0.awardList[slot3])
	end
end

slot0_0.checkLimitMax = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot0.player

	for slot6, slot7 in ipairs(slot1) do
		if slot7.type == DROP_TYPE_RESOURCE then
			if slot7.id == 1 then
				if slot2:GoldMax(slot7.count) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))

					return true
				end
			elseif slot7.id == 2 and slot2:OilMax(slot7.count) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title"))

				return true
			end
		elseif slot7.type == DROP_TYPE_ITEM then
			slot8 = Item.getConfigData(slot7.id)

			if slot8.type == Item.EXP_BOOK_TYPE and slot8.max_num < getProxy(BagProxy):getItemCountById(slot7.id) + slot7.count then
				return true
			end
		end
	end

	return false
end

slot0_0.openBuyPanel = function(slot0_1)
	local slot3, slot4, slot5, slot7, slot2_1
	slot2_1 = Goods.Create({
		shop_id = slot0_1:getPassID()
	}, Goods.TYPE_CHARGE)
	slot3 = slot2_1:getConfig("tag")
	slot4 = slot2_1:GetExtraServiceItem()
	slot5 = slot2_1:GetExtraDrop()
	slot7 = nil
	slot7 = i18n("battlepass_pay_tip")

	slot0_1:emit(CrusingMediator.EVENT_GO_CHARGE, {
		isChargeType = true,
		commodity = slot2_1,
		infoTip = slot2_1:GetInfoTip(),
		icon = "chargeicon/" .. slot2_1:getConfig("picture"),
		name = slot2_1:getConfig("name_display"),
		tipExtra = slot7,
		extraItems = slot4,
		price = slot2_1:getConfig("money"),
		isLocalPrice = slot2_1:IsLocalPrice(),
		tagType = slot3,
		isMonthCard = slot2_1:isMonthCard(),
		tipBonus = nil,
		bonusItem = nil,
		extraDrop = slot5,
		descExtra = slot2_1:getConfig("descrip_extra"),
		onYes = function ()
			if ChargeConst.isNeedSetBirth() then
				slot0_1:emit(CrusingMediator.EVENT_OPEN_BIRTHDAY)
			else
				pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
					shopId = slot2_1.id
				})
			end
		end
	})
end

slot0_0.getPassID = function(slot0)
	local slot2, slot8
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot2 and not slot2:isEnd() then
		for slot6, slot7 in ipairs(pg.pay_data_display.all) do
			slot8 = pg.pay_data_display[slot7]

			if slot8.sub_display and type(slot8.sub_display) == "table" and slot8.sub_display[1] == slot2.id then
				return slot7
			end
		end
	end
end

slot0_0.OnChargeSuccess = function(slot0, slot1)
	slot0.chargeTipWindow:ExecuteAction("Show", slot1)
end

return slot0_0
