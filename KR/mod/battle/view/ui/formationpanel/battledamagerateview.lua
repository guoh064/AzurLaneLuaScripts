ys = ys or {}
slot0 = ys
slot0.Battle.BattleDamageRateView = class("BattleDamageRateView")
slot0.Battle.BattleDamageRateView.__name = "BattleDamageRateView"

slot0.Battle.BattleDamageRateView.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0.tick_bar = slot1.transform:Find("tick_bar"):GetComponent(typeof(Image))
	slot0.tickBarOb = slot0.tick_bar.gameObject
	slot0.tick_bar.fillAmount = 0
end

slot0.Battle.BattleDamageRateView.UpdateScore = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = slot0_1:CalScore(slot1, slot2)

	LeanTween.cancel(slot0_1.tickBarOb)
	LeanTween.value(slot0_1.tickBarOb, slot0_1.tick_bar.fillAmount, slot3, 0.5):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.tick_bar.fillAmount = slot0
	end))
end

slot0.Battle.BattleDamageRateView.CalScore = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot8
	slot3 = pg.expedition_data_template[slot2]
	slot4 = {
		"c_score_point",
		"b_score_point",
		"a_score_point",
		"s_score_point",
		"score_max"
	}
	slot5 = {
		0,
		0.445,
		0.7,
		0.88,
		1
	}
	slot6 = 0

	for slot10, slot11 in ipairs(slot4) do
		if slot1 < slot3[slot11] then
			break
		end

		slot6 = slot10
	end

	slot7 = 0

	if slot6 < #slot4 then
		slot8 = slot3[slot4[slot6]]

		if slot8 < 0 then
			slot8 = 0
		end

		slot7 = (slot5[slot6 + 1] - slot5[slot6]) * (slot1 - slot8) / (slot3[slot4[slot6 + 1]] - slot8) + slot5[slot6]
	else
		slot7 = 1
	end

	return slot7
end

slot0.Battle.BattleDamageRateView.Dispose = function(slot0)
	LeanTween.cancel(slot0.tickBarOb)
end
