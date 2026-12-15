slot0 = class("BackYardSettlementCard")

slot0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0.additionTF = findTF(slot0._go, "addition_bg/Text")
	slot0.levelText = findTF(slot0._go, "exp/level"):GetComponent(typeof(Text))
	slot0.additionText = slot0.additionTF:GetComponent(typeof(Text))
	slot0.nameTxt = findTF(slot0._go, "name_bg/Mask/Text"):GetComponent(typeof(ScrollText))
	slot0.icon = findTF(slot0._go, "icon"):GetComponent(typeof(Image))
	slot0.slider = findTF(slot0._go, "exp/value"):GetComponent(typeof(Slider))
end

slot0.Update = function(slot0, slot1, slot2, slot3)
	slot0:UpdateInfo(slot2)
	slot0:DoAnimation(slot1, slot2, slot3)
end

slot0.UpdateInfo = function(slot0_1, slot1)
	local slot2
	slot0_1.additionText.text = "EXP+" .. 0
	slot0_1.levelText.text = "LEVEL" .. slot1.level
	slot2 = slot0_1.nameTxt

	slot2:SetText(slot1:getName())
	LoadSpriteAtlasAsync("HeroHrzIcon/" .. slot1:getPainting(), "", function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.icon.sprite = slot0
	end)
end

slot0.DoAnimation = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot7
	if slot2.level == slot2:getMaxLevel() then
		return
	end

	slot4 = 0.3
	slot5 = slot3.level - slot2.level

	TweenValue(slot0_1.additionTF, 0, slot1, slot4 * (slot5 + 1), 0, function (slot0)
		slot0_1.additionText.text = "EXP+" .. math.floor(slot0)
	end)

	slot7 = math.max(slot3:getLevelExpConfig().exp, 0.001)

	if slot5 > 0 then
		slot0_1:DoLevelUpAnimation(slot2.exp, math.max(slot2:getLevelExpConfig().exp, 0.001), slot3.exp, slot7, slot3.level, slot5, slot4)
	else
		TweenValue(slot0_1.slider, 0, slot3.exp / slot7, slot4, 0, function (slot0)
			slot0_1:SetSliderValue(slot0_1.slider, slot0)
		end)
	end
end

slot0.DoLevelUpAnimation = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
	local slot8_1, slot9_1, slot10_1
	slot8_1, slot9_1, slot10_1 = nil

	slot9_1 = function()
		TweenValue(slot0_1.slider, 0, slot3_1 / slot4_1, slot7_1, 0, function (slot0)
			slot0_1:SetSliderValue(slot0_1.slider, slot0)
		end)
	end

	slot10_1 = function()
		TweenValue(slot0_1.slider, 0, 1, slot7_1, 0, function (slot0)
			slot0_1:SetSliderValue(slot0_1.slider, slot0)
		end, slot8_1)
	end

	slot8_1 = function()
		slot6_1 = slot6_1 - 1

		if slot6_1 == 0 then
			slot9_1()
		else
			slot10_1()
		end

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BOAT_LEVEL_UP)

		slot0_1.levelText.text = "LEVEL" .. slot5_1 - slot6_1
	end

	TweenValue(slot0_1.slider, slot1, slot2_1, slot7_1, 0, function (slot0)
		slot0_1:SetSliderValue(slot0_1.slider, slot0 / slot2_1)
	end, slot8_1)
end

slot0.SetSliderValue = function(slot0, slot1, slot2)
	if slot2 ~= 0 and slot2 < 0.03 then
		slot2 = 0.03
	end

	slot1.value = slot2
end

slot0.Dispose = function(slot0)
	if LeanTween.isTweening(slot0.slider.gameObject) then
		LeanTween.cancel(slot0.slider.gameObject)
	end

	if LeanTween.isTweening(slot0.additionTF.gameObject) then
		LeanTween.cancel(slot0.additionTF.gameObject)
	end

	slot0.exited = true
end

return slot0
