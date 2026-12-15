local slot0_0
slot0_0 = class("NewYearShrineView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "NewYearShrine"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0:updateView()
	slot0:updateBuff()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.shrineBuffView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineBuffView:Destroy()
	elseif slot0.shrineResultView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineResultView:Destroy()
	else
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	local slot2, slot4, slot6
	slot2 = slot1.argList
	slot4 = slot2[2]

	if slot2[1] == slot0.miniGameId then
		if slot4 == 1 then
			slot0:updateView()
		elseif slot4 == 2 then
			slot5 = getProxy(PlayerProxy):getData()

			slot5:consume({
				gold = slot0:GetMGData():getConfig("config_data")[1]
			})
			getProxy(PlayerProxy):updatePlayer(slot5)

			slot6 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SHRINE)

			if slot6 and not slot6:isEnd() then
				slot6.data2 = slot6.data2 + 1

				getProxy(ActivityProxy):updateActivity(slot6)
			end

			slot7 = slot2[3]
			slot8 = pg.benefit_buff_template[slot7].name

			slot0:playAnime(i18n("tips_shrine_buff"), table.indexof(slot0:GetMGData():getConfig("config_data")[2], slot7, 1))
			slot0:updateView()
		elseif slot4 == 3 then
			slot5 = getProxy(PlayerProxy):getData()

			slot5:consume({
				gold = slot0:GetMGData():getConfig("config_data")[1]
			})
			getProxy(PlayerProxy):updatePlayer(slot5)
			slot0:playAnime(i18n("tips_shrine_nobuff"))
			slot0:updateView()
		end
	end
end

slot0_0.OnModifyMiniGameDataDone = function(slot0, slot1)
	slot0:updateView()
end

slot0_0.willExit = function(slot0)
	if slot0.shrineBuffView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineBuffView:Destroy()
	end

	if slot0.shrineResultView:CheckState(BaseSubView.STATES.INITED) then
		slot0.shrineResultView:Destroy()
	end

	if slot0._buffTextTimer then
		slot0._buffTextTimer:Stop()
	end

	if slot0._buffTimeCountDownTimer then
		slot0._buffTimeCountDownTimer:Stop()
	end

	if slot0.clockSE then
		slot0.clockSE:Stop(true)
	end
end

slot0_0.initData = function(slot0_1)
	local slot2
	slot0_1.miniGameId = slot0_1.contextData.miniGameId
	slot2 = getProxy(MiniGameProxy):GetHubByGameId(slot0_1.miniGameId)

	if not slot0_1:isInitedMiniGameData() then
		slot0_1:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
			slot0_1.miniGameId,
			1
		})
	end

	slot0_1.shrineBuffView = NewYearShrineBuffView.New(slot0_1._tf.parent, slot0_1.event, {
		onSelect = function (slot0)
			local slot4
			if getProxy(PlayerProxy):getData().gold < slot0_1:GetMGData():getConfig("config_data")[1] then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return
			end

			if slot0_1:GetMGData():GetRuntimeData("count") <= 0 then
				slot0_1:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
					slot0_1.miniGameId,
					3
				})
			else
				slot4 = slot0_1:GetMGData()

				slot0_1:SendOperator(MiniGameOPCommand.CMD_SPECIAL_GAME, {
					slot0_1.miniGameId,
					2,
					slot4:getConfig("config_data")[2][slot0]
				})
			end
		end,
		onClose = function ()
			slot0_1.buffEffectAni.enabled = false
			slot0_1.bgImg.color = Color.New(1, 1, 1)

			setActive(slot0_1.noAdaptPanel, true)
		end
	})
	slot0_1.shrineResultView = ShrineResultView.New(slot0_1._tf, slot0_1.event)
end

