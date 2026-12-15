local slot0_0
slot0_0 = class("BgStoryPlayer", import(".DialogueStoryPlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.subImage = slot0.bgPanel:Find("sub"):GetComponent(typeof(Image))

	setActive(slot0.subImage.gameObject, false)

	slot0.bgRecord = nil
end

slot0_0.Reset = function(slot0, slot1, slot2, slot3)
	slot0_0.super.super.Reset(slot0, slot1, slot2, slot3)
	setActive(slot0.bgPanel, true)
	setActive(slot0.subImage.gameObject, false)
	setActive(slot0.actorPanel, false)
	slot0:RecyclePainting({
		"actorLeft",
		"actorMiddle",
		"actorRgiht"
	})
end

slot0_0.OnBgUpdate = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetBgName()

	if slot0.bgRecord ~= slot2 then
		slot0.bgRecord = slot2

		slot0:TweenValueForcanvasGroup(slot0.bgPanelCg, 0, 1, slot1:GetFadeSpeed(), 0, nil)
	end
end

slot0_0.UpdateBg = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:GetSubBg()

	if slot2 then
		setActive(slot0.subImage.gameObject, true)

		slot3 = slot0:GetBg(slot2)

		if slot3 then
			slot0.subImage.sprite = slot3

			originalPrint("story sub bg load : " .. tostring(slot2))
		else
			warning("story sub bg load faild : " .. tostring(slot2))
		end
	else
		setActive(slot0.subImage.gameObject, false)
	end

	if not slot1:GetBgName() then
		return
	end

	slot0_0.super.UpdateBg(slot0, slot1)
end

slot0_0.OnInit = function(slot0, slot1, slot2, slot3)
	if slot1:ShouldBlackScreen() then
		setActive(slot0.curtain, true)
		slot0.curtain:SetAsLastSibling()
		slot3()
	else
		slot0_0.super.OnInit(slot0, slot1, slot2, slot3)
	end
end

slot0_0.OnEnter = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	if slot1_1:ShouldBlackScreen() then
		slot0_1:DelayCall(slot1_1:ShouldBlackScreen(), function ()
			setActive(slot0_1.curtain, true)
			slot0_1.curtain:SetAsFirstSibling()
			assert(not slot1_1:ExistOption())
			slot3_1()
			triggerButton(slot0_1._go)
		end)
	else
		slot4 = slot1_1:GetUnscaleDelay()

		if slot0_1.autoNext then
			slot4 = slot4 - slot0_1.script:GetTriggerDelayTime()
		end

		slot0_1:UnscaleDelayCall(slot4, function ()
			slot0_0.super.OnEnter(slot0_1, slot1_1, slot2_1, slot3_1)
		end)
	end
end

slot0_0.GetSideTF = function(slot0, slot1)
	slot2, slot3, slot4, slot5 = nil

	if DialogueStep.SIDE_LEFT == slot1 then
		slot5 = nil
		slot4 = slot0.nameLeftTxt
		slot3 = slot0.nameLeft
		slot2 = nil
	elseif DialogueStep.SIDE_RIGHT == slot1 then
		slot5 = nil
		slot4 = slot0.nameRightTxt
		slot3 = slot0.nameRight
		slot2 = nil
	elseif DialogueStep.SIDE_MIDDLE == slot1 then
		slot5 = nil
		slot4 = slot0.nameLeftTxt
		slot3 = slot0.nameLeft
		slot2 = nil
	end

	return slot2, slot3, slot4, slot5
end

slot0_0.Clear = function(slot0, slot1)
	slot0.bgs = {}
	slot0.goCG.alpha = 1
	slot0.callback = nil
	slot0.autoNext = nil
	slot0.script = nil
	slot0.subImage.sprite = nil

	slot0:OnClear()

	if slot1 then
		slot1()
	end

	pg.DelegateInfo.New(slot0)
end

slot0_0.StoryEnd = function(slot0)
	slot0_0.super.StoryEnd(slot0)

	slot0.bgRecord = nil
	slot0.bgImage.sprite = nil
end

return slot0_0
