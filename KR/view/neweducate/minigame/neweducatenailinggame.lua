local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
slot0_0 = class("NewEducateNailingGame", import("view.base.BaseSubView"))
slot1_0 = 125
slot2_0 = -25
slot3_0 = -115
slot4_0 = 400
slot5_0 = {
	-450,
	450
}
slot6_0 = 9
slot7_0 = 100
slot8_0 = 30
slot9_0 = 35
slot10_0 = {
	NORMAL = 1,
	INVALID = 2
}
slot11_0 = {
	NORMAL = 1,
	INSERTION = 2
}

slot0_0.getUIName = function(slot0)
	return "NewEducateNailingGame"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.meunUI = slot1:Find("box/menu")
	slot1 = slot0_1._tf
	slot0_1.countUI = slot1:Find("box/count")
	slot2 = slot0_1.countUI

	setText(slot2:Find("tip/Text"), i18n("child2_nailing_game_tip"))

	slot1 = slot0_1.countUI
	slot1 = slot1:Find("count")
	slot0_1.countdownDft = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1._tf
	slot0_1.gameUI = slot1:Find("box/game")
	slot1 = slot0_1.gameUI
	slot1 = slot1:Find("score/value")
	slot0_1.scoreTextCom = slot1:GetComponent(typeof(Text))
	slot2 = slot0_1.gameUI

	setText(slot2:Find("score/Text"), i18n("child2_nailing_game_score"))

	slot1 = slot0_1.gameUI
	slot1 = slot1:Find("count/value")
	slot0_1.countTextCom = slot1:GetComponent(typeof(Text))
	slot2 = slot0_1.gameUI

	setText(slot2:Find("count/Text"), i18n("child2_nailing_game_count"))

	slot1 = slot0_1.gameUI
	slot0_1.charSDTF = slot1:Find("dailog/char")
	slot1 = slot0_1.gameUI
	slot0_1.hammerTF = slot1:Find("hammer")
	slot1 = slot0_1.hammerTF
	slot0_1.hammerAnimUI = slot1:GetComponent(typeof(SpineAnimUI))
	slot1 = slot0_1.gameUI
	slot0_1.nailContainer = slot1:Find("nail_container")
	slot1 = slot0_1.gameUI
	slot0_1.noramlNailTpl = slot1:Find("tpls/nail_normal")
	slot1 = slot0_1.gameUI
	slot0_1.invalidNailTpl = slot1:Find("tpls/nail_invalid")
	slot1 = slot0_1._tf
	slot0_1.resultUI = slot1:Find("box/result")
	slot1 = slot0_1.resultUI
	slot1 = slot1:Find("score/Text")
	slot0_1.resultScoreTextCom = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.resultEffectTF = slot1:Find("box/VX_get")

	setActive(slot0_1.resultEffectTF, false)

	slot1 = slot0_1._tf
	slot0_1.animDft = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animDft

	slot1:SetEndEvent(function (slot0)
		slot0_1:_Hide()
	end)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1.countdownDft

	slot1:SetEndEvent(function (slot0)
		slot0_1:StartGame()
	end)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("box/menu/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.child2_nailing_minigame_help.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1.meunUI

	onButton(slot0_1, slot3:Find("start"), function ()
		slot0_1:StartCountDown()
	end, SFX_PANEL)

	slot3 = slot0_1.gameUI

	onButton(slot0_1, slot3:Find("knock"), function ()
		slot0_1:Knock()
	end, SFX_PANEL)

	slot3 = slot0_1.resultUI

	onButton(slot0_1, slot3:Find("sure"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.id = slot1
	slot0.onHide = slot2
	slot0.configData = pg.child2_minigame[slot0.id].config_data
	slot0.totalCnt = slot0.configData.count
	slot0.speed = slot0.configData.hammer_spd
	slot0.normalCnt = slot0.configData.nail_count
	slot0.invalidCnt = slot0.configData.red_nail_count
	slot0.normalScore = slot0.configData.nail_score
	slot0.invalidScore = slot0.configData.red_nail_score
	slot0.slotList = {}

	for slot6 = 1, slot6_0 do
		table.insert(slot0.slotList, slot6)
	end

	slot0:LoadCharSD()
	slot0:BlurPanel(slot0._tf, {
		groupDelta = 3
	})
end

slot0_0.LoadCharSD = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = getProxy(NewEducateProxy)
	slot1_1 = slot1_1:GetCurChar()
	slot1_1 = slot1_1:getConfig("spine_char").minigame_face
	slot2 = slot0_1._loader
	slot0_1.requestChar = slot2:GetSpineChar(slot1_1, true, function (slot0)
		slot0_1.charName = slot1_1
		slot0_1.charModel = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("normal", 0)
		setParent(slot0, slot0_1.charSDTF)
	end)
end

slot0_0.ResetGame = function(slot0)
	slot0.isKnocking = false
	slot0.score = 0

	slot0:UpdateScore()

	slot0.remainCnt = slot0.totalCnt

	slot0:UpdateRemainCnt()
	setActive(slot0.meunUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.resultUI, false)
	setActive(slot0.gameUI, true)
	setActive(slot0.resultEffectTF, false)
	slot0:ResetHammer()
end

slot0_0.StartCountDown = function(slot0)
	setActive(slot0.meunUI, false)
	setActive(slot0.countUI, true)
	quickPlayAnimator(slot0.countUI:Find("count"), "countdown")
end

slot0_0.StartGame = function(slot0)
	slot0:ResetGame()
	slot0:RandomNails()
	slot0:MoveHammer()
end

slot0_0.RandomNails = function(slot0)
	local slot5, slot7, slot9
	removeAllChildren(slot0.nailContainer)

	slot0.nails = {}

	shuffle(slot0.slotList)

	for slot4 = 1, slot0.normalCnt + slot0.invalidCnt do
		slot5 = slot4 <= slot0.normalCnt and slot10_0.NORMAL
		slot5 = slot5 or slot10_0.INVALID
		slot7 = cloneTplTo(slot5 == slot10_0.NORMAL and slot0.noramlNailTpl or slot0.invalidNailTpl, slot0.nailContainer)
		slot9 = {
			y = 0,
			x = (slot0.slotList[slot4] - 1) * slot7_0 + slot5_0[1] + math.random(0, slot8_0)
		}

		setLocalPosition(slot7, slot9)

		slot0.nails[slot7] = {
			type = slot5,
			pos = slot9,
			state = slot11_0.NORMAL
		}
	end
end

slot0_0.ResetHammer = function(slot0)
	setLocalPosition(slot0.hammerTF, {
		x = slot5_0[1],
		y = slot1_0
	})
end

slot0_0.MoveHammer = function(slot0)
	slot0.swayTweenId = LeanTween.moveX(slot0.hammerTF, slot5_0[2], (slot5_0[2] - slot5_0[1]) / slot0.speed):setLoopPingPong(0).uniqueId
end

slot0_0.PauseSway = function(slot0)
	if LeanTween.isTweening(slot0.swayTweenId) then
		LeanTween.pause(slot0.swayTweenId)
	end
end

slot0_0.ResumeSway = function(slot0)
	if LeanTween.isTweening(slot0.swayTweenId) then
		LeanTween.resume(slot0.swayTweenId)
	end
end

slot0_0.Knock = function(slot0_1)
	local slot2, slot1_1, slot3_1
	if slot0_1.isKnocking then
		return
	end

	slot0_1.isKnocking = true

	slot0_1:PauseSway()

	slot0_1.remainCnt = slot0_1.remainCnt - 1

	slot0_1:UpdateRemainCnt()

	slot1_1 = slot0_1:GetHitNailTF()
	slot2 = slot0_1.nails[slot1_1]
	slot3_1 = slot2 and slot2.state == slot11_0.NORMAL

	seriesAsync({
		function (slot0)
			slot0_1:DownHammer(slot3_1, slot0)
		end,
		function (slot0)
			slot0_1:CheckHit(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpHammer(slot0)
		end
	}, function ()
		slot0_1:CheckGameOver()

		slot0_1.isKnocking = false
	end)
end

slot0_0.GetHitNailTF = function(slot0)
	local slot1, slot7
	slot1 = slot0.hammerTF.localPosition.x

	for slot5, slot6 in pairs(slot0.nails) do
		slot7 = slot5.localPosition.x

		if slot1 >= slot7 - slot9_0 and slot1 <= slot7 + slot9_0 then
			return slot5
		end
	end

	return nil
end

slot0_0.DownHammer = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1 and slot2_0
	slot3 = slot3 or slot3_0
	slot0.downTweenId = LeanTween.moveY(slot0.hammerTF, slot3, (slot3 - slot1_0) / slot4_0):setOnComplete(System.Action(slot2)).uniqueId

	slot0.hammerAnimUI:GetAnimationState():SetAnimation(0, "normal", false)
end

slot0_0.CheckHit = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.nails[slot1]

	if slot3 and slot3.state == slot11_0.NORMAL then
		if slot3.type == slot10_0.NORMAL then
			slot3.state = slot11_0.INSERTION
			slot0.score = slot0.score + slot0.normalScore

			setActive(slot1:Find("insertion"), true)
			setActive(slot1:Find("normal"), false)
		else
			slot0.score = math.max(slot0.score + slot0.invalidScore, 0)
		end

		slot0:UpdateScore()
	end

	slot2()
end

slot0_0.UpHammer = function(slot0, slot1)
	slot0.upTweenId = LeanTween.moveY(slot0.hammerTF, slot1_0, (slot1_0 - slot0.hammerTF.localPosition.y) / slot4_0):setOnComplete(System.Action(slot1)).uniqueId
end

slot0_0.CheckGameOver = function(slot0)
	if slot0.remainCnt == 0 then
		slot0:EndGame()
	else
		slot0:ResumeSway()
	end
end

slot0_0.UpdateScore = function(slot0)
	slot0.resultScoreTextCom.text = i18n("child2_nailing_game_result") .. slot0.score
	slot0.scoreTextCom.text = slot0.score
end

slot0_0.UpdateRemainCnt = function(slot0)
	slot0.countTextCom.text = slot0.remainCnt
end

slot0_0.EndGame = function(slot0)
	setActive(slot0.gameUI, false)
	setActive(slot0.resultUI, true)
	setActive(slot0.resultEffectTF, true)
end

slot0_0._Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.onHide(slot0.score))

	slot0.onHide = nil

	if LeanTween.isTweening(slot0.swayTweenId) then
		LeanTween.cancel(slot0.swayTweenId)
	end

	slot0.swayTweenId = nil

	if LeanTween.isTweening(slot0.upTweenId) then
		LeanTween.cancel(slot0.upTweenId)
	end

	slot0.upTweenId = nil

	if LeanTween.isTweening(slot0.downTweenId) then
		LeanTween.cancel(slot0.downTweenId)
	end

	slot0.downTweenId = nil

	if slot0.requestChar then
		slot0._loader:CancelRequest(slot0.requestChar)

		slot0.requestChar = nil
	end

	if slot0.charName and slot0.charModel then
		slot0.charName = nil
		slot0.charModel = nil
	end
end

slot0_0.Hide = function(slot0)
	quickPlayAnimation(slot0._tf, "anim_NewEducateNailingGame_out")
end

slot0_0.OnDestroy = function(slot0)
	slot0.animDft:SetEndEvent(nil)
	slot0.countdownDft:SetEndEvent(nil)
	slot0.hammerAnimUI:SetActionCallBack(nil)
end

return slot0_0
