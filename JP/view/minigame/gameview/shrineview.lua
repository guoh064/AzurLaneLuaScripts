local slot0_0
slot0_0 = class("ShrineView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "Shrine"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0.spineAnim:SetAction("normal", 0)
	slot0:updateView()
	slot0:updateBuff()
	slot0:updateWitchImg()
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
			slot0:updateWitchImg()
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
			slot0:updateWitchImg()
		elseif slot4 == 3 then
			slot5 = getProxy(PlayerProxy):getData()

			slot5:consume({
				gold = slot0:GetMGData():getConfig("config_data")[1]
			})
			getProxy(PlayerProxy):updatePlayer(slot5)
			slot0:playAnime(i18n("tips_shrine_nobuff"))
			slot0:updateView()
			slot0:updateWitchImg()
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

	slot0.spineAnim = nil

	if slot0._buffTextTimer then
		slot0._buffTextTimer:Stop()
	end

	if slot0._buffTimeCountDownTimer then
		slot0._buffTimeCountDownTimer:Stop()
	end

	if slot0.ringSE then
		slot0.ringSE:Stop(true)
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

	slot0_1.shrineBuffView = ShrineBuffView.New(slot0_1._tf.parent, slot0_1.event, {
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
			setActive(slot0_1.cloudTF, true)
			setActive(slot0_1.witchImg, slot0_1.activityWitch)
		end
	})
	slot0_1.shrineResultView = ShrineResultView.New(slot0_1._tf, slot0_1.event)
end

slot0_0.findUI = function(slot0)
	slot0.noAdaptPanel = slot0._tf:Find("noAdaptPanel")
	slot0.buffTF = slot0.noAdaptPanel:Find("Buff")
	slot0.buffImg = slot0.buffTF:Find("BuffTypeImg")
	slot0.buffEffectAni = GetComponent(slot0.buffImg, "Animator")
	slot0.buffText = slot0.buffTF:Find("BuffText")
	slot0.buffDftAniEvent = GetComponent(slot0.buffImg, "DftAniEvent")
	slot0.bgImg = slot0._tf:Find("BGImg"):GetComponent(typeof(Image))
	slot0.bgImg.color = Color.New(1, 1, 1)
	slot0.cloudTF = slot0._tf:Find("BG/cloud")
	slot1 = slot0.noAdaptPanel:Find("Top")
	slot0.topTF = slot1
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot0.timesText = slot1:Find("Times/Text")
	slot0.goldText = slot1:Find("Gold/Text")
	slot2 = slot0._tf:Find("Main")
	slot0.witchImg = slot2:Find("Witch")
	slot0.rope = slot2:Find("Rope")
	slot0.spineAnim = GetComponent(slot0.rope, "SpineAnimUI")
	slot0.press = GetComponent(slot0.rope, "EventTriggerListener")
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
			helps = pg.gametip.help_newyear_shrine.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rope, function ()
		slot0_1.bgImg.color = Color.New(0, 0, 0)

		setActive(slot0_1.noAdaptPanel, false)
		setActive(slot0_1.cloudTF, false)
		setActive(slot0_1.witchImg, false)
		slot0_1.shrineBuffView:Reset()
		slot0_1.shrineBuffView:Load()
	end)
	onButton(slot0_1, slot0_1.buffImg, function ()
		slot0_1:updateBuffDesc()
	end, SFX_PANEL)

	slot1 = slot0_1.buffDftAniEvent

	slot1:SetStartEvent(function ()
		setButtonEnabled(slot0_1.rope, false)
	end)

	slot1 = slot0_1.buffDftAniEvent

	slot1:SetEndEvent(function ()
		setButtonEnabled(slot0_1.rope, true)
	end)
end

slot0_0.playAnime = function(slot0_1, slot1_1, slot2_1)
	local slot3
	setButtonEnabled(slot0_1.rope, false)

	slot0_1.ringSE = pg.CriMgr.GetInstance():PlaySE_V3("ui-shensheling")

	if slot0_1.spineAnim then
		slot3 = slot0_1.spineAnim

		slot3:SetAction("action", 0)

		slot3 = slot0_1.spineAnim

		slot3:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				slot0_1.spineAnim:SetActionCallBack(nil)

				if slot0_1.ringSE then
					slot0_1.ringSE:Stop(true)
				end

				slot0_1.shrineResultView:Reset()
				slot0_1.shrineResultView:Load()
				slot0_1.shrineResultView:ActionInvoke("updateView", slot1_1, slot2_1)
				slot0_1.shrineResultView:ActionInvoke("setCloseFunc", function ()
					if slot2_1 then
						slot0_1:updateBuff()

						slot0_1.buffEffectAni.enabled = true
					end

					setButtonEnabled(slot0_1.rope, true)
				end)
				slot0_1.spineAnim:SetAction("normal", 0)
			end
		end)
	end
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
		setImageSprite(slot0.buffImg, GetSpriteFromAtlas("ui/shrineui_atlas", "buff_type_" .. slot1))
		setActive(slot0.buffImg, true)
	else
		slot3 = slot0:GetMGData():getConfig("config_data")[2]
		slot4 = nil

		for slot8, slot9 in ipairs(getProxy(PlayerProxy):getData().buff_list) do
			slot4 = table.indexof(slot3, slot9.id, 1)

			if slot4 then
				if pg.TimeMgr.GetInstance():GetServerTime() < slot9.timestamp then
					setImageSprite(slot0.buffImg, GetSpriteFromAtlas("ui/shrineui_atlas", "buff_type_" .. slot4))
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

slot0_0.updateWitchImg = function(slot0)
	slot0.activityWitch = false

	if not slot0:isInitedMiniGameData() then
		return
	end

	if slot0:GetMGData():getConfig("simple_config_data").target <= slot0:GetMGData():GetRuntimeData("serverGold") then
		slot0.activityWitch = true

		setActive(slot0.witchImg, true)
	end
end

slot0_0.isInitedMiniGameData = function(slot0)
	if not slot0:GetMGData():GetRuntimeData("isInited") then
		return false
	else
		return true
	end
end

return slot0_0
