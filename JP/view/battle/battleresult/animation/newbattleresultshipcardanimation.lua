local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("NewBattleResultShipCardAnimation")

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	slot0.isExpMode = slot2
	slot0.maxOutput = slot6
	slot0.ship = slot3
	slot0.newShip = slot4
	slot0.statistic = slot5 or {}
	slot0.label1 = slot1:Find("atk"):GetComponent(typeof(Text))
	slot0.label2 = slot1:Find("killCount"):GetComponent(typeof(Text))
	slot0.damagebar = slot1:Find("dmg/bar"):GetComponent(typeof(Image))
end

slot0.SetUp = function(slot0, slot1)
	slot0:Clear()

	if slot0.isExpMode then
		slot0:DoExpAnimation(slot1)
	else
		slot0:DoOutputAnimation(slot1)
	end
end

slot0.DoExpAnimation = function(slot0_1, slot1)
	parallelAsync({
		function (slot0)
			slot0_1:ExpAnimation(slot0)
		end,
		function (slot0)
			slot0_1:LevelAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ExpBarAnimation(slot0)
		end
	}, slot1)
end

slot0.ExpAnimation = function(slot0_1, slot1)
	LeanTween.value(slot0_1.label1.gameObject, 0, NewBattleResultUtil.GetShipExpOffset(slot0_1.ship, slot0_1.newShip), 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.label1.text = "EXP" .. "<color=#FFDE38>+" .. math.ceil(slot0) .. "</color>"
	end)):setOnComplete(System.Action(slot1))
end

slot0.LevelAnimation = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1.ship.level
	slot3 = slot0_1.newShip.level

	if slot2 == slot3 then
		slot0_1.label2.text = "Lv." .. slot3

		slot1()

		return
	end

	LeanTween.value(slot0_1.label2.gameObject, slot2, slot3, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.label2.text = "Lv." .. math.ceil(slot0)
	end)):setOnComplete(System.Action(slot1))
end

slot1_0 = function(slot0_1, slot1)
	local slot4_1
	slot4_1 = getExpByRarityFromLv1(slot0_1.newShip:getConfig("rarity"), slot0_1.newShip.level)

	LeanTween.value(slot0_1.damagebar.gameObject, slot0_1.ship:getExp(), slot0_1.newShip:getExp(), 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.damagebar.fillAmount = slot0 / slot4_1
	end)):setOnComplete(System.Action(slot1))
end

slot2_0 = function(slot0_1, slot1)
	LeanTween.value(slot0_1.damagebar.gameObject, slot0_1.ship:getExp() / getExpByRarityFromLv1(slot0_1.ship:getConfig("rarity"), slot0_1.ship.level), 1, 0.5):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.damagebar.fillAmount = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot3_0 = function(slot0_1, slot1)
	LeanTween.value(slot0_1.damagebar.gameObject, 0, slot0_1.newShip:getExp() / getExpByRarityFromLv1(slot0_1.newShip:getConfig("rarity"), slot0_1.newShip.level), 0.5):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.damagebar.fillAmount = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot4_0 = function(slot0_1, slot1)
	LeanTween.value(slot0_1.damagebar.gameObject, 0, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.damagebar.fillAmount = slot0
	end)):setRepeat(slot0_1.newShip.level - (slot0_1.ship.level + 1)):setOnComplete(System.Action(slot1))
end

slot5_0 = function(slot0_1, slot1)
	local slot4
	slot4 = {}

	table.insert(slot4, function (slot0)
		slot2_0(slot0_1, slot0)
	end)

	if slot0_1.ship.level + 1 ~= slot0_1.newShip.level then
		table.insert(slot4, function (slot0)
			slot4_0(slot0_1, slot0)
		end)
	end

	table.insert(slot4, function (slot0)
		slot3_0(slot0_1, slot0)
	end)
	seriesAsync(slot4, slot1)
end

slot0.ExpBarAnimation = function(slot0, slot1)
	if slot0.ship.level == slot0.newShip.level then
		slot1_0(slot0, slot1)
	else
		slot5_0(slot0, slot1)
	end
end

slot0.DoOutputAnimation = function(slot0_1, slot1)
	parallelAsync({
		function (slot0)
			slot0_1:KillCntAnimation(slot0)
		end,
		function (slot0)
			slot0_1:OutputAnimation(slot0)
		end,
		function (slot0)
			slot0_1:OutputBarAnimation(slot0)
		end
	}, slot1)
end

slot0.KillCntAnimation = function(slot0_1, slot1)
	LeanTween.value(slot0_1.label2.gameObject, 0, slot0_1.statistic.kill_count or 0, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.label2.text = math.ceil(slot0)
	end)):setOnComplete(System.Action(slot1))
end

slot0.OutputAnimation = function(slot0_1, slot1)
	LeanTween.value(slot0_1.label1.gameObject, 0, slot0_1.statistic.output or 0, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.label1.text = math.ceil(slot0)
	end)):setOnComplete(System.Action(slot1))
end

slot0.OutputBarAnimation = function(slot0_1, slot1)
	LeanTween.value(slot0_1.damagebar.gameObject, 0, (slot0_1.statistic.output or 0) / slot0_1.maxOutput, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.damagebar.fillAmount = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot0.Clear = function(slot0)
	local slot6
	for slot4, slot5 in ipairs({
		"label1",
		"label2",
		"damagebar"
	}) do
		slot6 = slot0[slot5].gameObject

		if LeanTween.isTweening(slot6) then
			LeanTween.cancel(slot6)
		end
	end
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0
