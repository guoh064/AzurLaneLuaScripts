slot0 = class("CommanderBoxCard")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._parent = slot1
	slot0._tf = slot2
	slot0._go = go(slot2)
	slot0.startingTF = slot0._tf:Find("ongoing")
	slot0.idleTF = slot0._tf:Find("idle")
	slot0.waitTF = slot0._tf:Find("wait")
	slot0.timerTxt = slot0.startingTF:Find("time/Text"):GetComponent(typeof(Text))
	slot0.slider = slot0.startingTF:Find("slider/bar")
	slot0.boxParent = slot0._tf:Find("char")
	slot0.titleStarting = slot0.startingTF:Find("title_starting")
	slot0.titleFinish = slot0.startingTF:Find("title_finish")
	slot0.quicklyTool = slot0.startingTF:Find("quickly_tool")
end

slot0.Update = function(slot0_1, slot1_1)
	local slot2, slot5
	slot0_1.boxVO = slot1_1
	slot2 = slot1_1:getState()

	slot0_1:removeTimer()
	slot0_1:removeWaitingTimer()
	removeOnButton(slot0_1._tf)

	if slot2 == CommanderBox.STATE_EMPTY then
		-- Nothing
	elseif slot2 == CommanderBox.STATE_WAITING then
		slot0_1.waitTimer = Timer.New(function ()
			slot0_1:removeWaitingTimer()
			slot0_1:Update(slot1_1)
			slot0_1._parent:updateCntLabel()
		end, slot1_1.beginTime - pg.TimeMgr.GetInstance():GetServerTime(), 1)

		slot0_1.waitTimer:Start()
	elseif slot2 == CommanderBox.STATE_STARTING then
		local slot3_1, slot4_1
		slot3_1 = slot1_1:getFinishTime()
		slot4_1 = slot3_1 - slot1_1.beginTime
		slot0_1.timer = Timer.New(function ()
			local slot1
			slot1 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot1 <= 0 then
				slot0_1:removeTimer()
				slot0_1:Update(slot1_1)
			else
				slot0_1.timerTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)

				setFillAmount(slot0_1.slider, 1 - slot1 / slot4_1)
			end
		end, 1, -1)
		slot5 = slot0_1.timer

		slot5:Start()
		slot0_1.timer.func()
		onButton(slot0_1._parent, slot0_1.quicklyTool, function ()
			slot0_1._parent:emit(CommanderCatScene.EVENT_QUICKLY_TOOL, slot1_1.id)
		end, SFX_PANEL)
	elseif slot2 == CommanderBox.STATE_FINISHED then
		slot0_1.timerTxt.text = "COMPLETE"

		setFillAmount(slot0_1.slider, 1)
		onButton(slot0_1._parent, slot0_1._tf, function ()
			if getProxy(PlayerProxy):getData().commanderBagMax <= getProxy(CommanderProxy):getCommanderCnt() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_capcity_is_max"))

				return
			end

			slot0_1._parent:emit(CommanderCatMediator.GET, slot1_1.id)
		end, SFX_PANEL)
	end

	setActive(slot0_1.quicklyTool, slot2 == CommanderBox.STATE_STARTING and not LOCK_CATTERY)
	setActive(slot0_1.titleStarting, slot2 == CommanderBox.STATE_STARTING)
	setActive(slot0_1.titleFinish, slot2 == CommanderBox.STATE_FINISHED)
	setActive(slot0_1.startingTF, slot2 == CommanderBox.STATE_STARTING or slot2 == CommanderBox.STATE_FINISHED)
	setActive(slot0_1.idleTF, slot2 == CommanderBox.STATE_EMPTY)
	setActive(slot0_1.waitTF, slot2 == CommanderBox.STATE_WAITING)
	slot0_1:loadBox(slot1_1:getPrefab(), slot0_1.boxParent)
end

slot1 = true

slot0.playAnim = function(slot0_1, slot1_1)
	local slot4
	slot4 = slot0_1.boxVO

	slot0_1:loadBox(slot4:getFetchPrefab(), slot0_1.boxParent, function (slot0_2)
		slot0_1.spineAnimUI = slot0_2

		slot0_2:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				slot0_2:SetActionCallBack(nil)
				slot1_1()
			end
		end)
	end)
end

slot0.loadBox = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot5
	if not slot1 then
		slot0_1:returnChar()
	else
		local slot4_1
		if slot0_1.prefabName == slot1 then
			return
		end

		slot0_1:returnChar()

		slot0_1.prefabName = slot1
		slot4_1 = slot1
		slot5 = PoolMgr.GetInstance()

		slot5:GetSpineChar(slot4_1, true, function (slot0)
			local slot1
			if slot0_1.exited or slot4_1 ~= slot0_1.prefabName then
				PoolMgr.GetInstance():ReturnSpineChar(slot4_1, slot0)

				return
			end

			slot0_1.modelTf = tf(slot0)
			slot0_1.modelTf.localScale = Vector3(0.7, 0.7, 1)
			slot0_1.modelTf.localPosition = Vector3(0, -123, 0)

			pg.ViewUtils.SetLayer(slot0_1.modelTf, Layer.UI)
			setParent(slot0_1.modelTf, slot2_1)

			slot1 = slot0:GetComponent("SpineAnimUI")

			slot1:SetAction("normal", 0)

			if slot3_1 then
				slot3_1(slot1)
			end
		end)
	end
end

slot0.removeTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.removeWaitingTimer = function(slot0)
	if slot0.waitTimer then
		slot0.waitTimer:Stop()

		slot0.waitTimer = nil
	end
end

slot0.returnChar = function(slot0)
	if slot0.modelTf and slot0.prefabName then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefabName, slot0.modelTf.gameObject)

		slot0.modelTf = nil
		slot0.prefabName = nil
	end
end

slot0.Clear = function(slot0)
	slot0:removeTimer()
	slot0:removeWaitingTimer()
	removeOnButton(slot0._tf)

	slot0.boxVO = nil
end

slot0.Destroy = function(slot0)
	slot0:returnChar()

	if slot0._loader then
		pg.AutoLoaderMgr.GetInstance():ReleaseAutoLoader(tostring(slot0._loader))

		slot0._loader = nil
	end

	slot0:Clear()

	slot0.exited = true
	slot0.boxVO = nil
	slot0.loading = nil
end

return slot0
