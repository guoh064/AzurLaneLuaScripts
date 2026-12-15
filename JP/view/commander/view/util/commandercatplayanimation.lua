local slot0, slot1_0
slot0 = class("CommanderCatPlayAnimation")
slot1_0 = 0.3

slot0.Ctor = function(slot0, slot1)
	slot0.expSlider = slot1
end

slot0.Action = function(slot0, slot1, slot2, slot3)
	if slot2.level - slot1.level > 0 then
		slot0:DoLevelOffsetAnimation(slot1, slot2, slot3)
	else
		slot0:DoSameLevelAnimation(slot1, slot2, slot3)
	end
end

slot0.DoLevelOffsetAnimation = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot5
	slot5 = {}

	table.insert(slot5, function (slot0)
		local slot1
		slot1 = slot1_1

		TweenValue(go(slot0_1.expSlider), slot1_1.exp, slot1:getNextLevelExp(), slot1_0, 0, function (slot0)
			slot0_1.expSlider.value = slot0
		end, slot0)
	end)

	for slot9 = 1, slot2_1.level - slot1_1.level - 1 do
		table.insert(slot5, function (slot0)
			TweenValue(go(slot0_1.expSlider), 0, 1, slot1_0, 0, function (slot0)
				slot0_1.expSlider.value = slot0
			end, slot0)
		end)
	end

	table.insert(slot5, function (slot0)
		local slot1_2
		slot1_2 = slot2_1
		slot1_2 = slot1_2:getNextLevelExp()

		TweenValue(go(slot0_1.expSlider), 0, slot2_1.exp, slot1_0, 0, function (slot0)
			slot0_1.expSlider.value = slot0 / slot1_2
		end, slot0)
	end)
	seriesAsync(slot5, slot3)
end

slot0.DoSameLevelAnimation = function(slot0_1, slot1, slot2, slot3)
	local slot4_1
	slot4_1 = slot1:getNextLevelExp()

	TweenValue(go(slot0_1.expSlider), slot1.exp, slot2.exp, slot1_0, 0, function (slot0)
		slot0_1.expSlider.value = slot0 / slot4_1
	end, slot3)
end

slot0.Dispose = function(slot0)
	if LeanTween.isTweening(slot0.expSlider.gameObject) then
		LeanTween.cancel(slot0.expSlider.gameObject)
	end
end

return slot0
