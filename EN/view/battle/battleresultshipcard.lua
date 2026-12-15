slot0 = class("BattleResultShipCard")

slot0.Ctor = function(slot0, slot1)
	slot0._expTF = slot1

	slot0:init()
end

slot0.init = function(slot0_1)
	local slot1
	slot0_1._expContent = findTF(slot0_1._expTF, "content")
	slot0_1._expInfo = findTF(slot0_1._expContent, "exp")
	slot0_1._nameTxt = findTF(slot0_1._expContent, "info/name_mask/name")
	slot0_1._intimacyUpFX = findTF(slot0_1._expContent, "heartsfly")
	slot0_1._intimacyDownFX = findTF(slot0_1._expContent, "heartsbroken")
	slot0_1._lvText = findTF(slot0_1._expContent, "dockyard/lv/Text")
	slot0_1._lvUp = findTF(slot0_1._expContent, "dockyard/lv_bg/levelUpLabel")
	slot0_1._lvFX = findTF(slot0_1._expContent, "dockyard/lv_bg/levelup")
	slot0_1._expText = findTF(slot0_1._expInfo, "exp_text")
	slot0_1._expProgress = findTF(slot0_1._expInfo, "exp_progress")
	slot1 = slot0_1._expProgress
	slot0_1._expImage = slot1:GetComponent(typeof(Image))
	slot0_1._expBuff = findTF(slot0_1._expInfo, "exp_buff_mask/exp_buff")
	slot1 = slot0_1._expTF
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetTriggerEvent(function (slot0)
		slot0_1:expAnimation()
	end)
	SetActive(slot0_1._expTF, false)
end

slot0.SetShipVO = function(slot0, slot1, slot2, slot3, slot4)
	flushShipCard(slot0._expTF, slot1)

	slot0._oldShipVO = slot1
	slot0._newShipVO = slot2
	slot0._isMVP = slot3
	slot0._buffName = slot4

	slot0:setShipInfo()
end

slot0.RegisterPreEXPTF = function(slot0_1, slot1)
	local slot2
	slot2 = slot1:GetTF()
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function (slot0)
		setActive(slot0_1._expTF, true)
	end)
end

slot0.ConfigCallback = function(slot0, slot1_1)
	local slot2
	slot2 = slot0._expTF
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function (slot0)
		slot1_1()
	end)
end

slot0.setShipInfo = function(slot0)
	setScrollText(slot0._nameTxt, slot0._oldShipVO:GetColorName())
	setActive(findTF(slot0._expContent, "mvp"), slot0._isMVP)
	SetActive(slot0._expBuff, slot0._buffName ~= nil)
	setScrollText(slot0._expBuff, slot0._buffName or "")
end

slot0.expAnimation = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot7
	SetActive(slot0_1._expInfo, true)
	SetActive(slot0_1._intimacyUpFX, slot0_1._oldShipVO:getIntimacy() < slot0_1._newShipVO:getIntimacy())
	SetActive(slot0_1._intimacyDownFX, slot0_1._newShipVO:getIntimacy() < slot0_1._oldShipVO:getIntimacy())

	slot1 = slot0_1._oldShipVO:getConfig("rarity")
	slot2 = getExpByRarityFromLv1(slot1, slot0_1._oldShipVO.level)
	slot0_1._expImage.fillAmount = slot0_1._oldShipVO:getExp() / slot2

	if slot0_1._oldShipVO.level < slot0_1._newShipVO.level then
		slot3 = 0

		for slot7 = slot0_1._oldShipVO.level, slot0_1._newShipVO.level - 1 do
			slot3 = slot3 + getExpByRarityFromLv1(slot1, slot7)
		end

		slot0_1.playAnimation(slot0_1._expTF, 0, slot3 + slot0_1._newShipVO:getExp() - slot0_1._oldShipVO:getExp(), 1, 0, function (slot0)
			setText(slot0_1._expText, "+" .. math.ceil(slot0))
		end)

		slot0_1._animationLV = slot0_1._oldShipVO.level

		slot0_1:loopAnimation(slot0_1._oldShipVO:getExp() / slot2, 1, 0.7, true)
	else
		setText(slot0_1._expText, "+" .. math.ceil(slot0_1._newShipVO:getExp() - slot0_1._oldShipVO:getExp()))

		if slot0_1._oldShipVO.level == slot0_1._oldShipVO:getMaxLevel() then
			slot0_1._expImage.fillAmount = 1

			return
		end

		slot6 = slot0_1._oldShipVO
		slot7 = slot0_1._newShipVO

		slot0_1.playAnimation(slot0_1._expTF, slot6:getExp() / slot2, slot7:getExp() / slot2, 1, 0, function (slot0)
			slot0_1._expImage.fillAmount = slot0
		end)
	end
