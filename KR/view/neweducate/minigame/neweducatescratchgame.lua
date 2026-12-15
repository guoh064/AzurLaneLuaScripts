local slot0_0
slot0_0 = class("NewEducateScratchGame", import("view.base.BaseSubView"))
slot0_0.HAND_MOVE_TIME = 1

slot0_0.getUIName = function(slot0)
	return "NewEducateScratchGame"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot1 = slot1:Find("panel/card/rawImage")
	slot0_1.scratchCom = slot1:GetComponent(typeof(UIScratch))
	slot1 = slot0_1._tf
	slot0_1.resultTF = slot1:Find("panel/card/result")
	slot1 = slot0_1._tf
	slot0_1.handTF = slot1:Find("panel/hand")
	slot1 = slot0_1._tf
	slot0_1.sureBtn = slot1:Find("panel/sure")
	slot1 = slot0_1._tf
	slot0_1.resultEffectTF = slot1:Find("bg/VX_get")

	setActive(slot0_1.resultEffectTF, false)

	slot1 = slot0_1._tf
	slot0_1.animDft = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animDft

	slot1:SetEndEvent(function (slot0)
		slot0_1:_Hide()
	end)
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.child2_scratch_minigame_help.tip
		})
	end, SFX_PANEL)

	slot0_1.scratchCom.onUpdateErase = function(slot0)
		slot0_1.progress = tonumber(string.format("%.2f", slot0))

		slot0_1:UpdateProgress()

		if isActive(slot0_1.handTF) then
			slot0_1:ResetHand()
		end
	end

	slot0_1.scratchCom.onFinishErase = function()
		slot0_1:EndGame()
	end
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.id = slot1
	slot0.configData = pg.child2_minigame[slot0.id].config_data
	slot0.finishScore = slot0.configData.finish_score
	slot0.onHide = slot2

	slot0:StartGame()
	slot0:BlurPanel(slot0._tf, {
		groupDelta = 3
	})
end

slot0_0.ResetGame = function(slot0)
	local slot1_1
	slot0.score = 0
	slot0.progress = 0

	slot0:UpdateProgress()
	slot0.scratchCom:ResetErase()

	slot1_1 = math.random(3)

	eachChild(slot0.resultTF, function (slot0)
		setActive(slot0, tonumber(slot0.name) == slot1_1)
	end)
	setActive(slot0.sureBtn, false)
	setActive(slot0.resultEffectTF, false)
	slot0:ResetHand()
end

slot0_0.ResetHand = function(slot0)
	slot0:cleanManagedTween()
	setLocalPosition(slot0.handTF, {
		x = 318
	})
	setActive(slot0.handTF, false)
end

slot0_0.StartGame = function(slot0)
	slot0:ResetGame()
	setActive(slot0.handTF, true)
	slot0:managedTween(LeanTween.moveX, nil, slot0.handTF, -220, slot0_0.HAND_MOVE_TIME):setLoopPingPong()
end

slot0_0.UpdateProgress = function(slot0)
end

slot0_0.EndGame = function(slot0)
	slot0.score = slot0.scratchCom.finishPercent <= slot0.progress and slot0.finishScore or 0
	slot0.progress = 1

	slot0:UpdateProgress()
	setActive(slot0.sureBtn, true)
	setActive(slot0.resultEffectTF, true)
end

slot0_0._Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.onHide(slot0.score))

	slot0.onHide = nil
end

slot0_0.Hide = function(slot0)
	quickPlayAnimation(slot0._tf, "anim_NewEducateScratchGame_out")
end

slot0_0.OnDestroy = function(slot0)
	slot0.animDft:SetEndEvent(nil)
end

return slot0_0