slot0_0.findUI = function(slot0)
	slot0.noAdaptPanel = slot0._tf:Find("noAdaptPanel")
	slot0.buffTF = slot0.noAdaptPanel:Find("Buff")
	slot0.buffRope = slot0.buffTF:Find("BuffRope")
	slot0.buffImg = slot0.buffTF:Find("BuffTypeImg")
	slot0.buffText = slot0.buffTF:Find("BuffText")
	slot0.buffEffectAni = GetComponent(slot0.buffImg, "Animator")
	slot0.buffDftAniEvent = GetComponent(slot0.buffImg, "DftAniEvent")
	slot0.bgImg = slot0._tf:Find("BGImg"):GetComponent(typeof(Image))
	slot0.bgImg.color = Color.New(1, 1, 1)
	slot1 = slot0.noAdaptPanel:Find("Top")
	slot0.topTF = slot1
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot0.timesText = slot1:Find("Times/Text")
	slot0.goldText = slot1:Find("Gold/Text")
	slot2 = slot0._tf:Find("Main")
	slot0.clockTF = slot2:Find("Clock")
	slot0.clockBtn = slot2:Find("ClockBtn")
	slot0.clockEffectAni = GetComponent(slot0.clockTF, "Animator")
	slot0.clockDftAniEvent = GetComponent(slot0.clockTF, "DftAniEvent")
end

slot0_0.addListener = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_xinnian2021__qiaozhong.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buffImg, function ()
		slot0_1:updateBuffDesc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clockBtn, function ()
		slot0_1.bgImg.color = Color.New(0, 0, 0)

		setActive(slot0_1.noAdaptPanel, false)
		slot0_1.shrineBuffView:Reset()
		slot0_1.shrineBuffView:Load()
	end, SFX_PANEL)

	slot1 = slot0_1.buffDftAniEvent

	slot1:SetStartEvent(function ()
		setButtonEnabled(slot0_1.clockBtn, false)
	end)

	slot1 = slot0_1.buffDftAniEvent

	slot1:SetEndEvent(function ()
		setButtonEnabled(slot0_1.clockBtn, true)
	end)
end

slot0_0.playAnime = function(slot0_1, slot1_1, slot2_1)
	slot0_1.clockSE = pg.CriMgr.GetInstance():PlaySE_V3("ui-zhongsheng")

	setButtonEnabled(slot0_1.clockBtn, false)
	slot0_1.clockDftAniEvent:SetEndEvent(function ()
		setButtonEnabled(slot0_1.clockBtn, true)

		if slot0_1.clockSE then
			slot0_1.clockSE:Stop(true)
		end

		slot0_1.shrineResultView:Reset()
		slot0_1.shrineResultView:Load()
		slot0_1.shrineResultView:ActionInvoke("updateView", slot1_1, slot2_1)
		slot0_1.shrineResultView:ActionInvoke("setCloseFunc", function ()
			if slot2_1 then
				slot0_1:updateBuff(slot2_1)

				slot0_1.buffEffectAni.enabled = true
			end
		end)
	end)

	slot0_1.clockEffectAni.enabled = true

	slot0_1.clockEffectAni:Play("ClockAni", -1, 0)
end

slot0_0.updateView = function(slot0)
	if not slot0:isInitedMiniGameData() then
		return
	end

	setText(slot0.timesText, slot0:GetMGData():GetRuntimeData("count"))
	setText(slot0.goldText, getProxy(PlayerProxy):getData().gold)
end

slot0_0.updateBuff = function(slot0, slot1)
	local slot4
	if slot1 then
		setImageSprite(slot0.buffImg, GetSpriteFromAtlas("ui/newyearshrineui_atlas", "buff_type_" .. slot1))
		setImageSprite(slot0.buffRope, GetSpriteFromAtlas("ui/newyearshrineui_atlas", "buff_rope_" .. slot1))
		setActive(slot0.buffImg, true)
	else
		slot3 = slot0:GetMGData():getConfig("config_data")[2]
		slot4 = nil

		for slot8, slot9 in ipairs(getProxy(PlayerProxy):getData().buff_list) do
			slot4 = table.indexof(slot3, slot9.id, 1)

			if slot4 then
				if pg.TimeMgr.GetInstance():GetServerTime() < slot9.timestamp then
					setImageSprite(slot0.buffImg, GetSpriteFromAtlas("ui/newyearshrineui_atlas", "buff_type_" .. slot4))
					setImageSprite(slot0.buffRope, GetSpriteFromAtlas("ui/newyearshrineui_atlas", "buff_rope_" .. slot4))
					setActive(slot0.buffImg, true)

					break
				end

				slot4 = nil

				break
			end
		end

		if not slot4 then
			setActive(slot0.buffImg, false)
		end
	end