end

slot0.loopAnimation = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot6, slot5_1
	slot6 = slot0_1._oldShipVO
	slot5_1 = getExpByRarityFromLv1(slot6:getConfig("rarity"), slot0_1._newShipVO.level)
	slot6 = LeanTween.value(go(slot0_1._expTF), slot1, slot2, slot3)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot0_1._expImage.fillAmount = slot0
	end))

	slot6:setOnComplete(System.Action(function ()
		slot0_1._animationLV = slot0_1._animationLV + 1

		if slot4_1 then
			slot0_1:levelUpEffect()
		end

		if slot0_1._newShipVO.level == slot0_1._animationLV then
			if slot0_1._animationLV == slot0_1._newShipVO:getMaxLevel() then
				slot0_1._expImage.fillAmount = 1
			else
				slot0_1:loopAnimation(0, slot0_1._newShipVO:getExp() / slot5_1, 1, false)
			end
		elseif slot0_1._animationLV < slot0_1._newShipVO.level then
			slot0_1:loopAnimation(0, 1, 0.7, true)
		end
	end))
end

slot0.levelUpEffect = function(slot0_1)
	local slot2, slot1_1
	SetActive(slot0_1._lvUp, true)
	SetActive(slot0_1._lvFX, true)

	slot1_1 = slot0_1._lvUp.localPosition
	slot2 = LeanTween.moveY(rtf(slot0_1._lvUp), slot1_1.y + 30, 0.5)

	slot2:setOnComplete(System.Action(function ()
		SetActive(slot0_1._lvUp, false)

		slot0_1._lvUp.localPosition = slot1_1

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BOAT_LEVEL_UP)
	end))

	if slot0_1._animationLV <= slot0_1._newShipVO.level then
		setText(slot0_1._lvText, slot0_1._animationLV)
	end
end

slot0.Play = function(slot0)
	setActive(slot0._expTF, true)
end

slot0.SkipAnimation = function(slot0)
	local slot1, slot2
	slot0._expTF:GetComponent(typeof(Animator)).enabled = false

	SetActive(slot0._expTF, true)
	SetActive(slot0._expContent, true)
	SetActive(slot0._expInfo, true)

	slot0._expTF:GetComponent(typeof(CanvasGroup)).alpha = 1

	LeanTween.cancel(go(slot0._lvUp))
	LeanTween.cancel(go(slot0._expTF))
	SetActive(slot0._intimacyUpFX, slot0._oldShipVO:getIntimacy() < slot0._newShipVO:getIntimacy())
	SetActive(slot0._intimacyDownFX, slot0._newShipVO:getIntimacy() < slot0._oldShipVO:getIntimacy())

	slot0._expContent.localPosition = Vector3(0, 0, 0)

	setText(slot0._lvText, slot0._newShipVO.level)

	if slot0._oldShipVO.level == slot0._oldShipVO:getMaxLevel() then
		setText(slot0._expText, "+" .. math.ceil(slot0._newShipVO:getExp() - slot0._oldShipVO:getExp()))

		slot0._expImage.fillAmount = 1
	else
		slot1 = slot0._oldShipVO:getConfig("rarity")

		if slot0._oldShipVO.level < slot0._newShipVO.level then
			slot2 = 0

			for slot6 = slot0._oldShipVO.level, slot0._newShipVO.level - 1 do
				slot2 = slot2 + getExpByRarityFromLv1(slot1, slot6)
			end

			setText(slot0._expText, "+" .. slot2 + slot0._newShipVO:getExp() - slot0._oldShipVO:getExp())
		else
			setText(slot0._expText, "+" .. math.ceil(slot0._newShipVO:getExp() - slot0._oldShipVO:getExp()))
		end

		slot0._expImage.fillAmount = slot0._newShipVO:getExp() / getExpByRarityFromLv1(slot1, slot0._newShipVO.level)
	end

	SetActive(slot0._lvUp, false)
end

slot0.GetTF = function(slot0)
	return slot0._expTF
end

slot0.playAnimation = function(slot0, slot1, slot2, slot3, slot4, slot5_1)
	local slot6
	slot6 = LeanTween.value(slot0.gameObject, slot1, slot2, slot3)
	slot6 = slot6:setDelay(slot4)

	slot6:setOnUpdate(System.Action_float(function (slot0)
		slot5_1(slot0)
	end))
end

slot0.Dispose = function(slot0)
	slot0._oldShipVO = nil
	slot0._newShipVO = nil
end

return slot0
