local slot0_0
slot0_0 = class("TrophyView")
slot0_0.GRAY_COLOR = Color(0.764, 0.764, 0.764, 0.784)

slot0_0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0._trophyNamePic = findTF(slot0._tf, "frame/trophyName/Text")
	slot0._trophyNameBG = findTF(slot0._tf, "frame/trophyName")
	slot0._trophyIcon = findTF(slot0._tf, "frame/trophyIcon")
	slot0._trophyDescUpper = findTF(slot0._tf, "frame/trophyDesc/Text_upper"):GetComponent(typeof(Text))
	slot0._trophyDescLower = findTF(slot0._tf, "frame/trophyDesc/Text_lower"):GetComponent(typeof(Text))
	slot0._trophyCountBG = findTF(slot0._tf, "frame/trophyCount")
	slot0._trophyCount = findTF(slot0._tf, "frame/trophyCount/Text"):GetComponent(typeof(Text))
	slot0._progressBar = findTF(slot0._tf, "frame/trophy_progress/Fill"):GetComponent(typeof(Slider))
	slot0._tip = findTF(slot0._tf, "frame/tip")
	slot0._reminder = findTF(slot0._tf, "frame/reminder")
end

slot0_0.UpdateTrophyGroup = function(slot0, slot1)
	local slot3
	slot3 = slot1:getProgressTrophy()

	slot0:updateInfoView(slot1:getDisplayTrophy())
	slot0:updateProgressView(slot3)
end

slot0_0.ProgressingForm = function(slot0, slot1)
	slot2 = slot1:getProgressTrophy()

	slot0:updateInfoView(slot2)
	slot0:updateProgressView(slot2)
end

slot0_0.ClaimForm = function(slot0, slot1)
	local slot2
	slot2 = slot1:getMaxClaimedTrophy()

	if slot2 then
		slot0:updateInfoView(slot2)
		slot0:updateProgressView(slot2)
	end
end

slot0_0.updateInfoView = function(slot0, slot1)
	slot0._trophy = slot1
	slot0._trophyCount.text = slot1:getConfig("rank")

	if not slot1:isClaimed() and not slot1:canClaimed() then
		setActive(slot0._trophyCount, false)
	end

	LoadImageSpriteAsync("medal/" .. slot1:getConfig("icon"), "", slot0._trophyIcon, true)
	LoadImageSpriteAsync("medal/" .. slot1:getConfig("label"), "", slot0._trophyNamePic, true)
	slot0:setGray(slot0._trophyIcon, not slot1:isClaimed())
	slot0:setGray(slot0._trophyNamePic, not slot1:isClaimed())
	slot0:setGray(slot0._trophyNameBG, not slot1:isClaimed())
	slot0:setGray(slot0._trophyCountBG, not slot1:isClaimed())

	slot0._trophyDescUpper.text = slot1:getConfig("explain1")
	slot0._trophyDescLower.text = slot1:getConfig("explain2")
end

slot0_0.setGray = function(slot0, slot1, slot2)
	setGray(slot1, slot2, true)

	if slot2 then
		slot1:GetComponent(typeof(Image)).color = slot0_0.GRAY_COLOR
	else
		slot1:GetComponent(typeof(Image)).color = Color.white
	end
end

slot0_0.updateProgressView = function(slot0, slot1)
	local slot2
	slot0._progressTrophy = slot1
	slot0._progressBar.value = slot1:getProgressRate()
	slot2 = slot0._progressTrophy:canClaimed()
	slot2 = slot2 and not slot0._progressTrophy:isClaimed()

	setActive(slot0._reminder, slot2)
	setActive(slot0._tip, slot2)
end

slot0_0.GetTrophyClaimTipsID = function(slot0)
	local slot1
	slot1 = tonumber(slot0._trophy:getConfig("icon"))

	if slot1 < 9000 then
		slot1 = slot1 - slot1 % 10
	end

	return "xunzhang" .. slot1
end

slot0_0.SetTrophyReminderMaterial = function(slot0, slot1)
	if slot0._reminder then
		slot0._reminder:Find("Image01"):GetComponent(typeof(Image)).material = slot1
	end
end

slot0_0.PlayClaimAnima = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5, slot6
	slot0_1._isPlaying = true

	setActive(slot0_1._reminder, false)
	setActive(slot0_1._tip, false)

	slot4 = slot0_1._tf
	slot4 = slot4:GetComponent(typeof(Animator))
	slot4.enabled = true
	slot5 = slot0_1._tf
	slot5 = slot5:GetComponent(typeof(DftAniEvent))

	slot5:SetEndEvent(function (slot0)
		local slot1
		slot3_1()

		slot1 = slot0_1._progressTrophy:canClaimed()
		slot1 = slot1 and not slot0_1._progressTrophy:isClaimed()

		setActive(slot0_1._reminder, slot1)
		setActive(slot0_1._tip, slot1)
	end)
	slot4:Play("trophy_upper", -1, 0)
	setActive(slot2_1, true)

	slot6 = tf(slot2_1)

	slot6:SetParent(findTF(slot0_1._tf, "frame"), false)

	slot6.localScale = Vector3(1, 1, 0)

	LuaHelper.SetParticleEndEvent(slot2_1, function ()
		slot0_1._isPlaying = false

		Object.Destroy(slot2_1)
	end)
end

slot0_0.IsPlaying = function(slot0)
	return slot0._isPlaying
end

return slot0_0