end

slot0_0.updateBuffDesc = function(slot0_1)
	local slot1, slot2, slot5, slot6, slot3_1
	slot1 = nil
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	if slot2 and not slot2:isEnd() then
		slot3_1 = slot0_1:GetMGData():getConfig("config_data")[2]

		for slot8, slot9 in pairs(getProxy(PlayerProxy):getData().buff_list) do
			if table.contains(slot3_1, slot9.id) then
				slot1 = ActivityBuff.New(slot2.id, slot9.id, slot9.timestamp)

				break
			end
		end
	end

	if slot0_1._buffTimeCountDownTimer then
		slot0_1._buffTimeCountDownTimer:Stop()
	end

	if slot0_1._buffTextTimer then
		slot0_1._buffTextTimer:Stop()
	end

	slot3_1 = slot1:getConfig("desc")

	if slot1:getConfig("max_time") > 0 then
		slot5 = pg.TimeMgr.GetInstance():GetServerTime()
		slot6 = slot1.timestamp

		if slot6 then
			local slot7_1
			slot7_1 = slot6 - slot5

			setText(slot0_1.buffText:Find("Text"), string.gsub(slot3_1, "$" .. 1, pg.TimeMgr.GetInstance():DescCDTime(slot7_1)))

			slot0_1._buffTimeCountDownTimer = Timer.New(function ()
				if slot7_1 > 0 then
					slot7_1 = slot7_1 - 1

					setText(slot0_1.buffText:Find("Text"), string.gsub(slot3_1, "$" .. 1, pg.TimeMgr.GetInstance():DescCDTime(slot7_1)))
				else
					slot0_1._buffTimeCountDownTimer:Stop()
					setActive(slot0_1.buffText, false)
					setActive(slot0_1.buffImg, false)
				end
			end, 1, -1)

			setActive(slot0_1.buffText, true)
			slot0_1._buffTimeCountDownTimer:Start()
		end
	end

	slot0_1._buffTextTimer = Timer.New(function ()
		setActive(slot0_1.buffText, false)
		slot0_1._buffTimeCountDownTimer:Stop()
	end, 7, 1)

	slot0_1._buffTextTimer:Start()
end

slot0_0.isInitedMiniGameData = function(slot0)
	if not slot0:GetMGData():GetRuntimeData("isInited") then
		return false
	else
		return true
	end
end

slot0_0.IsNeedShowTipWithoutActivityFinalReward = function()
	local slot0, slot3, slot6
	slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.NEWYEAR_SNOWBALL_FIGHT)

	if not slot0 or slot0:isEnd() then
		return
	end

	slot1 = false
	slot3 = getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.NewYearShrineGameID)

	if slot3 then
		slot6 = "count"
		slot1 = (slot3:GetRuntimeData(slot6) or 0) > 0
	end

	slot4 = false
	slot5 = nil

	if slot3 then
		slot6 = getProxy(PlayerProxy):getData()
		slot7 = slot3:getConfig("config_data")[2]

		for slot11, slot12 in ipairs(slot6.buff_list) do
			if table.indexof(slot7, slot12.id, 1) then
				if slot12.timestamp < pg.TimeMgr.GetInstance():GetServerTime() then
					slot5 = nil
				end

				break
			end
		end
	end

	if slot5 then
		slot4 = true
	end

	return slot1 and not slot4
end

return slot0_0
